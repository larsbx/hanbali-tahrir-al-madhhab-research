"""Independent descriptive-attribution oracle; not a proof-based tarjih."""
from itertools import permutations, product

# rows: position, holder, IDA annotation rank, status, source shape
def favourite(certified, rows):
    if not certified or any(r[3:] != ("attested", True) for r in rows):
        return None
    keys = {(r[0], r[1]) for r in rows}
    if len(keys) != len(rows):
        return None
    ranks = {}
    for p in {r[0] for r in rows}:
        g = [r[2] for r in rows if r[0] == p]
        ranks[p] = sorted([v for v in g if v >= 3] + list({v for v in g if v < 3}), reverse=True)
    maximal = [p for p, score in ranks.items()
               if all(p == q or score > rival for q, rival in ranks.items())]
    return maximal[0] if len(maximal) == 1 else None

def main():
    checked = 0
    for a, b in product(range(8), repeat=2):
        rows = [(1, 101, a, "attested", True), (2, 102, b, "attested", True)]
        expected = 1 if a > b else 2 if b > a else None
        for perm in permutations(rows):
            assert favourite(True, perm) == expected
            assert favourite(False, perm) is None
            assert favourite(True, perm + (perm[0],)) is None
            checked += 3
    a = (1, 101, 6, "attested", True)
    b = (2, 102, 7, "attested", True)
    assert favourite(True, [a, b]) == 2
    assert favourite(True, [a, (*b[:3], "contested", True)]) is None
    assert favourite(True, [a, (*b[:3], "attested", False)]) is None
    assert favourite(True, []) is None
    # Multiple distinct holders at an unmarked grade do not count as votes.
    assert favourite(True, [(1, 1, 2, "attested", True),
                            (1, 2, 2, "attested", True),
                            (2, 3, 2, "attested", True)]) is None
    print(f"{checked + 5} attribution controls")

if __name__ == "__main__":
    main()
