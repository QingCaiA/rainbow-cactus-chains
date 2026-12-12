"""Small finite regression tests. No proof imports or external dependencies."""
from collections import Counter
from itertools import combinations, permutations, product
from math import comb, perm


def edges(*triangles):
    return sorted({tuple(sorted(e)) for tri in triangles for e in combinations(tri, 2)})


chain = edges((0, 1, 2), (2, 3, 4), (4, 5, 6))
assert len(chain) == 9
assert set(chain) == {(x, y) for x, y in combinations(range(7), 2)
                      if any(2 * i <= x < y <= 2 * i + 2 for i in range(3))}
print("Chain edges:", " ".join(f"{x}{y}" for x, y in chain))

# 1 means membership in the twin block. Check every possible pullback.
counts = Counter()
for part in product((0, 1), repeat=7):
    if not all(sum(part[i:i + 3]) == 1 for i in (0, 2, 4)):
        counts["triangle"] += 1
    elif any(not part[v] and sum(part[x] for x in range(7)
                                 if tuple(sorted((v, x))) in chain) > 1 for v in range(7)):
        counts["row"] += 1
    else:
        counts["survivor"] += 1
assert sum(counts.values()) == 128 and not counts["survivor"]
print("128 pullbacks:", dict(counts))

# An explicit separate example. Seven outside vertices, three twins.
# Six outside stars, seven individual packet colours, one inside colour,
# and a fifteenth label of quota zero.
def colour(i, j):
    a, b = sorted((i, j))
    assert 0 <= a < b < 10
    if b < 7:
        return a
    return 6 + a if a < 7 else 13


quota = [6, 5, 4, 3, 2, 1] + [3] * 8 + [0]
observed = Counter(colour(i, j) for i, j in combinations(range(10), 2))
assert sum(quota) == comb(10, 2) and [observed[i] for i in range(15)] == quota
assert all(len({colour(x, y) for y in (7, 8, 9)}) == 1 for x in range(7))
print("Exact histogram, including the zero:", quota)
tested = 0
for f in permutations(range(10), 7):
    tested += 1
    assert len({colour(f[u], f[v]) for u, v in chain}) < 9
assert tested == perm(10, 7)
print("No rainbow chain among", tested, "injections into this one host.")
print("PASS finite examples only")
