import os, re, json, glob, hashlib, zlib, base64
import ctypes

lib = ctypes.CDLL('/tmp/opencode/smaz.so')
lib.smaz_decompress.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
lib.smaz_decompress.restype = ctypes.c_int

TR_OUT = '/tmp/opencode/tr_out'
DATA = '/home/diudiu/下载/kaetram源码/v3.3.3/data'


def fnv(d, s):
    if d == 0:
        d = 0x1000193
    for b in s:
        d = ((d * 0x1000193) ^ b) & 0xFFFFFFFF
    return d


def parse_arr(text, name):
    m = re.search(r'^%s = PackedInt32Array\(([^)]*)\)$' % name, text, re.S | re.M)
    if not m:
        return []
    body = m.group(1).strip()
    return [int(x) for x in body.split(',')] if body else []


def parse_bytes(text, name):
    m = re.search(r'^%s = PackedByteArray\((.*?)\)$' % name, text, re.S | re.M)
    if not m:
        return b''
    return b''.join(base64.b64decode(x) for x in re.findall(r'"([A-Za-z0-9+/=]*)"', m.group(1)))


def load(path):
    text = open(path, 'r', errors='replace').read()
    ht = parse_arr(text, 'hash_table')
    bt = parse_arr(text, 'bucket_table')
    strings = parse_bytes(text, 'strings')
    buckets = {}
    i = 0
    while i < len(bt):
        start = i
        size = bt[i]
        func = bt[i + 1] & 0xFFFFFFFF
        i += 2
        elems = []
        for _ in range(size):
            elems.append((bt[i] & 0xFFFFFFFF, bt[i + 1] & 0xFFFFFFFF,
                          bt[i + 2] & 0xFFFFFFFF, bt[i + 3] & 0xFFFFFFFF))
            i += 4
        buckets[start] = (func, elems)
    return dict(ht=ht, buckets=buckets, strings=strings)


def value_of(res, off, comp, uncomp):
    raw = res['strings'][off:off + comp]
    if comp == uncomp:
        v = raw
    else:
        buf = ctypes.create_string_buffer(uncomp + 1)
        n = lib.smaz_decompress(raw, comp, buf, uncomp)
        if n < 0:
            return None
        v = buf.raw[:n]
    return v.rstrip(b'\x00').decode('utf-8', 'replace')


def main():
    ns = 'npcs'
    res = load(TR_OUT + '/v3~~%s.en.res' % ns)
    S = len(res['ht'])

    def hit(c):
        sb = c.encode()
        pp = res['ht'][fnv(0, sb) % S]
        if pp == -1 or pp == 0xFFFFFFFF:
            return None
        b = res['buckets'].get(pp)
        if not b:
            return None
        want = fnv(b[0], sb)
        for k, _, _, _ in b[1]:
            if k == want:
                return (pp, k)
        return None

    vals = []
    for st, (f, elems) in res['buckets'].items():
        for k, off, comp, uncomp in elems:
            vals.append(value_of(res, off, comp, uncomp))

    npcs = json.load(open(DATA + '/npcs.json', encoding='utf-8'))
    names = {k: v.get('name', '') for k, v in npcs.items()}

    cands = set()
    # 1. numeric-index based
    for i in range(0, 300):
        for p in ('', 'npcs:', 'npcs_', 'npc_', 'npc:', 'dialogue:', 'dialog_'):
            cands.add(f'{p}{i}')
            cands.add(f'{p}{i:03d}')
            cands.add(f'{p}{i:04d}')
    # 2. npc-key / name based
    for k, nm in names.items():
        for i in range(0, 12):
            for sep in (':', '_', '.', '-', '#', '|'):
                for p in ('', 'npcs:', 'npcs_', 'npc_', 'dialogue_', 'dialogue:'):
                    cands.add(f'{p}{k}{sep}{i}')
                    cands.add(f'{p}{nm}{sep}{i}')
    # 3. value based
    for v in vals:
        snake = re.sub(r'[^A-Za-z0-9]+', '_', v).strip('_')
        for p in ('', 'npcs:', 'npcs_'):
            cands.add(p + v)
            cands.add(p + snake)
            cands.add(p + snake.upper())
            cands.add(p + v.lower())
            cands.add(p + v[:40])
            cands.add(p + hashlib.md5(v.encode()).hexdigest())
            cands.add(p + hashlib.sha1(v.encode()).hexdigest())
            cands.add(p + str(zlib.crc32(v.encode())))
    cands.discard('')
    print('cands', len(cands), flush=True)
    found = {}
    for c in cands:
        h = hit(c)
        if h:
            found[h] = c
    print('hits', len(found))
    for h, c in list(found.items())[:30]:
        print(repr(c))


main()
