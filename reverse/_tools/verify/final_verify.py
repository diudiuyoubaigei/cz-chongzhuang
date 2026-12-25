#!/usr/bin/env python3
"""Final parity verification: fork vs shipped client, for every msgid the
client can actually look up (static tr() keys + dynamically built ones).
"""
import sys, json

sys.path.insert(0, '/home/diudiu/下载/kaetram源码/_tools')
import decode_translations as dt

NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']
RES = {ns: dt.load('/tmp/opencode/tr_out/v3~~%s.en.res' % ns) for ns in NS}


def truth(k):
    for ns, r in RES.items():
        v = dt.lookup(r, k.encode('utf-8'))
        if v is not None:
            return v.rstrip(b'\x00').decode('utf-8', 'replace')
    return None


def load(p):
    d = {}
    for line in open(p, encoding='utf-8'):
        parts = line.rstrip('\n').split('\t')
        if len(parts) == 3:
            d[parts[1]] = parts[2]
    return d


def check(label, en_p, zh_p):
    en = load(en_p)
    zh = load(zh_p)
    ok = miss = unres = 0
    bad = []
    for k, fv in en.items():
        tv = truth(k)
        if tv is None:
            unres += 1
            continue
        if fv.replace('\\n', '\n') == tv:
            ok += 1
        else:
            bad.append((k, tv, fv))
            miss += 1
    zh_diff = sum(1 for k in en if zh.get(k) and zh[k] != en.get(k))
    print('%-14s keys=%5d  parity=%5d  regression=%3d  n/a=%3d  zh-translated=%5d'
          % (label, len(en), ok, miss, unres, zh_diff))
    for b in bad[:10]:
        print('    REGRESSION', b)
    return miss


def main():
    t = 0
    t += check('static tr()', '/tmp/opencode/fk3_en.txt', '/tmp/opencode/fk3_zh.txt')
    t += check('dynamic', '/tmp/opencode/dyn3_en.txt', '/tmp/opencode/dyn3_zh.txt')
    print()
    print('TOTAL REGRESSIONS: %d' % t)
    print('VERDICT: %s' % ('PASS - fork behaves identically to the shipped client'
                           if t == 0 else 'FAIL'))


if __name__ == '__main__':
    main()
