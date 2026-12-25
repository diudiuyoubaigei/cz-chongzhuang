import gdb, re

gdb.execute("set pagination off")
gdb.execute("set confirm off")
gdb.execute("set disable-randomization on")
gdb.execute("starti")

out = gdb.execute("info proc mappings", to_string=True)
base = None
for line in out.splitlines():
    if "Kaetram.x86_64" in line:
        m = re.match(r"\s*(0x[0-9a-f]+)", line)
        if m:
            base = int(m.group(1), 16)
            break
print("BASE =", hex(base))

inf = gdb.selected_inferior()

def rd(addr, n):
    return bytes(inf.read_memory(addr, n))

gdb.execute("break *%d" % (base + 0xC96F85))
gdb.execute("continue")

frame = gdb.selected_frame()
rsp = int(frame.read_register("rsp"))
r14 = int(frame.read_register("r14"))
print("rsp=%#x r14(this)=%#x r12=%#x" % (rsp, r14, int(frame.read_register("r12"))))
print("variant key @rsp+0x10:", rd(rsp + 0x10, 24).hex(' '))
print("variant iv  @rsp+0x20:", rd(rsp + 0x20, 24).hex(' '))
keyptr = int.from_bytes(rd(rsp + 0x18, 8), "little")
ivptr = int.from_bytes(rd(rsp + 0x28, 8), "little")
print("keyptr=%#x ivptr=%#x" % (keyptr, ivptr))
print("KEY =", rd(keyptr, 32))
print("IV  =", rd(ivptr, 16))
print("--- object dump (this) ---")
for off in range(0, 0x180, 16):
    print("%#06x %s" % (off, rd(r14 + off, 16).hex(' ')))
print("--- search object for ascii key ---")
blob = rd(r14, 0x200)
k = b"uPOEUg0Y8pOtjXOFOpt8Wj0KH89izGKAP"
print("found at offset", blob.find(k))
gdb.execute("quit")
