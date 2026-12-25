#!/usr/bin/env python3
"""Rewrite `Str.d("<base64>")` calls in decompiled GDScript back to plaintext literals.

The obfuscation used by Kaetram v3.3.3 was reversed from the engine binary
(Kaetram.x86_64 @ 0x1943270, native `Str::d`).  See strdec.py for the algorithm.
"""
import os, re, sys, json

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from strdec import decrypt

LIT = re.compile(r'Str\.d\(\s*"([^"]*)"\s*\)')

ESC = {'\\': '\\\\', '"': '\\"', '\n': '\\n', '\r': '\\r', '\t': '\\t'}


def esc(s):
    return ''.join(ESC.get(c, c) for c in s)


def main(roots):
    cache = {}
    changed_files = 0
    changed_calls = 0
    for root in roots:
        for dp, dn, fn in os.walk(root):
            for f in fn:
                if not f.endswith('.gd'):
                    continue
                p = os.path.join(dp, f)
                raw = open(p, 'rb').read()
                try:
                    t = raw.decode('utf-8')
                except UnicodeDecodeError:
                    continue
                if 'Str.d(' not in t:
                    continue
                n = [0]

                def rep(m):
                    ct = m.group(1)
                    if ct not in cache:
                        cache[ct] = decrypt(ct)
                    n[0] += 1
                    return '"%s"' % esc(cache[ct])

                new = LIT.sub(rep, t)
                if new != t:
                    open(p, 'w', encoding='utf-8', newline='').write(new)
                    changed_files += 1
                    changed_calls += n[0]
    print('files changed: %d, calls rewritten: %d, unique ciphertexts: %d'
          % (changed_files, changed_calls, len(cache)))
    json.dump(cache, open(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                       'str_plain_all.json'), 'w'),
              ensure_ascii=False, indent=1)


if __name__ == '__main__':
    main(sys.argv[1:])
