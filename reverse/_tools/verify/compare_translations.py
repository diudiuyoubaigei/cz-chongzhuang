#!/usr/bin/env python3
"""Compare lookup behaviour: shipped .translation vs fork_base .translation.

The fork's .translation files were regenerated from our CSVs, which used
placeholder keys for rows whose msgid we could not recover.  This script
measures how many runtime tr() keys still resolve in each set.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import KAETRAM
import sys, os, re, glob, json

sys.path.insert(0, '/home/diudiu/下载/kaetram源码/_tools')
import decode_translations as dt

ROOT = KAETRAM
NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']


def load_res(path):
    return dt.load(path)


def main():
    keys = json.load(open('/tmp/opencode/tr_keys.json'))
    allk = set(keys['resolved']) | set(keys['unresolved'])

    for label, base in (('shipped', ROOT + '/v3.3.3/translations'),
                        ('fork', ROOT + '/fork_base/translations')):
        res = {}
        for ns in NS:
            p = os.path.join(base, '%s.en.translation' % ns)
            if os.path.exists(p):
                res[ns] = load_res(p)
        ok = miss = 0
        missing = []
        for k in sorted(allk):
            hit = False
            for ns, r in res.items():
                if dt.lookup(r, k.encode('utf-8')) is not None:
                    hit = True
                    break
            if hit:
                ok += 1
            else:
                miss += 1
                missing.append(k)
        print('%-8s resources=%d  resolves %5d / %5d   missing=%5d'
              % (label, len(res), ok, len(allk), miss))
        json.dump(missing, open('/tmp/opencode/missing_%s.json' % label, 'w'),
                  ensure_ascii=False)

    a = set(json.load(open('/tmp/opencode/missing_shipped.json')))
    b = set(json.load(open('/tmp/opencode/missing_fork.json')))
    print('\nregressed (shipped OK -> fork missing): %d' % len(b - a))
    for k in sorted(b - a)[:15]:
        print('   ', repr(k))
    print('newly found (shipped missing -> fork OK): %d' % len(a - b))


if __name__ == '__main__':
    main()
