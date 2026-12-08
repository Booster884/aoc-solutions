import math

with open("input") as f:
    seed, start, length = [line.strip().split()[-1] for line in f.readlines()]
    start, length = int(start), int(length)

def step_of(l, s):
    return math.ceil((math.sqrt((l - s)*8+1) - 1)/2)

def step_start_idx(n, s):
    n -= 1
    return n*(n+1) // 2 + s

def password(seed, start, length):
    res = ""
    s = len(seed)
    for init_i in range(start, start + length):
        i = init_i
        while i > s:
            n = step_of(i, s)
            n_i = i - step_start_idx(n, s)
            i = n + (n - n_i)
        res += seed[i-1]
    return res

print(password(seed, start, length))
print(password(seed, start+ 100000000000000, length))
