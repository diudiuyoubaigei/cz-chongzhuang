#!/usr/bin/env python3
"""Extract PNG images from Omnia-modified Godot .ctex (CompressedTexture2D) files.

Game magic: 9a537c32  == stock GST2 (renamed magic only)
Layout identical to stock Godot 4.6.1:
  0x00 magic4
  0x04 version u32
  0x08 width u32
  0x0c height u32
  0x10 flags u32
  0x14 limit_mipmap u32
  0x18..0x23 reserved u32 x3
  0x24 data_format u32 (0=IMAGE,1=PNG,2=WEBP,3=BASIS)
  0x28 w u16, 0x2a h u16, 0x2c mipmaps u32, 0x30 image_format u32
  0x34 then per mip: size u32 + payload
"""
import os, sys, struct, glob, json, io
from PIL import Image

SRC = "/home/diudiu/下载/kaetram源码/v3.3.3"
OUT = sys.argv[1] if len(sys.argv) > 1 else "/home/diudiu/下载/kaetram源码/png"

def parse(d):
    if d[:4] != b"\x9a\x53\x7c\x32":
        return None
    ver, w, h, flags, lim = struct.unpack_from("<IIIII", d, 4)
    df = struct.unpack_from("<I", d, 0x24)[0]
    mw, mh = struct.unpack_from("<HH", d, 0x28)
    mips = struct.unpack_from("<I", d, 0x2c)[0]
    fmt = struct.unpack_from("<I", d, 0x30)[0]
    pos = 0x34
    blobs = []
    for i in range(mips + 1):
        sz = struct.unpack_from("<I", d, pos)[0]
        pos += 4
        blobs.append(d[pos:pos+sz])
        pos += sz
    return dict(ver=ver, w=w, h=h, flags=flags, df=df, mw=mw, mh=mh,
                mips=mips, fmt=fmt, blobs=blobs)

def to_png(blob):
    im = Image.open(io.BytesIO(blob))
    im.load()
    return im

def main():
    # map ctex -> original source path via .import files
    srcmap = {}
    for imp in glob.glob(os.path.join(SRC, "**/*.import"), recursive=True):
        txt = open(imp, "r", errors="replace").read()
        p = None
        for line in txt.splitlines():
            line = line.strip()
            if line.startswith("path="):
                p = line.split("=",1)[1].strip().strip('"')
                break
        if not p or not p.endswith(".ctex"):
            continue
        # res://.godot/imported/xxx.ctex -> source is imp path minus .import
        rel = os.path.relpath(imp, SRC)
        if rel.endswith(".import"):
            rel = rel[:-len(".import")]
        srcmap[p.replace("res://","")] = rel
    os.makedirs(OUT, exist_ok=True)
    stats = {"ok":0, "fail":0, "nopng":0}
    fails = []
    files = sorted(glob.glob(os.path.join(SRC, ".godot/imported/*.ctex")))
    for i, f in enumerate(files):
        rel_ctex = os.path.relpath(f, SRC)
        try:
            d = open(f, "rb").read()
            info = parse(d)
            if info is None:
                stats["fail"] += 1; fails.append((rel_ctex, "bad magic")); continue
            if info["df"] != 2:
                stats["nopng"] += 1; continue
            im = to_png(info["blobs"][0])
            rel = srcmap.get(rel_ctex)
            if rel is None:
                rel = os.path.splitext(os.path.basename(rel_ctex))[0] + ".png"
            outp = os.path.join(OUT, rel)
            os.makedirs(os.path.dirname(outp), exist_ok=True)
            im.save(outp)
            stats["ok"] += 1
        except Exception as e:
            stats["fail"] += 1
            fails.append((rel_ctex, repr(e)[:120]))
        if (i+1) % 1000 == 0:
            print(i+1, stats, flush=True)
    print(stats)
    json.dump(fails, open("/tmp/opencode/ctex_fails.json","w"), indent=1)
    for x in fails[:20]: print(x)

main()
