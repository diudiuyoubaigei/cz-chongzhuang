#!/usr/bin/env python3
"""Correct msgid oracle for OptimizedTranslation resources.

messages.csv records, per row:
    bucket = the bucket's start index inside `bucket_table`
    hash   = the element key = fnv1a(msgid, seed=func) for that bucket's func
    msgid  = the recovered CSV key column

So a candidate msgid is proven correct iff there exists a bucket whose start
index equals `bucket` and for which fnv1a(candidate, func) == `hash`.

Usage:
    python3 verify_msgid_oracle.py            # verify every namespace
    python3 verify_msgid_oracle.py translations
"""
import csv
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import NS, TRANSLATIONS, TR_OUT

import decode_translations as dt


def verify(res, msgid, bucket, h):
    ent = res['buckets'].get(bucket)
    if not ent:
        return False
    func, elems = ent
    want = dt.fnv(func, msgid.encode('utf-8'))
    if want != h:
        return False
    return any(k == want for k, _, _, _ in elems)


def check_ns(ns):
    res = dt.load(os.path.join(TR_OUT, 'v3~~%s.en.res' % ns))
    rows = list(csv.DictReader(open(
        os.path.join(TRANSLATIONS, ns, 'messages.csv'), encoding='utf-8')))
    ok = bad = unknown = 0
    for r in rows:
        mid = r['msgid']
        if not mid:
            unknown += 1
            continue
        if verify(res, mid, int(r['bucket']), int(r['hash'])):
            ok += 1
        else:
            bad += 1
    print('%-14s rows=%5d  msgid VERIFIED=%5d  MISMATCH=%5d  no-msgid=%5d'
          % (ns, len(rows), ok, bad, unknown))
    return bad


def main():
    targets = sys.argv[1:] or NS
    bad_total = 0
    for ns in targets:
        bad_total += check_ns(ns)
    print()
    print('MISMATCH TOTAL: %d' % bad_total)
    print('VERDICT: %s' % ('PASS - every known msgid is proven correct'
                           if bad_total == 0 else 'FAIL'))


if __name__ == '__main__':
    main()
