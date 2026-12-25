#!/usr/bin/env python3
"""Extract original font binaries embedded in Omnia .fontdata containers.

Container 'OZC1': magic | u32 ver | u32 chunk_size | u32 total | u32[n] sizes | zstd chunks
Payload = Godot binary resource with the 4-byte 'RSRC' magic stripped.

The FontFile resource stores the raw font bytes (TTF/OTF/WOFF) in its 'data'
PackedByteArray property.  Rather than fully parsing the resource we locate
the sfnt/woff container by scanning for its magic and its length prefix.
"""
import os, sys, struct, glob

try:
    import zstandard as zstd
except ImportError:
    sys.exit('need zstandard')

SRC = '/home/diudiu/下载/kaetram源码/v3.3.3/.godot/imported'
OUT = '/home/diudiu/下载/kaetram源码/fonts'

MAGICS = [b'\x00\x01\x00\x00', b'OTTO', b'true', b'typ1', b'wOFF', b'wOF2']


def ozc1_decompress(d):
    assert d[:4] == b'OZC1'
    ver, chunk_size, total = struct.unpack_from('<3I', d, 4)
    n = (total + chunk_size - 1) // chunk_size
    sizes = struct.unpack_from('<%dI' % n, d, 16)
    off = 16 + 4 * n
    dc = zstd.ZstdDecompressor()
    out = bytearray()
    for s in sizes:
        out += dc.decompress(d[off:off + s])
        off += s
    assert len(out) == total
    return bytes(out)


def find_font(data):
    """Return (offset, length, magic) of the embedded font container."""
    best = None
    for magic in MAGICS:
        start = 0
        while True:
            i = data.find(magic, start)
            if i < 0:
                break
            start = i + 1
            if i < 4:
                continue
            ln = struct.unpack_from('<I', data, i - 4)[0]
            if ln < 100 or ln > len(data) - i:
                continue
            if best is None or ln > best[1]:
                best = (i, ln, magic)
    return best


def main():
    os.makedirs(OUT, exist_ok=True)
    n = 0
    for f in sorted(glob.glob(os.path.join(SRC, '*.fontdata'))):
        d = open(f, 'rb').read()
        base = os.path.basename(f)[:-len('.fontdata')]
        if d[:4] == b'OZC1':
            payload = ozc1_decompress(d)
        elif d[:4] == b'\x8c\x2f\x5a\xe1':
            payload = d[4:]
        else:
            print('SKIP unknown container', base, d[:4])
            continue
        found = find_font(payload)
        if not found:
            print('NO FONT FOUND', base, len(payload))
            continue
        off, ln, magic = found
        blob = payload[off:off + ln]
        # original source filename: <name>.<ext>-<md5>.fontdata
        src_name = base.rsplit('-', 1)[0]
        dest = os.path.join(OUT, src_name)
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        open(dest, 'wb').write(blob)
        n += 1
        print('%-46s %8d bytes  magic=%s -> %s' % (src_name, ln, magic.hex(), dest))
    print('extracted', n)


main()
