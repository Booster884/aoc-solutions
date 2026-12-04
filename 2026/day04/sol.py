from itertools import product

with open("input") as f:
    lines = [line.strip() for line in f.readlines()]

def valid_instr(barcode, instr):
    for i, b in enumerate(barcode):
        if b == '?':
            continue
        if b != instr[i % len(instr)]:
            return False
    return True

part1 = 0
for line in lines:
    for i in range(len(line)):
        n = i + 1
        instrs = product("roygbv", repeat=n)
        if any(valid_instr(line, instr) for instr in instrs):
            part1 += n
            break
print(part1)

line = "".join(lines)

for n in range(1, len(line) + 1):
    instr = ""
    for i in range(n):
        j = i
        seen = '?'
        valid = True
        while j < len(line):
            curr = line[j]
            if curr != '?':
                if seen == '?':
                    seen = curr
                elif curr != seen:
                    valid = False
                    break
            j += n
        if not valid:
            break
        else:
            instr += seen
    if len(instr) != n:
        continue
    else:
        assert valid_instr(line, instr)
        print(n)
        break
