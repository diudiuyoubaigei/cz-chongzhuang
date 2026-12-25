import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import SRC
import re,os,json,base64,collections
SRC=SRC
pat=re.compile(r'Str\.d\(\s*"([^"]*)"')
found=collections.OrderedDict()
locs=collections.defaultdict(list)
for root,dirs,files in os.walk(SRC):
    for f in files:
        if not f.endswith('.gd'): continue
        p=os.path.join(root,f)
        try: t=open(p,encoding='utf-8',errors='replace').read()
        except: continue
        for m in pat.finditer(t):
            s=m.group(1)
            found.setdefault(s,[]).append(os.path.relpath(p,SRC))
uniq=list(found.keys())
print('unique ciphertexts',len(uniq),'total calls',sum(len(v) for v in found.values()))
json.dump({'uniq':uniq,'locs':{k:v for k,v in found.items()}},open('str_corpus.json','w'))
# structure
lens=collections.Counter()
for s in uniq:
    try:
        raw=base64.b64decode(s,validate=True)
    except Exception as e:
        print('B64FAIL',s[:40],e); continue
    lens[len(raw)]+=1
print('decoded byte lengths:',sorted(lens.items()))
json.dump({s:base64.b64decode(s).hex() for s in uniq},open('str_decoded.json','w'))
