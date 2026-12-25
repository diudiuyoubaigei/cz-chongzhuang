#!/usr/bin/env python3
"""Recover the `npcs` / `misc` namespace msgids from upstream server data.

The client package does not contain these keys (proved: a 75k-candidate
sweep found zero), because the server sends the *key* to the client and the
client resolves it with tr().

But the upstream open-source server (Kaetram-Open) ships the very dialogue
that produced these English strings.  If we can locate a row's English text
inside the upstream quest/NPC data, we learn the quest id, the NPC and the
line index -- and can then enumerate plausible key spellings, letting the
hash oracle decide which one is correct.
"""
import sys, csv, os, re, json, glob, collections

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import NS, TRANSLATIONS, TR_OUT, UPSTREAM

import decode_translations as dt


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


def norm(s):
    """loose normalisation so we can match upstream text to shipped text"""
    s = s.lower()
    s = s.replace('\u2019', "'").replace('\u2018', "'")
    s = s.replace('\u201c', '"').replace('\u201d', '"')
    s = re.sub(r'\s+', ' ', s)
    return s.strip()


def harvest_dialogue():
    """english text -> list of (questkey, npckey, index) contexts"""
    ctx = collections.defaultdict(list)
    for p in glob.glob(UPSTREAM + '/packages/server/data/quests/**/*.json', recursive=True):
        qkey = os.path.basename(p)[:-5]
        try:
            d = json.load(open(p, encoding='utf-8'))
        except Exception:
            continue
        stages = d.get('stages') or {}
        for skey, stage in stages.items():
            if not isinstance(stage, dict):
                continue
            npc = stage.get('npc', '')
            for field in ('text', 'completedText', 'hasItemText'):
                for i, line in enumerate(stage.get(field) or []):
                    if isinstance(line, str):
                        ctx[norm(line)].append((qkey, npc, skey, field, i))
    for p in glob.glob(UPSTREAM + '/packages/server/data/npcs.json'):
        try:
            d = json.load(open(p, encoding='utf-8'))
        except Exception:
            continue
        for nkey, npc in d.items():
            if not isinstance(npc, dict):
                continue
            for i, line in enumerate(npc.get('text') or []):
                if isinstance(line, str):
                    ctx[norm(line)].append((nkey, nkey, '-', 'text', i))
    return ctx


def main():
    ctx = harvest_dialogue()
    print('upstream dialogue lines indexed: %d' % len(ctx))

    total = 0
    for ns in ('npcs', 'misc', 'quests'):
        p = os.path.join(TRANSLATIONS, ns, 'messages.csv')
        rows = list(csv.DictReader(open(p, encoding='utf-8')))
        unres = {(int(r['bucket']), int(r['hash'])): r for r in rows if not r['msgid']}
        if not unres:
            continue
        res = dt.load(os.path.join(TR_OUT, 'v3~~%s.en.res' % ns))

        found = 0
        tried = collections.Counter()
        for r in unres.values():
            en = norm(r['english'])
            hits = ctx.get(en)
            if not hits:
                continue
            for (qkey, npc, skey, field, i) in hits:
                tried[ns] += 1
                base = '%s:%s' % (qkey, field.upper())
                cands = [
                    '%s:%d' % (qkey, i),
                    '%s:%s:%d' % (qkey, field.upper(), i),
                    '%s:%s:%s:%d' % (ns, qkey, field.upper(), i),
                    '%s:%d' % (npc, i),
                    '%s:%s:%d' % (npc, field.upper(), i),
                    '%s:%s:%s' % (ns, npc, field.upper()),
                    '%s:%s:%d' % (ns, npc, i),
                    '%s:%s:%s:%d' % (ns, npc, field.upper(), i),
                    '%s:%s' % (ns, npc),
                ]
                for c in cands:
                    ident = bucket_of(res, c.encode('utf-8'))
                    if ident and ident in unres:
                        unres[ident]['msgid'] = c
                        found += 1
                        break
                else:
                    continue
                break
        print('%-8s unresolved=%5d  dialogue-matched=%5d  tried=%5d'
              % (ns, len(unres), found, tried[ns]), flush=True)
        total += found
        with open(p, 'w', newline='', encoding='utf-8') as fp:
            w = csv.DictWriter(fp, fieldnames=list(rows[0].keys()))
            w.writeheader(); w.writerows(rows)
    print('total recovered:', total)


if __name__ == '__main__':
    main()
