#!/usr/bin/env python3
"""Find code references to the 'Str' / 'Glossary' class-name strings in the Kaetram engine."""
import re, struct, subprocess, sys

BIN = '/home/diudiu/.local/share/Steam/steamapps/common/Kaetram/Kaetram.x86_64'
b = open(BIN, 'rb').read()

# section map (file offset == vaddr for this PIE, verify via readelf)
import re as _re
sec = []
for line in subprocess.run(['readelf', '-S', '-W', BIN], capture_output=True, text=True).stdout.splitlines():
    m = _re.match(r'\s*\[\s*\d+\]\s+(\S+)\s+(\S+)\s+([0-9a-f]+)\s+([0-9a-f]+)\s+([0-9a-f]+)', line)
    if m:
        name, typ, addr, off, size = m.group(1), m.group(2), int(m.group(3), 16), int(m.group(4), 16), int(m.group(5), 16)
        sec.append((name, typ, addr, off, size))
        print(f'  {name:24s} {typ:10s} addr={addr:#x} off={off:#x} size={size:#x}')

TEXT = [s for s in sec if s[1] == 'PROGBITS' and s[4] > 0x100000 and s[2] < 0x6000000]
print('\ntext candidates:', [(s[0], hex(s[2]), hex(s[4])) for s in TEXT])

def file_off_to_vaddr(off):
    for name, typ, addr, foff, size in sec:
        if typ == 'PROGBITS' and foff <= off < foff + size:
            return addr + (off - foff)
    return None

targets = {}
for pat, label in [(b'3Str\x00', '3Str'), (b'8Glossary\x00', '8Glossary'),
                   (b'omnia_str\x00', 'omnia_str'), (b'omnia_glossary\x00', 'omnia_glossary')]:
    i = b.find(pat)
    if i >= 0:
        targets[label] = (i, file_off_to_vaddr(i))
        print(f'  {label}: file_off={i:#x} vaddr={targets[label][1] and hex(targets[label][1])}')

# scan .text for RIP-relative references to target vaddrs
def scan_refs(vaddr, textsec):
    _, _, taddr, toff, tsize = textsec
    seg = b[toff:toff + tsize]
    hits = []
    # LEA with RIP-relative: 48 8d /r modrm(00, rm=101) ; also 4c 8d
    for i in range(len(seg) - 7):
        if seg[i] in (0x48, 0x4c) and seg[i + 1] == 0x8d:
            modrm = seg[i + 2]
            if (modrm & 0xc7) == 0x05:
                disp = struct.unpack_from('<i', seg, i + 3)[0]
                tgt = taddr + i + 7 + disp
                if tgt == vaddr:
                    hits.append((taddr + i, 'lea'))
    return hits

for label, (off, va) in targets.items():
    if va is None:
        continue
    print(f'\n=== xrefs to {label} (vaddr {va:#x}) ===')
    total = 0
    for ts in TEXT:
        for addr, kind in scan_refs(va, ts):
            print(f'   {addr:#x} {kind}  bytes={b[addr-(taddr-toff) if False else 0:0]!r}' if False else f'   {addr:#x} {kind}')
            total += 1
    print('   total:', total)
