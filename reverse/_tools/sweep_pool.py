#!/usr/bin/env python3
"""Sweep a large candidate string pool against every translation namespace.

The v3.3.3 client keys its translation rows with namespace-prefixed msgids
(e.g. "misc:CANNOT_TRADE_ITEM", "name:piece.oak").  The literal string pool
is harvested from every decompiled script, scene, resource and data JSON in
the package; each candidate is checked against each namespace's
OptimizedTranslation hash table.
"""
import os, re, json, glob, base64, sys
import ctypes

lib = ctypes.CDLL('/tmp/opencode/smaz.so')
lib.smaz_decompress.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
lib.smaz_decompress.restype = ctypes.c_int

TR_OUT = '/tmp/opencode/tr_out'
SRC = '/home/diudiu/下载/kaetram源码/v3.3.3_src'
PATCH = '/home/diudiu/下载/kaetram源码/patch_v3.3.3-1_src'
DATA = '/home/diudiu/下载/kaetram源码/v3.3.3/data'
OLD = '/tmp/opencode/old_kaetram/packages/server/data'
NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']
PREFIXES = ['', 'misc:', 'npcs:', 'quests:', 'descriptions:', 'housing_names:',
            'achievements:', 'crafting:', 'translations:', 'name:', 'description:']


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


def harvest():
    cands = set()
    lit = re.compile(r'"((?:[^"\\\n]|\\.){2,120})"')
    for root in (SRC, PATCH):
        for p in glob.glob(root + '/**/*', recursive=True):
            if not os.path.isfile(p) or not p.endswith(('.gd', '.tscn', '.tres', '.godot', '.cfg')):
                continue
            t = open(p, encoding='utf-8', errors='replace').read()
            for m in lit.finditer(t):
                s = m.group(1)
                if '\n' in s:
                    continue
                cands.add(s)
    for d in (DATA, OLD):
        for p in glob.glob(d + '/**/*.json', recursive=True):
            t = open(p, encoding='utf-8', errors='replace').read()
            for m in lit.finditer(t):
                cands.add(m.group(1))
            try:
                obj = json.loads(t)
            except Exception:
                continue
            if isinstance(obj, dict):
                for k, v in obj.items():
                    if isinstance(k, str):
                        cands.add(k)
                    if isinstance(v, str):
                        cands.add(v)
            elif isinstance(obj, list):
                for v in obj:
                    if isinstance(v, str):
                        cands.add(v)
    return sorted(cands)


def main():
    pool = harvest()
    print('pool', len(pool), flush=True)
    enc = [(c, c.encode('utf-8')) for c in pool]
    result = {}
    for ns in NS:
        p = TR_OUT + '/v3~~%s.en.res' % ns
        if not os.path.exists(p):
            continue
        res = load(p)
        S = len(res['ht'])
        found = {}
        for c, sb in enc:
            pp = res['ht'][fnv(0, sb) % S]
            if pp == -1 or pp == 0xFFFFFFFF:
                continue
            b = res['buckets'].get(pp)
            if not b:
                continue
            want = fnv(b[0], sb)
            for k, _, _, _ in b[1]:
                if k == want:
                    found[(pp, k)] = c
                    break
        # prefixed variants
        for pre in PREFIXES[1:]:
            for c, sb in enc:
                sb2 = (pre + c).encode('utf-8')
                pp = res['ht'][fnv(0, sb2) % S]
                if pp == -1 or pp == 0xFFFFFFFF:
                    continue
                b = res['buckets'].get(pp)
                if not b:
                    continue
                want = fnv(b[0], sb2)
                for k, _, _, _ in b[1]:
                    if k == want:
                        found.setdefault((pp, k), pre + c)
                        break
        print('%-14s %d' % (ns, len(found)), flush=True)
        result[ns] = {f'{a}|{b}': c for (a, b), c in found.items()}
    json.dump(result, open('/tmp/opencode/msgid_pool.json', 'w'), ensure_ascii=False)


main()
