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
r15 = int(frame.read_register("r15"))
keyptr = int.from_bytes(rd(rsp + 0x18, 8), "little")
ivptr = int.from_bytes(rd(rsp + 0x28, 8), "little")
print("KEY =", rd(keyptr, 32))
print("IV  =", rd(ivptr, 16))
# input argument Variant at r15 : type at +0, data ptr at +8
argptr = int.from_bytes(rd(r15 + 8, 8), "little")
argsz = int.from_bytes(rd(argptr - 0x10, 8), "little")
print("ARGSZ =", argsz)
plain = rd(argptr, argsz)
print("PLAIN =", plain.hex(' '))
print("PLAIN ascii =", ''.join(chr(c) if 32 <= c < 127 else '.' for c in plain))
gdb.execute("quit")
