import struct, sys

B = '/home/diudiu/.local/share/Steam/steamapps/common/Kaetram/Kaetram.x86_64'
b = open(B, 'rb').read()

base, size = 0x126e8, 0x451350
rel = {}
for i in range(size // 24):
    off = base + i * 24
    r_off, r_info, r_add = struct.unpack_from('<QQq', b, off)
    if r_info == 8:
        rel[r_off] = r_add


def cstr(a, maxl=200):
    e = b.find(b'\x00', a)
    s = b[a:e][:maxl]
    try:
        t = s.decode('utf-8')
    except Exception:
        return repr(s)
    return t


start = int(sys.argv[1], 16)
cnt = int(sys.argv[2]) if len(sys.argv) > 2 else 12
for i in range(cnt):
    a = start + i * 8
    v = struct.unpack_from('<Q', b, a)[0]
    tgt = rel.get(a, v)
    extra = ''
    if 0x46f6c0 <= tgt < 0x46f6c0 + 0x4a21932:
        extra = ' <code>'
    elif 0x4e92000 <= tgt < 0x4e92000 + 0x710a98:
        extra = ' ; "%s"' % cstr(tgt)[:100]
    print('%016x  %016x%s' % (a, tgt, extra))
