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


def local_data(model):
    """Use the semistable formulas only after checking minimality and c4."""
    a1, a2, a3, a4, a6 = model
    b2 = a1*a1 + 4*a2
    b4 = a1*a3 + 2*a4
    b6 = a3*a3 + 4*a6
    b8 = a1*a1*a6 + 4*a2*a6 - a1*a3*a4 + a2*a3*a3 - a4*a4
    c4 = b2*b2 - 24*b4
    delta = -b2*b2*b8 - 8*b4**3 - 27*b6*b6 + 9*b2*b4*b6
    if not delta:
        raise ValueError("Singular model")
    remaining = abs(delta)
    level, sign, p = 1, -1, 2
    while remaining > 1:
        if p*p > remaining:
            p = remaining
        if remaining % p == 0:
            v = 0
            while remaining % p == 0:
                remaining //= p
                v += 1
            if v >= 12 or c4 % p == 0:
                raise ValueError("Outside the minimal semistable test")
            ap = trace(p, model)
            if abs(ap) != 1:
                raise ValueError("Unexpected local factor")
            level *= p
            sign *= -ap
            print(f"p={p} v(delta)={v} trace={ap} local sign={-ap}")
        p += 1
    return level, sign


def check(rows):
    if len(rows) != len(MODELS):
        raise ValueError("Expected exactly two rows")
    for row, (level, sign, limit, model) in zip(rows, MODELS):
        n, w, data = row.split(' ', 2)
        if local_data(model) != (level, sign):
            raise ValueError("Local point counts disagree with level or sign")
        actual = json.loads(data)
        if (int(n), int(w), len(actual)) != (level, sign, limit):
            raise ValueError("Unexpected metadata or coefficient count")
        for j, (x, y) in enumerate(zip(actual, coefficients(level, model, limit)), 1):
            if type(x) is not int or x != y:
                raise ValueError(f"N={level} index {j}: PARI {x}, point count {y}")
        print(f"N={level}: {limit} coefficients match")


if __name__ == '__main__':
    check(sys.stdin.read().splitlines())
