#!/usr/bin/env python3
"""Recover original audio files (ogg/mp3) with their original project paths.

Mapping comes from the *.import files under v3.3.3/audio/**, each of which
points at the corresponding .godot/imported/<name>-<md5>.<ext> file.

MP3 : 'data = PackedByteArray(...)' in the GDRE-converted text holds the raw
      MP3 (ID3 + frames) directly.
OGG : the resource holds an OggPacketSequence (pages of vorbis packets);
      we re-mux them into a standard Ogg container.
"""
import os, re, base64, glob, struct

GDRE = '/tmp/opencode/aud_out'
ROOT = '/home/diudiu/下载/kaetram源码'
OUT = os.path.join(ROOT, 'audio')
SRC = os.path.join(ROOT, 'v3.3.3')


def ogg_crc(data):
    crc = 0
    for b in data:
        crc ^= b << 24
        for _ in range(8):
            crc = ((crc << 1) ^ 0x04C11DB7) & 0xFFFFFFFF if crc & 0x80000000 else (crc << 1) & 0xFFFFFFFF
    return crc


def ogg_page(serial, seq, granule, packets, flags=0):
    segs = bytearray()
    body = b''
    for p in packets:
        n = len(p)
        while n >= 255:
            segs.append(255)
            n -= 255
        segs.append(n)
        body += p
    hdr = b'OggS' + bytes([0, flags]) + struct.pack('<q', granule)
    hdr += struct.pack('<I', serial) + struct.pack('<I', seq)
    hdr += struct.pack('<I', 0) + bytes([len(segs)]) + bytes(segs)
    full = hdr + body
    return full[:22] + struct.pack('<I', ogg_crc(full)) + full[26:]


def mux_ogg(pages):
    serial = 0x4B414552
    return b''.join(ogg_page(serial, i, g, pk) for i, (g, pk) in enumerate(pages))


def parse_packed(text, name):
    m = re.search(r'^%s = PackedByteArray\((.*?)\)$' % re.escape(name), text, re.S | re.M)
    if not m:
        return None
    return b''.join(base64.b64decode(x) for x in re.findall(r'"([A-Za-z0-9+/=]*)"', m.group(1)))


def parse_ogg_pages(text):
    m = re.search(r'packet_data = (\[.*?\])\n', text, re.S)
    if not m:
        return None
    arr = m.group(1)
    pages = []
    for pm in re.finditer(r'\[((?:\s*PackedByteArray\("[^"]*"\)\s*,?)+)\s*\]', arr):
        pkts = [base64.b64decode(x) for x in re.findall(r'PackedByteArray\("([A-Za-z0-9+/=]*)"\)', pm.group(1))]
        if pkts:
            pages.append(pkts)
    gm = re.search(r'granule_positions = PackedInt64Array\(([^)]*)\)', text)
    gran = [int(x) for x in gm.group(1).split(',')] if gm else []
    return [(gran[i] if i < len(gran) else -1, pk) for i, pk in enumerate(pages)]


def build_index():
    """imported basename -> original relative audio path"""
    idx = {}
    for imp in glob.glob(os.path.join(SRC, 'audio', '**', '*.import'), recursive=True):
        txt = open(imp, 'r', errors='replace').read()
        m = re.search(r'path="res://\.godot/imported/([^"]+)"', txt)
        if not m:
            continue
        rel = os.path.relpath(imp[:-len('.import')], SRC)
        idx[m.group(1)] = rel
    return idx


def main():
    idx = build_index()
    print('import map entries:', len(idx))
    os.makedirs(OUT, exist_ok=True)
    n = 0
    missing = []
    for f in sorted(glob.glob(GDRE + '/*')):
        base = os.path.basename(f)
        rel = idx.get(base)
        if rel is None:
            missing.append(base)
            continue
        text = open(f, 'r', errors='replace').read()
        if base.endswith('.mp3str'):
            blob = parse_packed(text, 'data')
        else:
            pages = parse_ogg_pages(text)
            blob = mux_ogg(pages) if pages else None
        if not blob:
            print('FAIL', base)
            continue
        dest = os.path.join(OUT, rel)
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        open(dest, 'wb').write(blob)
        n += 1
    print('extracted', n, 'unmapped', len(missing))
    for x in missing[:10]:
        print('  unmapped', x)


main()
