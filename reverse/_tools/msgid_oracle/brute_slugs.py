#!/usr/bin/env python3
"""Targeted brute force for the remaining msgids.

The namespaces that still lack msgids (npcs, most of misc/quests) hold whole
sentences.  Their real msgids are sentence keys that the upstream project
builds from a slug of the text plus a category prefix.  Rather than guess, we
enumerate plausible forms and let the oracle decide:

    <prefix>:<slug>
    <prefix>:<slug>_<n>

Candidate prefixes come from the categories that are already proven to exist
(misc:, quests:, npcs:, abilities:, badges:, ...) and the slug is derived from
the English sentence.

Every accepted candidate is proven by the oracle, so a wrong guess simply
fails to match.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import KAETRAM, TR_OUT
import sys, csv, os, re, json, collections, itertools

sys.path.insert(0, '/home/diudiu/下载/kaetram源码/_tools')
import decode_translations as dt

ROOT = KAETRAM
TR_OUT = TR_OUT
NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']

PREFIXES = ['misc', 'quests', 'npcs', 'npc', 'abilities', 'badges', 'crafting',
            'enchant', 'lessons', 'resource', 'items', 'mobs', 'spells',
            'houses', 'fishing', 'trade', 'guilds', 'parties', 'pets',
            'store', 'wishingwell', 'colosseum', 'adventuring', 'effects',
            'sets', 'sheets', 'keys', 'ui', 'interface']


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


def slug(s):
    s = s.lower()
    s = re.sub(r'[^a-z0-9]+', '_', s)
    return s.strip('_')


def variants(text):
    base = slug(text)
    if not base:
        return
    yield base
    for n in range(1, 4):
        yield '%s_%d' % (base, n)


def main():
    total_new = 0
    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        rows = list(csv.DictReader(open(p, encoding='utf-8')))
        unres = [r for r in rows if not r['msgid']]
        if not unres:
            continue
        res = dt.load(os.path.join(TR_OUT, 'v3~~%s.en.res' % ns))
        want = {(int(r['bucket']), int(r['hash'])): r for r in unres}

        # generate candidates per unresolved row
        per_row = []
        seen = set()
        for r in unres:
            cands = []
            for v in variants(r['english']):
                if v in seen:
                    continue
                seen.add(v)
                cands.append(v)
                for pre in PREFIXES:
                    cands.append('%s:%s' % (pre, v))
            per_row.append((r, cands))

        found = 0
        for r, cands in per_row:
            for c in cands:
                ident = bucket_of(res, c.encode('utf-8'))
                if ident and ident in want:
                    r['msgid'] = c
                    found += 1
                    break
        print('%-14s unresolved=%5d recovered=%5d' % (ns, len(unres), found), flush=True)
        total_new += found

        with open(p, 'w', newline='', encoding='utf-8') as fp:
            w = csv.DictWriter(fp, fieldnames=list(rows[0].keys()))
            w.writeheader(); w.writerows(rows)

    print('total:', total_new)


if __name__ == '__main__':
    main()
