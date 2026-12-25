import re,struct,subprocess,sys
B='/home/diudiu/.local/share/Steam/steamapps/common/Kaetram/Kaetram.x86_64'
b=open(B,'rb').read()
def cstr(a,maxl=140):
    e=b.find(b'\x00',a); s=b[a:e][:maxl]
    try: t=s.decode('utf-8')
    except: return None
    if all(32<=c<127 or c in (9,10) for c in s) and len(s)>1: return t
    return None
def dis(start,stop):
    out=subprocess.run(['objdump','-d','--start-address=%d'%start,'--stop-address=%d'%stop,'-M','intel',B],capture_output=True,text=True).stdout
    for line in out.splitlines():
        m=re.match(r'\s*([0-9a-f]+):\t([0-9a-f ]+)\t(.*)',line)
        if not m: continue
        addr=int(m.group(1),16); raw=m.group(2).replace(' ',''); txt=m.group(3)
        if len(raw)%2: continue
        ann=''
        for mm in re.finditer(r'\[rip\+0x([0-9a-f]+)\]',txt):
            tgt=addr+len(bytes.fromhex(raw))+int(mm.group(1),16)
            s=cstr(tgt)
            if s: ann+='  ; "%s"'%s[:90]
        print('%x %-40s%s'%(addr,txt,ann))
if __name__=='__main__':
    dis(int(sys.argv[1],16),int(sys.argv[2],16))
