#!/usr/bin/env python3
"""Full 汉化 readiness report for the fork.

Checks, for every translation namespace:
  * row count and locale coverage
  * how many rows have a real msgid (editable) vs a synthetic placeholder
  * whether the Chinese column is populated
and for the runtime behaviour:
  * static tr() keys resolve identically to the shipped client
  * dynamic msgids resolve identically to the shipped client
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


def load_dump(p):
    d = {}
    for line in open(p, encoding='utf-8'):
        parts = line.rstrip('\n').split('\t')
        if len(parts) == 3:
            d[parts[1]] = parts[2]
    return d


def main():
    print('=' * 78)
    print('TRANSLATION TABLE COVERAGE')
    print('=' * 78)
    print('%-15s %7s %9s %9s %8s' % ('namespace', 'rows', 'msgid', 'zh filled', 'zh empty'))
    tot = named = zhf = zhe = 0
    for ns in NS:
        rows = list(csv.DictReader(open(
            '%s/translations/%s/messages.csv' % (ROOT, ns), encoding='utf-8')))
        named_n = sum(1 for r in rows if r['msgid'])
        zh_ok = sum(1 for r in rows if r.get('zh', '').strip())
        zh_bad = len(rows) - zh_ok
        print('%-15s %7d %9d %9d %8d'
              % (ns, len(rows), named_n, zh_ok, zh_bad))
        tot += len(rows); named += named_n; zhf += zh_ok; zhe += zh_bad
    print('%-15s %7d %9d %9d %8d' % ('TOTAL', tot, named, zhf, zhe))
    print('msgid coverage: %d/%d = %.1f%%' % (named, tot, 100.0 * named / tot))

    print()
    print('=' * 78)
    print('RUNTIME PARITY vs SHIPPED CLIENT')
    print('=' * 78)
    res = {ns: dt.load('/tmp/opencode/tr_out/v3~~%s.en.res' % ns) for ns in NS}

    def truth(k):
        for ns, r in res.items():
            v = dt.lookup(r, k.encode('utf-8'))
            if v is not None:
                return v.rstrip(b'\x00').decode('utf-8', 'replace')
        return None

    for label, en_p, zh_p in (
            ('static tr() keys', '/tmp/opencode/fk2_en.txt', '/tmp/opencode/fk2_zh.txt'),
            ('dynamic msgids', '/tmp/opencode/dyn_fork_en.txt', '/tmp/opencode/dyn_fork_zh.txt')):
        en = load_dump(en_p)
        zh = load_dump(zh_p)
        ok = miss = unresolved = 0
        bad = []
        for k, fv in en.items():
            tv = truth(k)
            if tv is None:
                unresolved += 1
                continue
            if fv.replace('\\n', '\n') == tv:
                ok += 1
            else:
                bad.append(k)
                miss += 1
        tr_n = sum(1 for k in en if zh.get(k) and zh[k] != en.get(k))
        print('%-18s keys=%5d  parity=%5d  regressions=%3d  unresolvable=%3d  zh-translated=%5d'
              % (label, len(en), ok, miss, unresolved, tr_n))
        for k in bad[:10]:
            print('     REGRESSION', k)

    print()
    print('=' * 78)
    print('HARDCODED STRINGS (recovered from the engine cipher)')
    print('=' * 78)
    plain = json.load(open('/tmp/opencode/str_plain_all.json'))
    print('unique ciphertexts decoded : %d' % len(plain))
    corpus = json.load(open('/tmp/opencode/str_corpus.json'))
    nfiles = len(set(f for fs in corpus['locs'].values() for f in fs))
    print('files containing them       : %d' % nfiles)
    n_script = 0
    for c, fs in corpus['locs'].items():
        if any(f.startswith('scripts/') for f in fs):
            n_script += 1
    print('in-game (scripts/) strings  : %d' % n_script)


if __name__ == '__main__':
    main()
