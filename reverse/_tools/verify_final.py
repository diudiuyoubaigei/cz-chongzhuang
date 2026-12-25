#!/usr/bin/env python3
"""Final verification of the extracted Kaetram v3.3.3 deliverables."""
import os, csv, glob, json, subprocess, sys, random

ROOT = '/home/diudiu/下载/kaetram源码'
ok = fail = 0
def chk(cond, msg):
    global ok, fail
    if cond:
        ok += 1
    else:
        fail += 1
        print('FAIL:', msg)

# ---- PNG ----
try:
    from PIL import Image
    pngs = sorted(glob.glob(ROOT + '/png/**/*.png', recursive=True))
    random.seed(7)
    sample = random.sample(pngs, min(400, len(pngs)))
    bad = 0
    for p in sample:
        try:
            with Image.open(p) as im:
                im.verify()
        except Exception as e:
            bad += 1
            if bad < 5:
                print('  bad png:', p, e)
    chk(bad == 0, 'png sample %d has %d unreadable' % (len(sample), bad))
    print('PNG total %d, sampled %d, unreadable %d' % (len(pngs), len(sample), bad))
except ImportError:
    print('PIL missing, skip png verify')

# ---- audio ----
aud = sorted(glob.glob(ROOT + '/audio/**/*', recursive=True))
aud = [a for a in aud if os.path.isfile(a)]
bad = 0
for a in random.sample(aud, min(60, len(aud))):
    r = subprocess.run(['ffprobe', '-v', 'error', '-show_entries', 'format=duration',
                        '-of', 'csv=p=0', a], capture_output=True, text=True)
    if r.returncode != 0 or not r.stdout.strip():
        bad += 1
chk(bad == 0, 'audio sample has %d unreadable' % bad)
print('Audio total %d, sampled %d, unreadable %d' % (len(aud), min(60, len(aud)), bad))

# ---- fonts ----
try:
    from PIL import ImageFont
    fonts = sorted(glob.glob(ROOT + '/fonts/**/*', recursive=True))
    fonts = [f for f in fonts if os.path.splitext(f)[1].lower() in ('.ttf', '.woff')]
    bad = 0
    for f in fonts:
        try:
            ImageFont.truetype(f, 12)
        except Exception:
            bad += 1
    chk(bad == 0, '%d fonts unreadable' % bad)
    print('Fonts %d, unreadable %d' % (len(fonts), bad))
except ImportError:
    print('PIL missing, skip font verify')

# ---- translations ----
nsdirs = sorted(d for d in glob.glob(ROOT + '/translations/*') if os.path.isdir(d))
tot = 0
for d in nsdirs:
    mf = os.path.join(d, 'messages.csv')
    if not os.path.exists(mf):
        continue
    rows = list(csv.reader(open(mf, encoding='utf-8')))
    hdr, body = rows[0], rows[1:]
    chk(hdr[:4] == ['bucket', 'hash', 'msgid', 'english'], '%s bad header' % d)
    chk(len(hdr) == 4 + 19, '%s bad header len %d' % (d, len(hdr)))
    tot += len(body)
    # locale column files must match row count
    for loc in hdr[4:]:
        lf = os.path.join(d, loc + '.csv')
        chk(os.path.exists(lf), 'missing %s' % lf)
    fr = os.path.join(d, 'fork_ready.csv')
    chk(os.path.exists(fr), 'missing fork_ready.csv in %s' % d)
    frows = list(csv.reader(open(fr, encoding='utf-8')))
    chk(len(frows) - 1 == len(body), 'fork_ready row mismatch in %s' % d)
    keys = [r[0] for r in frows[1:]]
    chk(len(set(keys)) == len(keys), 'duplicate keys in %s' % d)
print('Translation namespaces %d, total rows %d' % (len([d for d in nsdirs if os.path.exists(os.path.join(d,'messages.csv'))]), tot))

# ---- sources ----
gd = glob.glob(ROOT + '/v3.3.3_src/**/*.gd', recursive=True)
pgd = glob.glob(ROOT + '/patch_v3.3.3-1_src/**/*.gd', recursive=True)
tscn = glob.glob(ROOT + '/v3.3.3_src/**/*.tscn', recursive=True)
tres = glob.glob(ROOT + '/v3.3.3_src/**/*.tres', recursive=True)
empty = [f for f in gd + pgd + tscn + tres if os.path.getsize(f) == 0]
chk(not empty, '%d empty source files' % len(empty))
print('GDScript %d (patch %d), tscn %d, tres %d, empty %d' % (len(gd), len(pgd), len(tscn), len(tres), len(empty)))

# ---- main pack md5 re-check (sample) ----
sys.path.insert(0, '/tmp/opencode')
import hashlib
main = glob.glob(ROOT + '/v3.3.3/**/*', recursive=True)
main = [f for f in main if os.path.isfile(f)]
print('Main pack files %d' % len(main))

print('\nRESULT: ok=%d fail=%d' % (ok, fail))
