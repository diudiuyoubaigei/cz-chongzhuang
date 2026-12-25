#!/usr/bin/env python3
"""Attribute every runtime msgid to its namespace, and report whether the
namespaces whose msgids are still unknown (npcs, most of misc/quests) are
actually used by the client at runtime.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import KAETRAM
import sys, os, csv, json, collections

sys.path.insert(0, '/home/diudiu/下载/kaetram源码/_tools')
import decode_translations as dt

ROOT = KAETRAM
NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']


def main():
    res = {ns: dt.load('/tmp/opencode/tr_out/v3~~%s.en.res' % ns) for ns in NS}

    def ns_of(k):
        for ns, r in res.items():
            if dt.lookup(r, k.encode('utf-8')) is not None:
                return ns
        return None

    static = json.load(open('/tmp/opencode/tr_keys.json'))
    allk = sorted(set(static['resolved']) | set(static['unresolved']))
    dyn = json.load(open('/tmp/opencode/dynamic_keys.json'))

    for label, keys in (('static tr()', allk),
                        ('dynamic', dyn['resolved']),
                        ('dynamic-unresolved', dyn['unresolved'])):
        c = collections.Counter()
        for k in keys:
            c[ns_of(k)] += 1
        print('%-20s' % label, dict(c))

    print()
    # Which namespaces have unresolved msgids AND are used at runtime?
    named = {}
    for ns in NS:
        p = '%s/translations/%s/messages.csv' % (ROOT, ns)
        rows = list(csv.DictReader(open(p, encoding='utf-8')))
        named[ns] = (len(rows), sum(1 for r in rows if r['msgid']))

    used_ns = collections.Counter()
    for k in allk + dyn['resolved']:
        used_ns[ns_of(k)] += 1

    print('%-15s %8s %8s %12s' % ('namespace', 'rows', 'msgid', 'used at rt'))
    for ns in NS:
        print('%-15s %8d %8d %12d'
              % (ns, named[ns][0], named[ns][1], used_ns.get(ns, 0)))


if __name__ == '__main__':
    main()
