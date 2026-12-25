#!/usr/bin/env python3
"""Kaetram v3.3.3 Kaetram.dat extractor.

Layout of Kaetram.dat (custom "Omnia pack", encrypted variant, mode=3):
  header 0x3d0 bytes:
      u32 magic 0x7a3f9e2b | u32 ver 0xc0 | u32 A | u32 B | u32 checksum
      u32 mode | u64 file_base(0x3d0) | u64 size2
      0x68..0x3c6 plain-text copyright notice
  data region at file_base: sequence of records
      [16B md5 of plaintext][u64 plaintext size][16B IV][ciphertext padded to 16]
      record stride = 48 + padded(size)   (8-byte gap after ciphertext)
  last record = file directory (plaintext)
  directory entry:
      u32 len | path bytes (NUL terminated) | u64 offset(rel to file_base)
      | u64 size | 16B md5 | u32 flags
  cipher: AES-256-CFB128, key = 32-byte engine key, IV = per-record 16 bytes
"""
import os, struct, sys, hashlib, json, time
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms
from cryptography.hazmat.decrepit.ciphers import modes

DAT = '/home/diudiu/.local/share/Steam/steamapps/common/Kaetram/Kaetram.dat'
KEY = bytes.fromhex('6884625d03c698fd6f04d81e7265a1f8088a4346ce597e41a737d95a4e791035')
FB  = 0x3d0
OUT = sys.argv[1] if len(sys.argv) > 1 else '/home/diudiu/下载/kaetram源码/v3.3.3'

f = open(DAT, 'rb')

def read_at(abs_off, n):
    f.seek(abs_off)
    return f.read(n)

def decrypt(iv, ct):
    c = Cipher(algorithms.AES(KEY), modes.CFB(iv)).decryptor()
    return c.update(ct) + c.finalize()

def record(abs_off):
    """returns (md5bytes, size, iv, ciphertext)"""
    h = read_at(abs_off, 40)
    X    = h[0:16]
    size = struct.unpack_from('<Q', h, 16)[0]
    iv   = h[24:40]
    pad  = (size + 15) & ~15
    ct   = read_at(abs_off + 40, pad)
    return X, size, iv, ct

# ---------- directory record ----------
# the directory is the final record; locate it by scanning from the end
f.seek(0, 2)
filesize = f.tell()
# search backwards for the directory record: its md5 field we already know
DIRBLB = open('/tmp/opencode/dir_blob.bin', 'rb').read()
dir_md5 = hashlib.md5(DIRBLB).hexdigest()
print('directory plaintext %d bytes md5=%s' % (len(DIRBLB), dir_md5))

# find the record whose X == dir md5: scan candidate absolute offsets
found = None
step = 0x100000
off = FB
while off < filesize:
    chunk = read_at(off, min(step, filesize - off))
    pos = chunk.find(bytes.fromhex(dir_md5))
    if pos != -1:
        cand = off + pos
        X, size, iv, ct = record(cand)
        if size == len(DIRBLB) and X.hex() == dir_md5:
            found = cand
            break
    off += step
if found is None:
    print('ERROR: directory record not found'); sys.exit(1)
print('directory record @ %#x' % found)

# ---------- parse directory ----------
entries = []
i = 0
d = DIRBLB
while i + 4 <= len(d):
    ln = struct.unpack_from('<I', d, i)[0]
    if ln == 0 or ln > 8192:
        break
    path = d[i+4:i+4+ln].rstrip(b'\x00').decode('utf-8', 'replace')
    p = i + 4 + ln
    off, size = struct.unpack_from('<QQ', d, p)
    md5 = d[p+16:p+32].hex()
    flags = struct.unpack_from('<I', d, p+32)[0]
    entries.append((path, off, size, md5, flags))
    i = p + 36
print('entries: %d (consumed %d/%d)' % (len(entries), i, len(d)))

# ---------- extract ----------
os.makedirs(OUT, exist_ok=True)
manifest = []
t0 = time.time()
ok = bad = 0
for n, (path, off, size, md5, flags) in enumerate(entries):
    rec = {'path': path, 'flags': flags}
    try:
        X, rsize, iv, ct = record(FB + off)
        if rsize != size:
            rec['error'] = 'size mismatch %d != %d' % (rsize, size)
            bad += 1
        pt = decrypt(iv, ct)[:size]
        h = hashlib.md5(pt).hexdigest()
        rec['md5'] = h
        rec['ok'] = (h == md5)
        if rec['ok']:
            ok += 1
        else:
            bad += 1
        rel = path.lstrip('/')
        dst = os.path.join(OUT, rel)
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        with open(dst, 'wb') as g:
            g.write(pt)
        rec['size'] = len(pt)
    except Exception as e:
        rec['error'] = str(e)
        bad += 1
    manifest.append(rec)
    if n and n % 5000 == 0:
        print('  %d/%d  ok=%d bad=%d  %.1fs' % (n, len(entries), ok, bad, time.time()-t0), flush=True)

with open(os.path.join(OUT, '_manifest.json'), 'w') as g:
    json.dump(manifest, g, indent=1)
print('done: %d entries, ok=%d bad=%d, %.1fs' % (len(entries), ok, bad, time.time()-t0))
print('output dir:', OUT)
