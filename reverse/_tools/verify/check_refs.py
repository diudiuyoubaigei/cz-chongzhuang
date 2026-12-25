#!/usr/bin/env python3
"""Find dangling res:// references in the fork.

Every `res://...` string literal in the scripts and scenes must point at a
file that exists.  Missing ones are silent failures at runtime (Godot logs
"Cannot load texture" and renders nothing) or hard errors for scripts.

Also checks the reverse direction: resource files on disk that nothing
references (dead assets, informational only).
"""
import os
import re
import sys
import json
import collections

ROOT = sys.argv[1] if len(sys.argv) > 1 else '/home/diudiu/下载/kaetram源码/fork_base'

REF = re.compile(r'res://[A-Za-z0-9_./@\-%+]+')
SKIP_DIRS = {'.godot', '.import', 'addons', 'tests'}


def collect_files():
    out = []
    for dirpath, dirnames, filenames in os.walk(ROOT):
        dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS]
        for fn in filenames:
            if fn.endswith(('.gd', '.tscn', '.tres', '.godot', '.cfg')):
                out.append(os.path.join(dirpath, fn))
    return out


def main():
    files = collect_files()
    refs = collections.defaultdict(set)   # res path -> set of referencing files
    for p in files:
        try:
            t = open(p, encoding='utf-8', errors='replace').read()
        except Exception:
            continue
        for m in REF.finditer(t):
            r = m.group(0).rstrip('.')
            refs[r].add(os.path.relpath(p, ROOT))

    missing = []
    for r, srcs in sorted(refs.items()):
        target = os.path.join(ROOT, r[len('res://'):])
        if not os.path.exists(target):
            # Godot can resolve `res://x.png` to `res://x.png.import`
            base, _ = os.path.splitext(target)
            if not (os.path.exists(target + '.import') or
                    os.path.exists(base + '.import') or
                    os.path.exists(base + '.tscn') or
                    os.path.exists(base + '.tres')):
                missing.append((r, sorted(srcs)))

    print('files scanned          : %d' % len(files))
    print('distinct res:// refs   : %d' % len(refs))
    print('DANGLING references    : %d' % len(missing))
    print()
    for r, srcs in missing[:80]:
        print('  %-64s  <- %s' % (r[:64], srcs[0]))
    if len(missing) > 80:
        print('  ... and %d more' % (len(missing) - 80))

    json.dump([{'ref': r, 'sources': s} for r, s in missing],
              open('/tmp/opencode/dangling_refs.json', 'w'), ensure_ascii=False, indent=1)

    # dead assets: pngs nothing references
    pngs = []
    for dirpath, dirnames, filenames in os.walk(ROOT):
        dirnames[:] = [d for d in dirnames if d not in SKIP_DIRS]
        for fn in filenames:
            if fn.endswith('.png'):
                pngs.append(os.path.join(dirpath, fn))
    referenced = set()
    for r in refs:
        if r.endswith('.png'):
            referenced.add(os.path.join(ROOT, r[len('res://'):]))
    dead = [p for p in pngs if p not in referenced]
    print()
    print('png files on disk      : %d' % len(pngs))
    print('unreferenced by any ref: %d' % len(dead))


if __name__ == '__main__':
    main()
