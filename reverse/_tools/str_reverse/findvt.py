import struct, re, subprocess, sys

B = '/home/diudiu/.local/share/Steam/steamapps/common/Kaetram/Kaetram.x86_64'
b = open(B, 'rb').read()

# .rela.dyn : off 0x126e8 size 0x451350
base, size = 0x126e8, 0x451350
n = size // 24
rel = []
for i in range(n):
    off = base + i * 24
    r_off, r_info, r_add = struct.unpack_from('<QQq', b, off)
    if r_info == 8:  # R_X86_64_RELATIVE
        rel.append((r_off, r_add))
print('relative relocs', len(rel))

targets = {}
for name in sys.argv[1:]:
    targets[int(name, 16)] = name

# find vtables: a slot whose addend == typeinfo addr
for ti, nm in targets.items():
    hits = [off for off, add in rel if add == ti]
    print('typeinfo', nm, hex(ti), '-> vtable[1] slots', [hex(x) for x in hits])
    for h in hits:
        print('   vtable =', hex(h - 8))
