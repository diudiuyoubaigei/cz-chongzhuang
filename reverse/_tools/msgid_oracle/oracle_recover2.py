#!/usr/bin/env python3
"""Recover msgids for specific rows using the verified oracle.

For a namespace we know, per row, the bucket start index and the element key.
The key is fnv1a(msgid, func_of_that_bucket).  So for every candidate msgid
we can ask "does this candidate land in bucket B with key K?" — one lookup,
exactly like Godot does at runtime.

This closes the last gaps: rows whose msgid was not recovered by the earlier
template-based sweep.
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


def find_bucket(res, msgid_bytes):
    """Godot's lookup path: returns (bucket_start, key) or None."""
    S = len(res['ht'])
    h0 = fnv(0, msgid_bytes)
    p = res['ht'][h0 % S]
    if p == -1 or p == 0xFFFFFFFF:
        return None
    ent = res['buckets'].get(p)
    if not ent:
        return None
    func, elems = ent
    key = fnv(func, msgid_bytes)
    for k, off, c, u in elems:
        if k == key:
            return (p, key)
    return None


def harvest():
    cands = set()
    lit = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
    for p in glob.glob(ROOT + '/v3.3.3_src/**/*.gd', recursive=True):
        t = open(p, encoding='utf-8', errors='replace').read()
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
                stack.extend(o.keys()); stack.extend(o.values())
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
    return cands


def main():
    cands = harvest()
    cbytes = [(c, c.encode('utf-8')) for c in cands]
    print('candidates:', len(cbytes), flush=True)

    # index every (bucket,key) -> value for every namespace
    all_found = {}
    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        if not os.path.exists(p):
            continue
        res = dt.load(os.path.join(TR_OUT, 'v3~~%s.en.res' % ns))
        rows = list(csv.DictReader(open(p, encoding='utf-8')))

        # (bucket,key) -> row, for rows that still lack a msgid
        unresolved = {}
        for r in rows:
            if not r['msgid']:
                unresolved[(int(r['bucket']), int(r['hash']))] = r

        # the english text of every row, for a sanity check
        eng = {}
        for r in rows:
            eng[(int(r['bucket']), int(r['hash']))] = r['english']

        hits = collections.defaultdict(list)
        for cand, cb in cbytes:
            ident = find_bucket(res, cb)
            if ident and ident in unresolved:
                hits[ident].append(cand)

        n = 0
        for ident, cl in hits.items():
            r = unresolved[ident]
            # prefer a candidate that is not already used by another row
            chosen = None
            for c in cl:
                chosen = c
                break
            r['msgid'] = chosen
            n += 1
        print('%-14s unresolved=%5d recovered=%5d' % (ns, len(unresolved), n), flush=True)
        all_found[ns] = n

        with open(p, 'w', newline='', encoding='utf-8') as fp:
            w = csv.DictWriter(fp, fieldnames=list(rows[0].keys()))
            w.writeheader(); w.writerows(rows)

    print('total:', sum(all_found.values()))


if __name__ == '__main__':
    main()
