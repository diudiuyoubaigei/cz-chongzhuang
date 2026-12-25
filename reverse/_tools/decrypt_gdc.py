#!/usr/bin/env python3
"""Decrypt Omnia-sealed .gdc (GDScript bytecode) files into stock Godot GDSC format.

File layout (Omnia variant):
  0x00 magic 1dc74b88   (stock: 'GDSC')
  0x04 u32 version      (0xc0de6502 / 0xc0de6503)
  0x08 u32 flags        (0)
  0x0c u32 key          (little endian)  -> effective key = key ^ 0x7c1a9e53
  0x10 payload         = XOR-encrypted GDScriptTokenizerBuffer contents

Keystream: for byte index i (0-based within payload)
  v  = (i * 0x9e3779b1) & 0xffffffff
  v ^= effective_key
  v ^= v >> 15 ; v = (v * 0x2c1b3c6d) & 0xffffffff
  v ^= v >> 13 ; v = (v * 0x297a2d39) & 0xffffffff
  v ^= v >> 16
  payload[i] ^= v & 0xff

Output: b'GDSC' + u32(101) + u32(0) + plaintext   (stock Godot 4.x tokenizer buffer)
"""
import os, sys, struct, glob

M = 0xffffffff

def keystream(n, key):
    out = bytearray(n)
    for i in range(n):
        v = ((i * 0x9e3779b1) & M) ^ key
        v ^= v >> 15
        v = (v * 0x2c1b3c6d) & M
        v ^= v >> 13
        v = (v * 0x297a2d39) & M
        v ^= v >> 16
        out[i] = v & 0xff
    return out

def decrypt(path, outpath):
    d = open(path, 'rb').read()
    if d[:4] != b'\x1d\xc7\x4b\x88':
        return ('badmagic', None)
    ver = struct.unpack_from('<I', d, 4)[0]
    key = struct.unpack_from('<I', d, 12)[0] ^ 0x7c1a9e53
    body = d[16:]
    ks = keystream(len(body), key)
    plain = bytes(a ^ b for a, b in zip(body, ks))
    counts = struct.unpack_from('<4I', plain, 0)
    with open(outpath, 'wb') as f:
        f.write(b'GDSC')
        f.write(struct.pack('<I', 101))
        f.write(struct.pack('<I', 0))
        f.write(plain)
    return (ver, counts)

def main():
    src_roots = sys.argv[1:-1]
    dst = sys.argv[-1]
    n = ok = 0
    vers = {}
    for root in src_roots:
        for f in sorted(glob.glob(os.path.join(root, '**', '*.gdc'), recursive=True)):
            rel = os.path.relpath(f, root)
            out = os.path.join(dst, rel)
            os.makedirs(os.path.dirname(out), exist_ok=True)
            v, counts = decrypt(f, out)
            vers[v] = vers.get(v, 0) + 1
            n += 1
            if counts and counts[0] < 100000:
                ok += 1
            else:
                print('SUSPECT', f, v, counts)
    print('files', n, 'ok', ok, 'versions', vers)

main()
