#!/usr/bin/env python3
"""Merge every msgid recovery source into one map per namespace."""
import json, glob, os, re, csv

NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']
OUT = '/tmp/opencode/msgid_merged.json'

merged = {ns: {} for ns in NS}


def add(ns, d):
    for k, v in d.items():
        merged[ns].setdefault(k, v)


for p in glob.glob('/tmp/opencode/msgid_*.json'):
    name = os.path.basename(p)
    if name == 'msgid_merged.json':
        continue
    base = name[len('msgid_'):-len('.json')]
    if base.startswith('gen_'):
        base = base[4:]
    if base in NS:
        try:
            d = json.load(open(p))
        except Exception:
            continue
        add(base, d)
        print('+', name, len(d))
    elif base in ('ts', 'pool', 'tr'):
        d = json.load(open(p))
        for ns, m in d.items():
            add(ns, m)
        print('+', name, {k: len(v) for k, v in d.items()})

json.dump(merged, open(OUT, 'w'), ensure_ascii=False)
print('total', {k: len(v) for k, v in merged.items()})
