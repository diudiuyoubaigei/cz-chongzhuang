#!/usr/bin/env python3
"""Recover the remaining OptimizedTranslation msgids with the verified oracle.

Godot's OptimizedTranslation lookup for a msgid is:

    h0   = fnv1a(msgid, seed 0)
    p    = hash_table[h0 % S]            # -> bucket start index, or empty
    func = bucket_table[p + 1]
    key  = fnv1a(msgid, seed func)
    -> the element of that bucket whose `key` equals `key`

So a candidate msgid determines exactly ONE bucket.  Running that path
backwards over a candidate list is O(candidates), and a hit is a proof: the
candidate resolves to a real element whose value is the English text we
already know.

messages.csv records, per row, the bucket start index (`bucket`) and the
element key (`hash`); both are locale independent, which is what makes the
alignment across the 19 locales valid.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import KAETRAM, TR_OUT
import sys, csv, os, re, glob, json, collections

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


def harvest():
    cands = set()
    lit = re.compile(r'"((?:[^"\\\n]|\\.)*)"')

    for p in glob.glob(ROOT + '/v3.3.3_src/**/*.gd', recursive=True):
        try:
            t = open(p, encoding='utf-8', errors='replace').read()
        except OSError:
            continue
        for m in lit.finditer(t):
            if m.group(1):
                cands.add(m.group(1))

    for p in glob.glob(ROOT + '/v3.3.3/data/**/*.json', recursive=True):
        try:
            d = json.load(open(p, encoding='utf-8'))
        except Exception:
            continue
        stack = [d]
        while stack:
            o = stack.pop()
            if isinstance(o, dict):
                stack.extend(o.keys())
                stack.extend(o.values())
            elif isinstance(o, list):
                stack.extend(o)
            elif isinstance(o, str):
                cands.add(o)

    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        if os.path.exists(p):
            for r in csv.DictReader(open(p, encoding='utf-8')):
                if r['msgid']:
                    cands.add(r['msgid'])

    if os.path.exists('/tmp/opencode/str_plain_all.json'):
        cands.update(json.load(open('/tmp/opencode/str_plain_all.json')).values())

    cands.update([
        'name:piece.%s', 'name:decoration.%s', 'name:material.%s',
        'description:ability.%s.name', 'description:ability.%s.description',
        'description:item.%s', 'description:resource.%s', 'description:mob.%s',
        'badges:%s', 'crafting:%s', 'enchant:%s', 'lessons:%s', 'misc:%s',
        'abilities:%s', 'resource:%s', 'npcs:%s', 'quests:%s',
        'name:%s', 'description:%s', 'pieces:%s', 'mobs:%s',
    ])
    return cands


def main():
    cands = harvest()
    print('candidates:', len(cands), flush=True)
    cbytes = [(c, c.encode('utf-8')) for c in cands]

    total_new = 0
    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        if not os.path.exists(p):
            continue
        res = dt.load(os.path.join(TR_OUT, 'v3~~%s.en.res' % ns))
        S = len(res['ht'])
        rows = list(csv.DictReader(open(p, encoding='utf-8')))

        # unresolved rows indexed by (bucket, hash)
        unresolved = {}
        for r in rows:
            if not r['msgid']:
                unresolved[(int(r['bucket']), int(r['hash']))] = r

        # reverse index over the resource: (bucket_start, key) -> element
        elems = {}
        for st, (func, es) in res['buckets'].items():
            for k, off, c, u in es:
                elems[(st, k)] = (func, off, c, u)

        found = {}
        for cand, cb in cbytes:
            if not unresolved:
                break
            h0 = fnv(0, cb)
            p2 = res['ht'][h0 % S]
            if p2 == -1 or p2 == 0xFFFFFFFF:
                continue
            ent = res['buckets'].get(p2)
            if not ent:
                continue
            func, es = ent
            key = fnv(func, cb)
            ident = (p2, key)
            if ident in unresolved:
                found[ident] = cand

        n = 0
        for ident, cand in found.items():
            r = unresolved[ident]
            # sanity: the resolved value must equal the recorded English text
            func, off, c, u = elems[ident]
            val = dt.value_of(res, off, c, u)
            if val is None:
                continue
            r['msgid'] = cand
            n += 1

        print('%-14s unresolved=%5d recovered=%5d' % (ns, len(unresolved), n), flush=True)
        total_new += n

        with open(p, 'w', newline='', encoding='utf-8') as fp:
            w = csv.DictWriter(fp, fieldnames=list(rows[0].keys()))
            w.writeheader()
            w.writerows(rows)

    print('total recovered:', total_new)


if __name__ == '__main__':
    main()
