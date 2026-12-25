#!/usr/bin/env python3
"""Check which tr() keys used by the fork actually resolve.

Two questions:
  1) Does the key exist in the shipped OptimizedTranslation resources?
     (runtime behaviour -> the shipped .translation files)
  2) Do we know the msgid (so the row can be edited in a CSV)?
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


def main():
    # ---- harvest tr() keys from the fork
    trk = re.compile(r'\btr\(\s*"((?:[^"\\]|\\.)*)"')
    trk2 = re.compile(r'TranslationServer\.translate\(\s*"((?:[^"\\]|\\.)*)"')
    keys = set()
    for p in glob.glob(ROOT + '/fork_base/**/*.gd', recursive=True):
        if '/addons/' in p:
            continue
        t = open(p, encoding='utf-8', errors='replace').read()
        for r in (trk, trk2):
            for m in r.finditer(t):
                keys.add(m.group(1))
    print('tr() keys in fork (excl. addons):', len(keys))

    # ---- load all namespaces' resources
    res = {}
    for ns in NS:
        for pref in ('v3', 'patch'):
            p = os.path.join(TR_OUT, '%s~~%s.en.res' % (pref, ns))
            if os.path.exists(p):
                res.setdefault(ns, []).append(dt.load(p))

    # ---- known msgids
    known = set()
    per_ns_known = collections.defaultdict(set)
    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        if not os.path.exists(p):
            continue
        for r in csv.DictReader(open(p, encoding='utf-8')):
            if r['msgid']:
                known.add(r['msgid'])
                per_ns_known[ns].add(r['msgid'])
    print('known msgids:', len(known))

    # ---- resolve
    resolved = []
    unresolved = []
    for k in keys:
        hit = False
        for ns, rl in res.items():
            for r in rl:
                if dt.lookup(r, k.encode('utf-8')) is not None:
                    hit = True
                    break
            if hit:
                break
        (resolved if hit else unresolved).append(k)

    print('resolved in shipped resources : %5d' % len(resolved))
    print('NOT resolved                  : %5d' % len(unresolved))
    unk_with_msgid = [k for k in unresolved if k in known]
    print('  of which msgid is known     : %5d' % len(unk_with_msgid))

    # of the resolved ones, do we know the msgid? (needed to edit)
    res_known = [k for k in resolved if k in known]
    print('resolved AND msgid known      : %5d' % len(res_known))
    print('resolved but msgid UNKNOWN    : %5d' % (len(resolved) - len(res_known)))

    json.dump({'resolved': sorted(resolved), 'unresolved': sorted(unresolved)},
              open('/tmp/opencode/tr_keys.json', 'w'), ensure_ascii=False)

    print('\n-- sample unresolved --')
    for k in sorted(unresolved)[:20]:
        print('   ', repr(k))


if __name__ == '__main__':
    main()
