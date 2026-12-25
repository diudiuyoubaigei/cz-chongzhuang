#!/usr/bin/env python3
"""Harvest every translation key the client data files reference.

The client's own data/*.json files already contain the msgids (e.g.
`thedesertkey:OBJECTIVE_0`), and the server-side upstream repository holds
the npc/quest dialogue keys.  Everything is verified against the shipped
OptimizedTranslation resources with the hash oracle before being accepted.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import KAETRAM, TR_OUT, UPSTREAM
import sys, os, csv, re, glob, json, collections

sys.path.insert(0, '/home/diudiu/下载/kaetram源码/_tools')
import decode_translations as dt

ROOT = KAETRAM
TR_OUT = TR_OUT
NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']


def fnv(d, s):
    if d == 0:
        d = 0x1000193
    for b in s:
        d = ((d * 0x1000193) ^ b) & 0xFFFFFFFF
    return d


def bucket_of(res, cb):
    S = len(res['ht'])
    h0 = fnv(0, cb)
    p = res['ht'][h0 % S]
    if p == -1 or p == 0xFFFFFFFF:
        return None
    ent = res['buckets'].get(p)
    if not ent:
        return None
    func, elems = ent
    key = fnv(func, cb)
    for k, off, c, u in elems:
        if k == key:
            return (p, key)
    return None


def harvest():
    keys = set()

    # 1) every string in the client's data JSONs
    def walk(o):
        if isinstance(o, dict):
            for k, v in o.items():
                keys.add(k) if isinstance(k, str) else None
                walk(v)
        elif isinstance(o, list):
            for v in o:
                walk(v)
        elif isinstance(o, str):
            keys.add(o)

    for p in glob.glob(ROOT + '/v3.3.3/data/**/*.json', recursive=True):
        try:
            walk(json.load(open(p, encoding='utf-8')))
        except Exception:
            pass

    # 2) every string literal in the decompiled client sources
    lit = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
    for p in glob.glob(ROOT + '/v3.3.3_src/**/*.gd', recursive=True):
        t = open(p, encoding='utf-8', errors='replace').read()
        for m in lit.finditer(t):
            if m.group(1):
                keys.add(m.group(1))

    # 3) upstream server keys and i18n tables
    OPEN = UPSTREAM
    pat = re.compile(r"['\"`]([a-z_]+):([A-Z][A-Z0-9_]*)")
    for p in glob.glob(OPEN + '/packages/**/*.ts', recursive=True):
        if 'node_modules' in p:
            continue
        t = open(p, encoding='utf-8', errors='replace').read()
        for m in pat.finditer(t):
            keys.add('%s:%s' % (m.group(1), m.group(2)))
    decl = re.compile(r"^\s*([A-Z][A-Z0-9_]*)\s*:", re.M)
    for p in glob.glob(OPEN + '/packages/common/i18n/*/*.ts'):
        nsname = os.path.basename(os.path.dirname(p))
        t = open(p, encoding='utf-8', errors='replace').read()
        for m in decl.finditer(t):
            keys.add('%s:%s' % (nsname, m.group(1)))

    # 4) upstream quest / npc data
    for p in glob.glob(OPEN + '/packages/server/data/**/*.json', recursive=True):
        try:
            walk(json.load(open(p, encoding='utf-8')))
        except Exception:
            pass

    # 5) already recovered msgids everywhere
    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        if os.path.exists(p):
            for r in csv.DictReader(open(p, encoding='utf-8')):
                if r['msgid']:
                    keys.add(r['msgid'])

    return keys


def main():
    keys = harvest()
    print('candidates:', len(keys), flush=True)
    cbytes = [(k, k.encode('utf-8')) for k in keys]

    total = 0
    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        rows = list(csv.DictReader(open(p, encoding='utf-8')))
        unres = {(int(r['bucket']), int(r['hash'])): r for r in rows if not r['msgid']}
        if not unres:
            continue
        res = dt.load(os.path.join(TR_OUT, 'v3~~%s.en.res' % ns))
        found = 0
        for cand, cb in cbytes:
            ident = bucket_of(res, cb)
            if ident and ident in unres:
                unres[ident]['msgid'] = cand
                found += 1
        print('%-14s unresolved=%5d recovered=%5d' % (ns, len(unres), found), flush=True)
        total += found
        with open(p, 'w', newline='', encoding='utf-8') as fp:
            w = csv.DictWriter(fp, fieldnames=list(rows[0].keys()))
            w.writeheader(); w.writerows(rows)
    print('total recovered:', total)


if __name__ == '__main__':
    main()
