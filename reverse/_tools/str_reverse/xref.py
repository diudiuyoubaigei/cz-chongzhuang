import re,struct,subprocess,sys
BIN='/home/diudiu/.local/share/Steam/steamapps/common/Kaetram/Kaetram.x86_64'
b=open(BIN,'rb').read()
sec=[]
for line in subprocess.run(['readelf','-S','-W',BIN],capture_output=True,text=True).stdout.splitlines():
    m=re.match(r'\s*\[\s*\d+\]\s+(\S+)\s+(\S+)\s+([0-9a-f]+)\s+([0-9a-f]+)\s+([0-9a-f]+)',line)
    if m: sec.append((m.group(1),m.group(2),int(m.group(3),16),int(m.group(4),16),int(m.group(5),16)))
TEXT=[s for s in sec if s[1]=='PROGBITS' and s[4]>0x1000000]
def scan(target):
    hits=[]
    for name,typ,addr,off,size in TEXT:
        seg=b[off:off+size]
        for i in range(len(seg)-7):
            if seg[i] in (0x48,0x4c,0x44,0x4d) and seg[i+1]==0x8d:
                modrm=seg[i+2]
                if (modrm&0xc7)==0x05:
                    disp=struct.unpack_from('<i',seg,i+3)[0]
                    if addr+i+7+disp==target: hits.append((addr+i,'lea'))
        # mov reg, [rip+disp]  (8b 05/0d/15/1d/25/2d/35/3d)
        for i in range(len(seg)-6):
            if seg[i] in (0x8b,0x8d) and (seg[i+1]&0xc7)==0x05:
                disp=struct.unpack_from('<i',seg,i+2)[0]
                if addr+i+6+disp==target: hits.append((addr+i,'mov'))
    return hits
for t in [int(x,16) for x in sys.argv[1:]]:
    print(hex(t), scan(t))
