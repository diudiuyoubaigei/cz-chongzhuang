#!/usr/bin/env python3
"""Try many transformations of the English value to recover the msgid."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import TR_OUT
import os, re, base64, sys, json, itertools
import ctypes

lib = ctypes.CDLL('/tmp/opencode/smaz.so')
lib.smaz_decompress.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
lib.smaz_decompress.restype = ctypes.c_int

TR_OUT = TR_OUT


def fnv(d, s: bytes):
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


def gen(v):
    """Many candidate forms of an English value."""
    plain = v
    yield plain
    yield plain.rstrip(' ')
    yield plain + ' '
    yield plain.replace('\n', '\\n')
    snake = re.sub(r'[^A-Za-z0-9]+', '_', v).strip('_').upper()
    yield snake
    yield snake.lower()
    yield ' '.join(snake.split('_'))
    # remove placeholders
    no_ph = re.sub(r'\{\{[^}]*\}\}', '', v).strip()
    if no_ph != v:
        yield no_ph
        yield re.sub(r'[^A-Za-z0-9]+', '_', no_ph).strip('_').upper()
    # first letter uppercase variants
    yield v[0].lower() + v[1:] if v else v
    yield v[0].upper() + v[1:] if v else v
    # prefix/suffix with common namespaces
    for p in ['npcs:', 'quests:', 'misc:', 'descriptions:', 'translations:',
              'achievements:', 'crafting:', 'housing_names:']:
        yield p + plain
        yield p + snake


def main():
    ns = sys.argv[1]
    res = load(TR_OUT + '/v3~~%s.en.res' % ns)
    S = len(res['ht'])
    entries = []
    for start, (func, elems) in res['buckets'].items():
        for key, off, comp, uncomp in elems:
            entries.append((start, key, value_of(res, off, comp, uncomp)))

    def hit(cand):
        sb = cand.encode('utf-8')
        p = res['ht'][fnv(0, sb) % S]
        if p == -1 or p == 0xFFFFFFFF:
            return None
        b = res['buckets'].get(p)
        if not b:
            return None
        func, elems = b
        want = fnv(func, sb)
        for key, off, comp, uncomp in elems:
            if key == want:
                return (p, key)
        return None

    found = {}
    for start, key, v in entries:
        for cand in gen(v):
            h = hit(cand)
            if h and h == (start, key):
                found[(start, key)] = cand
                break
    print('%s: %d/%d' % (ns, len(found), len(entries)))
    json.dump({f'{a}|{b}': c for (a, b), c in found.items()},
              open('/tmp/opencode/msgid_%s.json' % ns, 'w'), ensure_ascii=False)


main()
