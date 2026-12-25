#!/usr/bin/env python3
"""Final translation export for Kaetram v3.3.3 (client + patch).

For each translation namespace (achievements, crafting, descriptions,
housing_names, misc, npcs, quests, translations) produce:

  <ns>/messages.csv   bucket,hash,msgid,english,<19 locales>
  <ns>/<loc>.csv      english,<loc>

Rows are aligned across locales via the OptimizedTranslation bucket/key pair
(which is locale independent).  The msgid (the original CSV key column) is
recovered by hashing candidate key strings against the bucket table; rows
whose key could not be recovered keep an empty msgid and receive a stable
synthetic id in the fork-ready CSVs.

Additionally a patch overlay is produced by comparing the v3.3.3 and
patch-v3.3.3-1 resources for the `translations` namespace.
"""
import os, re, json, glob, csv, base64, sys
import ctypes

lib = ctypes.CDLL('/tmp/opencode/smaz.so')
lib.smaz_decompress.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_char_p, ctypes.c_int]
lib.smaz_decompress.restype = ctypes.c_int

TR_OUT = '/tmp/opencode/tr_out'
ROOT = '/home/diudiu/下载/kaetram源码'
OUT = os.path.join(ROOT, 'translations')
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
    lm = re.search(r'^locale = "([^"]*)"', text, re.M)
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
    return dict(locale=lm.group(1) if lm else '', ht=ht, buckets=buckets, strings=strings)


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


def entries(res):
    out = []
    for start, (func, elems) in sorted(res['buckets'].items()):
        for key, off, comp, uncomp in elems:
            out.append((start, key, value_of(res, off, comp, uncomp)))
    return out


def main():
    merged = json.load(open(MERGED, encoding='utf-8'))

    groups = {}
    for f in sorted(glob.glob(TR_OUT + '/*.res')):
        base = os.path.basename(f)[:-4]
        pref, rest = base.split('~~', 1)
        ns = re.sub(r'\.[a-z]{2}(-[A-Za-z]{2,4})?$', '', rest)
        r = load(f)
        loc = r['locale'] or rest.rsplit('.', 1)[-1]
        groups.setdefault(ns, {}).setdefault(pref, {})[loc] = r

    os.makedirs(OUT, exist_ok=True)
    summary = []
    for ns, per_pack in sorted(groups.items()):
        pack = 'v3' if 'v3' in per_pack else sorted(per_pack)[0]
        per_loc = per_pack[pack]
        locales = sorted(per_loc)
        base_loc = 'en' if 'en' in per_loc else locales[0]
        base_res = per_loc[base_loc]
        base = {(st, k): v for st, k, v in entries(base_res)}
        aligned = {loc: {(st, k): v for st, k, v in entries(per_loc[loc])} for loc in locales}
        msgids = merged.get(ns, {})

        outdir = os.path.join(OUT, ns)
        os.makedirs(outdir, exist_ok=True)
        rec = 0
        with open(os.path.join(outdir, 'messages.csv'), 'w', newline='', encoding='utf-8') as fp:
            w = csv.writer(fp)
            w.writerow(['bucket', 'hash', 'msgid', 'english'] + locales)
            for st, k in sorted(base):
                mid = msgids.get(f'{st}|{k}', '')
                if mid:
                    rec += 1
                row = [st, k, mid, base[(st, k)]]
                for loc in locales:
                    row.append(aligned[loc].get((st, k), ''))
                w.writerow(row)
        for loc in locales:
            with open(os.path.join(outdir, '%s.csv' % loc), 'w', newline='', encoding='utf-8') as fp:
                w = csv.writer(fp)
                w.writerow(['english', loc])
                for st, k in sorted(base):
                    v = aligned[loc].get((st, k))
                    if v is None:
                        continue
                    w.writerow([base[(st, k)], v])

        # fork-ready Godot CSV: key column + one column per locale
        with open(os.path.join(outdir, 'fork_ready.csv'), 'w', newline='', encoding='utf-8') as fp:
            w = csv.writer(fp)
            w.writerow(['keys'] + locales)
            for st, k in sorted(base):
                mid = msgids.get(f'{st}|{k}', '') or '%s_%d_%d' % (ns, st, k)
                row = [mid]
                for loc in locales:
                    row.append(aligned[loc].get((st, k), ''))
                w.writerow(row)

        summary.append((ns, len(base), rec, len(locales)))

        # patch overlay
        if len(per_pack) > 1:
            other = [p for p in per_pack if p != pack]
            for op in other:
                oloc = per_pack[op]
                nsdiff = os.path.join(OUT, '_patch_' + op)
                os.makedirs(nsdiff, exist_ok=True)
                for loc in sorted(oloc):
                    o = {(st, k): v for st, k, v in entries(oloc[loc])}
                    with open(os.path.join(nsdiff, '%s.%s.csv' % (ns, loc)), 'w',
                              newline='', encoding='utf-8') as fp:
                        w = csv.writer(fp)
                        w.writerow(['english', loc])
                        for st, k in sorted(o):
                            w.writerow([base.get((st, k), ''), o[(st, k)]])

    print('%-14s %6s %8s %6s' % ('namespace', 'rows', 'msgid', 'locales'))
    for ns, n, r, l in summary:
        print('%-14s %6d %8d %6d' % (ns, n, r, l))
    print('total rows', sum(s[1] for s in summary))


main()
