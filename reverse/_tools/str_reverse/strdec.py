"""Recover plaintext for Kaetram v3.3.3 `Str.d("...")` obfuscated strings.

Algorithm (reversed from Kaetram.x86_64 @ 0x1943270, `Str::d`):
  data = base64_decode(input)
  seed = u32le(data[0:4]);  ct = data[4:]
  key = 24-byte static constant @ 0x509dd40
  for i in range(len(ct)):
      s = (seed + i*0x9e3779b1) & 0xffffffff
      x = (key[i % 24] * 0x85ebca6b + s) & 0xffffffff
      x ^= x >> 16; x = (x * 0x7feb352d) & 0xffffffff
      x ^= x >> 15; x = (x * 0x846ca68b) & 0xffffffff
      x ^= x >> 16
      ct[i] ^= x & 0xff
  plaintext = ct.decode('utf-8')
"""
import base64

KEY = bytes.fromhex('5b9e2ca714f368d13a8c51be279a4de6710fc3825eab36d9')
M = 0xffffffff


def _mix(x):
    x &= M
    x ^= x >> 16
    x = (x * 0x7feb352d) & M
    x ^= x >> 15
    x = (x * 0x846ca68b) & M
    x ^= x >> 16
    return x


def decrypt(s):
    data = base64.b64decode(s)
    if len(data) <= 3:
        return ''
    seed = int.from_bytes(data[:4], 'little')
    ct = bytearray(data[4:])
    for i in range(len(ct)):
        s_i = (seed + i * 0x9e3779b1) & M
        x = (KEY[i % 24] * 0x85ebca6b + s_i) & M
        ct[i] ^= _mix(x) & 0xff
    return ct.decode('utf-8', errors='replace')


if __name__ == '__main__':
    known = [
        ("NiGDYjIb", "0s"),
        ("QRiBencd", "3s"),
        ("No2EWfZb7+jc", "5m 3s"),
        ("vaZC9UbpUQRFaD2uTrY=", "10h 30m 0s"),
        ("eZlgKRw5+y4ehQ==", "20m 0s"),
        ("jDL/tgKI/eKpbOnvcQ==", "5h 20m 3s"),
        ("GaEefjcOtJwy", "1d 5s"),
        ("8lJY8Vjg8YDsqNugzd25FL/iqA==", "10d 10h 10m 10s"),
    ]
    ok = 0
    for ct, exp in known:
        got = decrypt(ct)
        good = got == exp
        ok += good
        print('%-38s -> %-18r expect %-18r %s' % (ct, got, exp, 'OK' if good else 'MISMATCH'))
    print('%d/%d' % (ok, len(known)))
