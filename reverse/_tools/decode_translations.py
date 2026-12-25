#!/usr/bin/env python3
"""Recover msgid -> value mappings for every locale of an OptimizedTranslation.

Layout (Godot core/string/optimized_translation.cpp):
  hash_table  : PackedInt32Array, size S (prime).  ht[h0 % S] = word index of the
                bucket in bucket_table, or -1.
  bucket_table: PackedInt32Array, flat.  A bucket starts at a word index and is
                laid out as: [size, func, (key, str_offset, comp_size,
                uncomp_size) * size].
  strings     : PackedByteArray, concatenated values (smaz compressed unless
                comp_size == uncomp_size).

Lookup of a source msgid:
  h0   = fnv1a(msgid, seed 0)
  p    = hash_table[h0 % S]
  func = bucket_table[p + 1]
  key  = fnv1a(msgid, seed func)
  -> the element whose 'key' equals that.

The English resources have msgid == value (the CSV 'key' column is the English
source text), so the full msgid set can be recovered from them and then every
other locale resolved by hash.
"""
import os, re, base64, glob, csv
import ctypes

lib = ctypes.CDLL('/tmp/opencode/smaz.so')
lib.smaz_decompress.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
lib.smaz_decompress.restype = ctypes.c_int

TR_OUT = '/tmp/opencode/tr_out'
ROOT = '/home/diudiu/下载/kaetram源码'
OUT = os.path.join(ROOT, 'translations')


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
    lm = re.search(r'^locale = "([^"]*)"', text, re.M)
    locale = lm.group(1) if lm else ''
    # map word-index -> (func, elems)
    buckets = {}
    i = 0
    while i < len(bt):
        start = i
        size = bt[i]
        func = bt[i + 1] & 0xFFFFFFFF
        i += 2
        elems = []
        for _ in range(size):
            elems.append((bt[i] & 0xFFFFFFFF, bt[i+1] & 0xFFFFFFFF,
                          bt[i+2] & 0xFFFFFFFF, bt[i+3] & 0xFFFFFFFF))
            i += 4
        buckets[start] = (func, elems)
    return dict(locale=locale, ht=ht, bt=bt, buckets=buckets, strings=strings)


def value_of(res, off, comp, uncomp):
    raw = res['strings'][off:off + comp]
    if comp == uncomp:
        return raw
    buf = ctypes.create_string_buffer(uncomp + 1)
    n = lib.smaz_decompress(raw, comp, buf, uncomp)
    return None if n < 0 else buf.raw[:n]


def lookup(res, msgid: bytes):
    S = len(res['ht'])
    if S == 0:
        return None
    h0 = fnv(0, msgid)
    p = res['ht'][h0 % S]
    if p == -1 or p == 0xFFFFFFFF:
        return None
    b = res['buckets'].get(p)
    if not b:
        return None
    func, elems = b
    want = fnv(func, msgid)
    for key, off, comp, uncomp in elems:
        if key == want:
            return value_of(res, off, comp, uncomp)
    return None


def all_values(res):
    for func, elems in res['buckets'].values():
        for key, off, comp, uncomp in elems:
            yield key, value_of(res, off, comp, uncomp)


def main():
    os.makedirs(OUT, exist_ok=True)
    res = {}
    for f in sorted(glob.glob(TR_OUT + '/*.res')):
        base = os.path.basename(f)[:-len('.res')]
        pref, rest = base.split('~~', 1)
        res[(pref, rest)] = load(f)

    # 1) recover msgids from the English resources
    msgids = {}
    for (pref, rest), r in res.items():
        if r['locale'] != 'en':
            continue
        got = msgids.setdefault(rest, set())
        for key, v in all_values(r):
            if v is None:
                continue
            if lookup(r, v) == v:
                got.add(v)
    print('namespaces with msgids:', len(msgids),
          'total msgids:', sum(len(s) for s in msgids.values()))

    # 2) map every locale
    written = 0
    for (pref, rest), r in sorted(res.items()):
        loc = r['locale']
        ns = re.sub(r'\.[a-z]{2}(-[A-Za-z]{2,4})?$', '', rest)
        ids = sorted(msgids.get(rest, []))
        d = os.path.join(OUT, f'{ns}.{loc}')
        os.makedirs(d, exist_ok=True)
        rows = []
        for mid in ids:
            v = lookup(r, mid)
            if v is None:
                continue
            rows.append((mid.decode('utf-8', 'replace'), v.decode('utf-8', 'replace')))
        with open(os.path.join(d, 'messages.csv'), 'w', newline='', encoding='utf-8') as fp:
            w = csv.writer(fp)
            w.writerow(['msgid', 'translation'])
            w.writerows(rows)
        written += len(rows)
    print('wrote', written, 'rows')


main()
