import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import FORK
import json, os, re, csv, sys

ROOT = FORK
plain = json.load(open('/tmp/opencode/str_plain_all.json'))
corpus = json.load(open('/tmp/opencode/str_corpus.json'))
locs = corpus['locs']

rows = []
for ct, fs in locs.items():
    p = plain.get(ct)
    if p is None:
        continue
    for f in fs:
        if not f.startswith('scripts/'):
            continue
        rows.append((ct, p, f))

# dedupe by (plaintext, file)
seen = set()
out = []
for ct, p, f in sorted(rows, key=lambda r: (r[2], r[1])):
    if (p, f) in seen:
        continue
    seen.add((p, f))
    out.append((ct, p, f))

with open('/tmp/opencode/worksheet.csv', 'w', newline='', encoding='utf-8') as fh:
    w = csv.writer(fh)
    w.writerow(['ciphertext', 'plaintext', 'file'])
    for r in out:
        w.writerow(r)
print('rows', len(out))

for f in sorted(set(r[2] for r in out)):
    n = sum(1 for r in out if r[2] == f)
    print('%4d  %s' % (n, f))
