import struct,mmap,sys,os,json

def parse_pack(path):
    f=open(path,'rb'); mm=mmap.mmap(f.fileno(),0,access=mmap.ACCESS_READ); sz=len(mm)
    magic,ver,f08,f0c,f10,mode = struct.unpack_from('<IIIIII',mm,0)
    file_base = struct.unpack_from('<Q',mm,0x18)[0]
    extra = struct.unpack_from('<Q',mm,0x20)[0]
    def try_entry(i):
        if i<0 or i+4>sz: return None
        ln=struct.unpack_from('<I',mm,i)[0]
        if ln<2 or ln>400: return None
        if i+4+ln+36>sz: return None
        raw=bytes(mm[i+4:i+4+ln])
        body=raw.rstrip(b'\0')
        if not body or not all(32<=c<127 for c in body): return None
        off,size=struct.unpack_from('<QQ',mm,i+4+ln)
        if off>sz or size>sz: return None
        md5=bytes(mm[i+4+ln+16:i+4+ln+32])
        flags=struct.unpack_from('<I',mm,i+4+ln+32)[0]
        return dict(idx=i,rawlen=ln,path=body.decode(),off=off,size=size,md5=md5.hex(),flags=flags)
    ents=[]; end=sz
    while True:
        e=None
        for j in range(end-4, max(0,end-2000), -1):
            ee=try_entry(j)
            if ee and j+ee['rawlen']+40==end: e=ee; break
        if not e: break
        ents.append(e); end=e['idx']
    ents.reverse()
    return dict(magic=hex(magic),ver=hex(ver),f08=hex(f08),f0c=hex(f0c),f10=hex(f10),mode=mode,
                file_base=file_base,extra=hex(extra),size=sz,entries=ents,mm=mm)

if __name__=='__main__':
    p=sys.argv[1]
    r=parse_pack(p)
    print(json.dumps({k:v for k,v in r.items() if k not in ('mm','entries')},ensure_ascii=False))
    print('条目数:',len(r['entries']))
    for e in r['entries']:
        print(f"  off={e['off']:9d} sz={e['size']:8d} fl={e['flags']} {e['path']}")
