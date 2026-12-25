#!/usr/bin/env python3
"""Recover translation msgids by transforming the English value into
plausible key forms and hashing them against the resource.

Godot CSV translations use a key column; the shipped .translation only keeps
the hash of that key.  Many keys are simply the English text, others are
SCREAMING_SNAKE keys or namespace-qualified keys.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import TR_OUT
import os, re, base64, glob, sys, json, itertools
import ctypes

lib = ctypes.CDLL('/tmp/opencode/smaz.so')
lib.smaz_decompress.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
lib.smaz_decompress.restype = ctypes.c_int

TR_OUT = TR_OUT
NS_LIST = ['achievements', 'crafting', 'descriptions', 'housing_names',
           'misc', 'npcs', 'quests', 'translations']
PREFIXES = ['', 'misc:', 'npcs:', 'quests:', 'descriptions:', 'housing_names:',
            'achievements:', 'crafting:', 'translations:', 'name:', 'description:']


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


def variants(v):
    """Yield plausible key forms derived from an English string."""
    plain = v
    snake = re.sub(r'[^A-Za-z0-9]+', '_', v).strip('_').upper()
    snake2 = re.sub(r'[^A-Za-z0-9]+', '_', v).strip('_')
    yield plain
    yield snake
    yield snake2
    # drop leading articles / trailing parentheses variants
    base = re.sub(r'\s*\([^)]*\)\s*$', '', v).strip()
    if base != v:
        yield base
        yield re.sub(r'[^A-Za-z0-9]+', '_', base).strip('_').upper()
    # BBCode stripped
    stripped = re.sub(r'\[/?[a-zA-Z]+\]', '', v).strip()
    if stripped != v:
        yield stripped
        yield re.sub(r'[^A-Za-z0-9]+', '_', stripped).strip('_').upper()


def main():
    for ns in NS_LIST:
        path = TR_OUT + '/v3~~%s.en.res' % ns
        if not os.path.exists(path):
            continue
        res = load(path)
        S = len(res['ht'])
        entries = []
        for start, (func, elems) in res['buckets'].items():
            for key, off, comp, uncomp in elems:
                entries.append((start, key, value_of(res, off, comp, uncomp)))

        def lookup(cand):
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
            for base in variants(v):
                for pre in PREFIXES:
                    cand = pre + base
                    h = lookup(cand)
                    if h and h[0] == start and h[1] == key:
                        found[(start, key)] = cand
                        break
                else:
                    continue
                break
        print('%-14s %d/%d recovered by transform' % (ns, len(found), len(entries)))
        json.dump({f'{a}|{b}': c for (a, b), c in found.items()},
                  open('/tmp/opencode/msgid_%s.json' % ns, 'w'), ensure_ascii=False)


main()
