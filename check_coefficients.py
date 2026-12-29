"""Cross-check PARI ellan against the recurrence in TwoScales.lean.

Input: output of higher.gp. No PARI calls or rank inputs in this checker.
For odd primes complete the square in y and count roots by a histogram.
At 2 count directly, since multiplying the equation by four loses information.
"""
import json
from math import isqrt
import sys

MODELS = [
    (5077, -1, 1300, (0, 0, 1, -7, 6)),
    (234446, 1, 9000, (1, -1, 0, -79, 289)),
]


def trace(p, model):
    a1, a2, a3, a4, a6 = model
    if p == 2:
        return p - sum((y*y+(a1*x+a3)*y-x**3-a2*x*x-a4*x-a6) % p == 0
                       for x in range(p) for y in range(p))
    roots = [0]*p
    for y in range(p):
        roots[y*y % p] += 1
    return p - sum(roots[((a1*x+a3)**2 + 4*(x**3+a2*x*x+a4*x+a6)) % p]
                   for x in range(p))


def coefficients(level, model, limit):
    least = list(range(limit+1))
    for p in range(2, isqrt(limit)+1):
        if least[p] == p:
            for n in range(p*p, limit+1, p):
                if least[n] == n:
                    least[n] = p
    b = [0, 1] + [0]*(limit-1)
    for n in range(2, limit+1):
        p = least[n]
        if p == n:
            b[n] = trace(p, model)
        else:
            m = n//p
            k = m//p if m % p == 0 and level % p else 0
            b[n] = b[p]*b[m] - p*b[k]
    return b[1:]


def check(rows):
    if len(rows) != len(MODELS):
        raise ValueError("Expected exactly two rows")
    for row, (level, sign, limit, model) in zip(rows, MODELS):
        n, w, data = row.split(' ', 2)
        actual = json.loads(data)
        if (int(n), int(w), len(actual)) != (level, sign, limit):
            raise ValueError("Unexpected metadata or coefficient count")
        for j, (x, y) in enumerate(zip(actual, coefficients(level, model, limit)), 1):
            if type(x) is not int or x != y:
                raise ValueError(f"N={level} index {j}: PARI {x}, point count {y}")
        print(f"N={level}: {limit} coefficients match")


if __name__ == '__main__':
    check(sys.stdin.read().splitlines())
