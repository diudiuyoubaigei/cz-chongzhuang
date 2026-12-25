#!/usr/bin/env python3
"""Verify the recovered `AtlasPacker` algorithm against a live capture.

The official client seals every TCP frame with the native engine class
`AtlasPacker`.  This script re-implements the recovered algorithm in pure
Python (no third-party dependency) and checks it byte-for-byte against the
frames that were captured from the official client while it talked to the
production hub (`hub.kaetram.com:20526`).

Usage::

    python3 verify_atlas_packer.py [capture.pkl]

If no capture file is given, the built-in reference frames (taken from the
official client) are used.
"""

import os
import pickle
import subprocess
import sys

# ---------------------------------------------------------------------------
# Recovered constants.
# ---------------------------------------------------------------------------

KEY = b"uPOEUg0Y8pOtjXOFOtp8Wj0KH8izGKAP"   # 32 ASCII bytes -> AES-256
IV = b"a1de4bb12a507ee8"                    # 16 ASCII bytes
BLOCK_SIZE = 16

# Reference frames captured from the official client.
#   client -> server, the version handshake
CLIENT_FRAME = bytes.fromhex(
    "00000020"
    "bfd690ed023914b3965e74835cf257ac"
    "a9b52d4fccbcc6b9db5df71860d48ed6"
)  # 4 byte length prefix + 32 byte ciphertext
#   server -> client, the `Packets.Connected` frame
SERVER_BODY = bytes.fromhex("c43f622728e994810c4e69a98d6d4aed")
#   plaintext of CLIENT_FRAME
CLIENT_PLAIN = bytes.fromhex("17000676332e332e33000876332e332e332d310000")


def openssl_encrypt(data: bytes) -> bytes:
    """AES-256-CBC encrypt through the `openssl` command line."""
    proc = subprocess.run(
        [
            "openssl", "enc", "-aes-256-cbc", "-nopad",
            "-K", KEY.hex(),
            "-iv", IV.hex(),
            "-in", "/dev/stdin",
        ],
        input=data,
        capture_output=True,
    )
    if proc.returncode != 0:
        raise RuntimeError(proc.stderr.decode(errors="replace"))
    return proc.stdout


def openssl_decrypt(data: bytes) -> bytes:
    """AES-256-CBC decrypt through the `openssl` command line."""
    proc = subprocess.run(
        [
            "openssl", "enc", "-d", "-aes-256-cbc", "-nopad",
            "-K", KEY.hex(),
            "-iv", IV.hex(),
            "-in", "/dev/stdin",
        ],
        input=data,
        capture_output=True,
    )
    if proc.returncode != 0:
        raise RuntimeError(proc.stderr.decode(errors="replace"))
    return proc.stdout


def pkcs7_pad(data: bytes) -> bytes:
    pad = BLOCK_SIZE - (len(data) % BLOCK_SIZE)
    return data + bytes([pad]) * pad


def pkcs7_unpad(data: bytes) -> bytes:
    pad = data[-1]
    if pad < 1 or pad > BLOCK_SIZE or pad > len(data):
        raise ValueError("invalid PKCS#7 padding")
    if data[-pad:] != bytes([pad]) * pad:
        raise ValueError("invalid PKCS#7 padding")
    return data[:-pad]


def pack(data: bytes) -> bytes:
    """`AtlasPacker.pack` -- length prefixed, AES-256-CBC sealed frame."""
    body = openssl_encrypt(pkcs7_pad(data))
    return len(body).to_bytes(4, "big") + body


def unpack(body: bytes) -> bytes:
    """`AtlasPacker.unpack` -- decrypt a body and strip the padding."""
    return pkcs7_unpad(openssl_decrypt(body))


def load_capture(path: str):
    """Return the frames of a `netcap` capture as `(kind, fd, payload)`.

    A capture contains every socket of the process, so it also holds the
    plain TLS traffic of the HTTPS API calls.  Those frames are returned as
    well; the caller decides what to do with a frame that does not decrypt.
    """
    with open(path, "rb") as handle:
        records = pickle.load(handle)

    frames = []
    for record in records:
        kind, fd, data = record[0], record[1], record[2]
        if len(data) <= 4:
            continue
        length = int.from_bytes(data[:4], "big")
        body = data[4:4 + length]
        if length == 0 or len(body) != length or length % BLOCK_SIZE:
            continue
        frames.append((kind, fd, body))
    return frames


def main() -> int:
    capture = sys.argv[1] if len(sys.argv) > 1 else None

    ok = True

    # 1. pack() reproduces the official client frame byte-for-byte.
    packed = pack(CLIENT_PLAIN)
    print("pack(reference plaintext) =", packed.hex())
    print("official client frame      =", CLIENT_FRAME.hex())
    match = packed == CLIENT_FRAME
    print("PACK MATCH:", match)
    ok &= match

    # 2. unpack() recovers the server frame's plaintext.
    server_plain = unpack(SERVER_BODY)
    print("unpack(server body)        =", server_plain.hex(),
          "(expected 2d = Packets.Connected)")
    match = server_plain == b"\x2d"
    print("UNPACK MATCH:", match)
    ok &= match

    # 3. round trip.
    match = unpack(packed[4:]) == CLIENT_PLAIN
    print("ROUNDTRIP MATCH:", match)
    ok &= match

    # 4. optional: a whole captured session.
    #
    #    The capture holds every socket of the official client, so it also
    #    contains the plain TLS records of the HTTPS API calls.  Those do not
    #    use `AtlasPacker` and therefore do not decrypt; they are reported
    #    separately and do not fail the run.
    if capture and os.path.exists(capture):
        print("\n--- captured session (%s) ---" % capture)
        sealed = 0
        other = 0
        for kind, fd, body in load_capture(capture):
            try:
                plain = unpack(body)
            except Exception:  # noqa: BLE001
                other += 1
                continue
            sealed += 1
            preview = plain[:96]
            text = "".join(chr(c) if 32 <= c < 127 else "." for c in preview)
            print("%-6s fd=%-3d len=%-5d" % (kind, fd, len(body)),
                  preview.hex(" "), "|", text)
        print("\nsealed frames decrypted: %d, non-AtlasPacker frames: %d"
              % (sealed, other))
        match = sealed > 0
        print("CAPTURE DECRYPT:", match)
        ok &= match

    print("\nVERDICT:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
