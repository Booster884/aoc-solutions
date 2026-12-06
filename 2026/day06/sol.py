from collections import defaultdict
from functools import reduce

testing = False
if testing:
    with open("test") as f:
        lines = f.readlines()
    coords = {
        "1": (11, 20),
        "2": (10, 22),
        "3": (12, 20),
    }
else:
    with open("input") as f:
        lines = f.readlines()
    coords = {
        "1": (47, 30),
        "2": (29, 59),
        "3": (56, 35),
    }

neighbors = defaultdict(set)

for line in lines:
    line = line.strip()
    fro, tos = line.split("-")
    for to in tos.split(","):
        neighbors[fro].add(to)
        neighbors[to].add(fro)

def flood_from(start):
    dists = {start: 0}
    frontier = [start]
    seen = set(frontier)
    dist = 1
    while len(seen) < len(neighbors):
        todo = reduce(lambda a, b: a.union(b), (neighbors[x] for x in frontier))
        todo -= seen
        for x in todo:
            dists[x] = dist
        seen = seen.union(todo)
        frontier = todo
        dist += 1
    return dists

corners = [k for k, v in neighbors.items() if len(v) == 2]

dist_map = defaultdict(list)

for corner in corners:
    for item, dist in flood_from(corner).items():
        dist_map[item].append(dist)

print(next(p for p, b in dist_map.items() if len(set(b)) == 1))

aA = [x - y for x, y in zip(dist_map["2"], dist_map["1"])]
aB = [x - y for x, y in zip(coords["2"], coords["1"])]
tgt = "7" if testing else "2026"

pp = aA.index(aB[0] + aB[1])
np = aA.index(-aB[0] + aB[1])
pn = aA.index(aB[0] - aB[1])

tA = [x - y for x, y in zip(dist_map[tgt], dist_map["1"])]

x = coords["1"][0] + (tA[pp] + tA[pn]) // 2
y = coords["1"][1] + (tA[pp] + tA[np]) // 2
print((x, y))
