#!/usr/bin/env python3
"""Ground-truth check for dynamically built msgids.

Generates every description:/name: msgid the client can build at runtime and
asks the shipped resources whether they resolve.  Whatever the shipped
client resolves, our fork must resolve identically.
"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from paths import KAETRAM
import sys, os, json, glob

sys.path.insert(0, '/home/diudiu/下载/kaetram源码/_tools')
import decode_translations as dt

ROOT = KAETRAM
NS = ['achievements', 'crafting', 'descriptions', 'housing_names', 'misc',
      'npcs', 'quests', 'translations']


def build_candidates():
    cands = []
    data = ROOT + '/v3.3.3/data'
    def keys(fn):
        p = os.path.join(data, fn)
        if not os.path.exists(p):
            return []
        try:
            d = json.load(open(p, encoding='utf-8'))
        except Exception:
            return []
        return list(d.keys()) if isinstance(d, dict) else []

    for k in keys('items.json'):
        cands.append('description:item.%s' % k)
    for k in keys('pieces.json'):
        cands.append('name:piece.%s' % k)
    for k in keys('decorations.json'):
        cands.append('name:decoration.%s' % k)
    for k in keys('mobs.json'):
        cands.append('description:mob.%s' % k)
    for k in keys('resources.json'):
        cands.append('description:resource.%s' % k)
    for k in keys('abilities.json'):
        cands.append('description:ability.%s.name' % k)
        cands.append('description:ability.%s.description' % k)
    for k in keys('enchantments.json'):
        cands.append('description:enchantment.%s' % k)
    return cands


def main():
    res = {ns: dt.load('/tmp/opencode/tr_out/v3~~%s.en.res' % ns) for ns in NS}
    cands = build_candidates()
    resolved, unresolved = [], []
    for c in cands:
        hit = False
        for ns, r in res.items():
            if dt.lookup(r, c.encode('utf-8')) is not None:
                hit = True
                break
        (resolved if hit else unresolved).append(c)
    print('dynamic candidates   : %d' % len(cands))
    print('resolve in shipped   : %d' % len(resolved))
    print('do not resolve       : %d' % len(unresolved))
    json.dump({'resolved': resolved, 'unresolved': unresolved},
              open('/tmp/opencode/dynamic_keys.json', 'w'), ensure_ascii=False)
    # sample of resolved ones, to feed the fork comparison
    with open('/tmp/opencode/dyn_resolved.txt', 'w', encoding='utf-8') as fp:
        fp.write('\n'.join(resolved))


if __name__ == '__main__':
    main()
