import gdb, re

gdb.execute("set pagination off")
gdb.execute("set confirm off")
gdb.execute("set disable-randomization on")
gdb.execute("set print elements 0")
gdb.execute("starti")

out = gdb.execute("info proc mappings", to_string=True)
base = None
for line in out.splitlines():
    if "Kaetram.x86_64" in line:
        m = re.match(r"\s*(0x[0-9a-f]+)", line)
        if m:
            base = int(m.group(1), 16)
            break
print("BASE =", hex(base) if base else None)
if base is None:
    print(out[:3000])
    gdb.execute("quit")

bp = base + 0xC96F85
gdb.execute("break *%d" % bp)
gdb.execute("continue")

inf = gdb.selected_inferior()
frame = gdb.selected_frame()
rsp = int(frame.read_register("rsp"))
r14 = int(frame.read_register("r14"))

def rd(addr, n):
    return bytes(inf.read_memory(addr, n))

def u32(a):
    return int.from_bytes(rd(a, 4), "little")

print("HIT pack() rsp=%#x this=%#x" % (rsp, r14))
print("this+0xf0 = %#x   this+0xf4 = %#d" % (u32(r14 + 0xf0), u32(r14 + 0xf4)))
keyptr = int.from_bytes(rd(rsp + 0x18, 8), "little")
ivptr = int.from_bytes(rd(rsp + 0x28, 8), "little")
key = rd(keyptr, 32)
iv = rd(ivptr, 16)
print("KEY =", key.hex())
print("IV  =", iv.hex())
with open("/tmp/opencode/atlas_key.txt", "w") as f:
    f.write("key=%s\niv=%s\n" % (key.hex(), iv.hex()))
gdb.execute("quit")
