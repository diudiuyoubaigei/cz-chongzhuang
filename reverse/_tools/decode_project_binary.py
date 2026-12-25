#!/usr/bin/env python3
"""Decode Godot's binary project settings file (project.binary).

Format (core/config/config_file.cpp, _parse / _internal_save):
  magic 0x46494352 ("RCIF" little endian) | u64 length | u32 count
  then `count` sections:
     u32 len + section name
     u32 len + section name   (variant type marker for the section)
     u32 len + data
"""
import struct, sys

P = '/home/diudiu/下载/kaetram源码/v3.3.3/project.binary'


def main():
    d = open(P, 'rb').read()
    magic = d[:4]
    print('magic', magic, magic[::-1])
    if magic[::-1] != b'RCIF':
        print('not a ConfigFile binary; dumping printable strings instead')
        import re
        out = []
        for m in re.finditer(rb'[ -~]{4,}', d):
            out.append(m.group().decode())
        print('\n'.join(out[:200]))
        return
    off = 4
    (length,) = struct.unpack_from('<Q', d, off); off += 8
    (count,) = struct.unpack_from('<I', d, off); off += 4
    print('length', length, 'count', count)
    for _ in range(count):
        (slen,) = struct.unpack_from('<I', d, off); off += 4
        name = d[off:off + slen]; off += slen
        (vlen,) = struct.unpack_from('<I', d, off); off += 4
        vtype = d[off:off + vlen]; off += vlen
        (dlen,) = struct.unpack_from('<I', d, off); off += 4
        data = d[off:off + dlen]; off += dlen
        print('SECTION', name, vtype[:40], len(data))


main()
