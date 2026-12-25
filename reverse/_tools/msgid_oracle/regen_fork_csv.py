#!/usr/bin/env python3
"""Regenerate the Godot-importable translation CSVs.

Source of truth: translations/<ns>/messages.csv
    bucket,hash,msgid,english,<19 locales>

Output:
    translations/<ns>/fork_ready.csv   key column = msgid (placeholder when
                                       the msgid could not be recovered)
    fork_base/translations/<ns>.csv     same content, ready for Godot's
                                       csv_translation importer

The key column MUST be the msgid, because that is what Godot hashes when it
builds the OptimizedTranslation; using a placeholder there would silently
break every tr() lookup for that row.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import FORK, KAETRAM
import os, csv, sys, collections

ROOT = KAETRAM
NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']
FORK = os.path.join(ROOT, 'fork_base', 'translations')


def main():
    total = 0
    no_msgid = 0
    for ns in NS:
        src = os.path.join(ROOT, 'translations', ns, 'messages.csv')
        if not os.path.exists(src):
            print('skip', ns)
            continue
        rows = list(csv.DictReader(open(src, encoding='utf-8')))
        if not rows:
            continue
        locales = [c for c in rows[0].keys() if c not in ('bucket', 'hash', 'msgid', 'english')]

        out_rows = []
        for r in rows:
            key = r['msgid'] or '%s_%s_%s' % (ns, r['bucket'], r['hash'])
            if not r['msgid']:
                no_msgid += 1
            out_rows.append([key] + [r[loc] for loc in locales])

        # fork_ready.csv (reference copy)
        fr = os.path.join(ROOT, 'translations', ns, 'fork_ready.csv')
        with open(fr, 'w', newline='', encoding='utf-8') as fp:
            w = csv.writer(fp)
            w.writerow(['keys'] + locales)
            w.writerows(out_rows)

        # the file Godot actually imports
        dst = os.path.join(FORK, '%s.csv' % ns)
        with open(dst, 'w', newline='', encoding='utf-8') as fp:
            w = csv.writer(fp)
            w.writerow(['keys'] + locales)
            w.writerows(out_rows)

        total += len(out_rows)
        print('%-14s rows=%5d locales=%2d' % (ns, len(out_rows), len(locales)))
    print('total rows: %d   placeholder keys: %d' % (total, no_msgid))


if __name__ == '__main__':
    main()
