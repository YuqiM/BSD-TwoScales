"""Three samples, no central vanishing assumption. Reuse the Mellin evaluator."""
import json, sys
from math import isqrt
from intervals import arb, ctx, value_ball

ctx.prec = 320
rows = sys.stdin.read().splitlines()
n, w, data = rows[1].split(' ', 2)
N = int(n)
coeff = [0] + json.loads(data)
assert (N, int(w), len(coeff)) == (234446, 1, 9001)
c = 2*arb.pi()/arb(N).sqrt()
a = arb(6)/(isqrt(N)+1)
B = 2*(2+a)/a**3
h = arb(1)/10**7

def sample(k):
    t = k*h
    g = value_ball(N,t,coeff,1)*(1+t).gamma()/c**(1+t)
    # Rational boxes used as explicit hypotheses in TwoScales.lean.
    center = (68923278231, 1102772451695, 5582785536708)[k-1]
    if not abs(g*10**36-center) < 1:
        raise ValueError(f"Outside Lean input interval at sample {k}")
    return g + arb(0,B*t**6/(1-t**2))

x,y,z = map(sample,(1,2,3))
D = (5*x-8*y+3*z)/(120*h**4)
assert 689 < D and D < 690
print('degree 4 without central vanishing', D.str(15))
