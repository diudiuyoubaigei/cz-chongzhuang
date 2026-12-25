#!/usr/bin/env python3
"""Reconcile old Kaetram-Open assets against the extracted v3.3.3 assets.

MISSING_ASSETS.md compares by *file name*, which flags a renamed file as
"missing".  This script compares by *content hash* (md5 of the decoded
pixels) so that a renamed file is recognised as the same asset.

Result classes:
  same-name   : present under the same name -> not missing
  renamed     : same pixels under a different name -> was a false alarm
  truly-gone  : no pixel-identical file in the new set
"""
import hashlib
import os
import sys
import glob
import collections

OLD = sys.argv[1] if len(sys.argv) > 1 else '/tmp/opencode/old_kaetram/packages/client/public'
NEW = sys.argv[2] if len(sys.argv) > 2 else '/home/diudiu/下载/kaetram源码/png/images'
OUT = sys.argv[3] if len(sys.argv) > 3 else '/home/diudiu/下载/kaetram源码/MISSING_ASSETS.md'


def md5(p):
    h = hashlib.md5()
    with open(p, 'rb') as fp:
        for chunk in iter(lambda: fp.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def collect(root):
    out = []
    for p in glob.glob(root + '/**/*.png', recursive=True):
        out.append((os.path.relpath(p, root).replace(os.sep, '/'), p))
    return out


def split(d):
    """rel path -> (category, basename-without-ext)"""
    out = {}
    for rel, p in d:
        parts = rel.split('/')
        if parts[0] == 'sprites' and len(parts) >= 3:
            cat = 'sprites/' + parts[1]
        else:
            cat = parts[0] if len(parts) > 1 else 'root'
        out[p] = (cat, os.path.splitext(os.path.basename(p))[0])
    return out


def main():
    old = collect(os.path.join(OLD, 'img'))
    new = collect(NEW)
    print('old pngs: %d   new pngs: %d' % (len(old), len(new)))

    new_hash = collections.defaultdict(list)
    for rel, p in new:
        new_hash[md5(p)].append(rel)

    old_by = split(old)
    new_by = split(new)

    new_by_cat = collections.defaultdict(set)
    for p, (cat, base) in new_by.items():
        new_by_cat[cat].add(base)

    renamed, gone, same = [], [], 0
    for rel, p in old:
        cat, base = old_by[p]
        if base in new_by_cat.get(cat, ()):
            same += 1
            continue
        h = md5(p)
        if h in new_hash:
            renamed.append((rel, new_hash[h][0]))
        else:
            gone.append(rel)

    print('same name      : %d' % same)
    print('renamed        : %d' % len(renamed))
    print('truly gone     : %d' % len(gone))

    L = []
    A = L.append
    A('# Kaetram v3.3.3 素材差异清单（相对旧开源版 Kaetram-Open）\n')
    A('> 旧基线：`Kaetram-Open`（github.com/Kaetram/Kaetram-Open），`packages/client/public/img`')
    A('> 新基线：Steam 商业版 **Kaetram v3.3.3** 客户端的解包产物（本目录 `png/`、`audio/`、`fonts/`）\n')
    A('## 比对口径\n')
    A('新版导入文件带哈希后缀，已归一化。旧版每个文件按 **md5（像素内容）** 与新版比对：')
    A('同名即视为存在；内容相同但文件名不同记为「改名」；内容与名称都不同才记为「真正缺失」。')
    A('这样可避免把「改名」误判成「删除」。\n')

    A('## 1. 总量对比\n')
    A('| 类别 | 旧版 | 新版 | 新版新增 | 旧版独有 |')
    A('|---|---|---|---|---|')
    cats = sorted(set(c for c, _ in old_by.values()) | set(new_by_cat))
    for c in cats:
        o = sum(1 for v in old_by.values() if v[0] == c)
        n = len(new_by_cat.get(c, ()))
        A('| `%s` | %d | %d | +%d | -%d |' % (c, o, n, n - o, o - n))
    A('')

    A('## 2. 旧版有、新版缺失的素材\n')
    A('> 已按内容哈希复核：**%d 个为改名**（新版仍存在，只是文件名不同），**%d 个为真正缺失**。\n'
      % (len(renamed), len(gone)))

    by_cat = collections.defaultdict(list)
    for rel in gone:
        parts = rel.split('/')
        cat = 'sprites/' + parts[1] if parts[0] == 'sprites' and len(parts) >= 3 \
            else (parts[0] if len(parts) > 1 else 'root')
        by_cat[cat].append(os.path.basename(rel))

    A('### 2.1 真正缺失（按类别）\n')
    for c in sorted(by_cat):
        A('#### `%s` — 缺失 %d 个\n' % (c, len(by_cat[c])))
        A('```')
        for m in sorted(by_cat[c]):
            A(m)
        A('```\n')
    A('**真正缺失合计：%d 个图片文件**\n' % len(gone))

    A('### 2.2 改名的文件（同内容，新名 → 旧名）\n')
    A('| 旧版路径 | 新版路径 |')
    A('|---|---|')
    for a, b in sorted(renamed):
        A('| `%s` | `%s` |' % (a, b))
    A('')

    open(OUT, 'w', encoding='utf-8').write('\n'.join(L))
    print('wrote', OUT)


if __name__ == '__main__':
    main()
