#!/usr/bin/env python3
"""Third-pass msgid recovery using naming schemes discovered in the client.

Schemes (all confirmed by hash hits):
  name:piece.<key>            housing_names
  name:decoration.<key>       housing_names
  name:material.<key>         housing_names
  description:ability.<key>.name / .description / .rank_<n>
  description:item.<key>      descriptions
  <quest>:NAME|DESCRIPTION|... quests
"""
import os, re, json, glob, itertools, base64
import ctypes

lib = ctypes.CDLL('/tmp/opencode/smaz.so')
lib.smaz_decompress.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
lib.smaz_decompress.restype = ctypes.c_int

TR_OUT = '/tmp/opencode/tr_out'
DATA = '/home/diudiu/下载/kaetram源码/v3.3.3/data'
MERGED = '/tmp/opencode/msgid_merged.json'


def fnv(d, s):
    if d == 0:
        d = 0x1000193
    for b in s:
        d = ((d * 0x1000193) ^ b) & 0xFFFFFFFF
    return d


def parse_arr(text, name):
    m = re.search(r'^%s = PackedInt32Array\(([^)]*)\)$' % name, text, re.S | re.M)
    if not m:
        return []
    body = m.group(1).strip()
    return [int(x) for x in body.split(',')] if body else []


def parse_bytes(text, name):
    m = re.search(r'^%s = PackedByteArray\((.*?)\)$' % name, text, re.S | re.M)
    if not m:
        return b''
    return b''.join(base64.b64decode(x) for x in re.findall(r'"([A-Za-z0-9+/=]*)"', m.group(1)))


def load(path):
    text = open(path, 'r', errors='replace').read()
    ht = parse_arr(text, 'hash_table')
    bt = parse_arr(text, 'bucket_table')
    strings = parse_bytes(text, 'strings')
    buckets = {}
    i = 0
    while i < len(bt):
        start = i
        size = bt[i]
        func = bt[i + 1] & 0xFFFFFFFF
        i += 2
        elems = []
        for _ in range(size):
            elems.append((bt[i] & 0xFFFFFFFF, bt[i + 1] & 0xFFFFFFFF,
                          bt[i + 2] & 0xFFFFFFFF, bt[i + 3] & 0xFFFFFFFF))
            i += 4
        buckets[start] = (func, elems)
    return dict(ht=ht, buckets=buckets, strings=strings)


def value_of(res, off, comp, uncomp):
    raw = res['strings'][off:off + comp]
    if comp == uncomp:
        v = raw
    else:
        buf = ctypes.create_string_buffer(uncomp + 1)
        n = lib.smaz_decompress(raw, comp, buf, uncomp)
        if n < 0:
            return ''
        v = buf.raw[:n]
    return v.rstrip(b'\x00').decode('utf-8', 'replace')


def load_json(name):
    try:
        return json.load(open(os.path.join(DATA, name), encoding='utf-8', errors='replace'))
    except Exception:
        return {}


def dget(d, key):
    v = d.get(key)
    return v if isinstance(v, dict) else {}


def main():
    m = json.load(open(MERGED, encoding='utf-8'))

    # ---------------- candidate pools per namespace ----------------
    items = dget(load_json('items.json'), 'items') or load_json('items.json')
    pieces = dget(load_json('pieces.json'), 'pieces') or load_json('pieces.json')
    decorations = dget(load_json('decorations.json'), 'decorations') or load_json('decorations.json')
    abilities = load_json('abilities.json')
    if isinstance(abilities, dict) and 'abilities' in abilities:
        abilities = abilities['abilities']
    spells = load_json('spells.json')
    if isinstance(spells, dict) and 'spells' in spells:
        spells = spells['spells']
    mobs = dget(load_json('mobs.json'), 'mobs') or load_json('mobs.json')
    pets = dget(load_json('pets.json'), 'pets') or load_json('pets.json')
    ench = dget(load_json('enchantments.json'), 'enchantments') or load_json('enchantments.json')
    quests = dget(load_json('quests.json'), 'quests') or load_json('quests.json')
    npcs = dget(load_json('npcs.json'), 'npcs') or load_json('npcs.json')
    ach = dget(load_json('achievements.json'), 'achievements') or load_json('achievements.json')
    craft = dget(load_json('crafting.json'), 'crafting') or load_json('crafting.json')

    def keys_of(x):
        if isinstance(x, dict):
            # wrapper form: {"<section>": [ {...} ]}
            if len(x) == 1:
                only = next(iter(x.values()))
                if isinstance(only, list):
                    return [e.get('key') for e in only if isinstance(e, dict) and e.get('key')]
            return list(x.keys())
        if isinstance(x, list):
            return [e.get('key') for e in x if isinstance(e, dict) and e.get('key')]
        return []

    pools = {
        'descriptions': [],
        'housing_names': [],
        'translations': [],
        'misc': [],
        'quests': [],
        'achievements': [],
        'crafting': [],
        'npcs': [],
    }

    item_keys = keys_of(items)
    pools['descriptions'] += ['description:item.%s' % k for k in item_keys]
    pools['descriptions'] += ['name:item.%s' % k for k in item_keys]

    for k in keys_of(pieces):
        pools['housing_names'] += ['name:piece.%s' % k, 'description:piece.%s' % k]
    for k in keys_of(decorations):
        pools['housing_names'] += ['name:decoration.%s' % k, 'description:decoration.%s' % k]

    for a in abilities:
        if not isinstance(a, dict):
            continue
        k = a.get('key')
        if not k:
            continue
        for suf in ['.name', '.description'] + ['.rank_%d' % i for i in range(0, 8)]:
            pools['descriptions'].append('description:ability.%s%s' % (k, suf))
        pools['translations'].append('name:ability.%s' % k)
        pools['translations'].append('description:ability.%s' % k)

    for s in spells:
        if not isinstance(s, dict):
            continue
        k = s.get('key')
        if not k:
            continue
        pools['descriptions'] += ['description:spell.%s' % k, 'name:spell.%s' % k]
        for suf in ['.name', '.description']:
            pools['descriptions'].append('description:spell.%s%s' % (k, suf))

    for src, pref in ((mobs, 'mob'), (pets, 'pet'), (ench, 'enchantment')):
        for k in keys_of(src):
            pools['descriptions'] += ['description:%s.%s' % (pref, k), 'name:%s.%s' % (pref, k)]

    # ---------------- sweep ----------------
    total_new = 0
    for ns, cands in pools.items():
        p = TR_OUT + '/v3~~%s.en.res' % ns
        if not os.path.exists(p):
            continue
        res = load(p)
        S = len(res['ht'])

        def look(c):
            sb = c.encode('utf-8')
            pp = res['ht'][fnv(0, sb) % S]
            if pp == -1 or pp == 0xFFFFFFFF:
                return None
            b = res['buckets'].get(pp)
            if not b:
                return None
            want = fnv(b[0], sb)
            for k, _, _, _ in b[1]:
                if k == want:
                    return (pp, k)
            return None

        found = {}
        for c in dict.fromkeys(cands):
            h = look(c)
            if h:
                found[f'{h[0]}|{h[1]}'] = c
        new = {k: v for k, v in found.items() if k not in m[ns]}
        m[ns].update(new)
        total_new += len(new)
        print('%-14s %d total (+%d)' % (ns, len(m[ns]), len(new)), flush=True)

    json.dump(m, open(MERGED, 'w'), ensure_ascii=False)
    print('new', total_new)
    print({k: len(v) for k, v in m.items()})


main()
