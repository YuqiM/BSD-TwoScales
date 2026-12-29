"""Rigorous ball enclosures conditional on the stated Mellin representation."""
from flint import arb, ctx
from examples import coefficients, omitted_tail

ctx.prec = 256

def completed_partial(N, h, a, root):
    s = 1+h
    c = 2*arb.pi()/arb(N).sqrt()
    def part(z):
        return sum(an*(c*n).gamma_upper(z)/(c*n)**z
                   for n,an in enumerate(a) if an)
    return part(s)+root*part(2-s)

def value_ball(N, h, a, root):
    s = 1+h
    c = 2*arb.pi()/arb(N).sqrt()
    partial = completed_partial(N,h,a,root)*c**s/s.gamma()
    bound = omitted_tail(N,len(a)-1)
    error = arb(bound.numerator)/bound.denominator
    return partial + arb(0,error)

def order_from_symbol(N, root, symbol, a):
    # The symbol and parity give a lower bound. The sample must
    # eliminate the next possible order, or we return no conclusion.
    if root not in (-1,1) or (root == -1 and symbol):
        raise ValueError("inconsistent parity data")
    if symbol:
        return 0, "nonzero central symbol"
    lower = 1 if root == -1 else 2
    c = 2*arb.pi()/arb(N).sqrt()
    for j in range(1, 8):
        h = arb(1)/10**j
        sample = value_ball(N,h,a,root)
        completed = sample*(1+h).gamma()/c**(1+h)
        ceiling = 200*h**(lower+2)
        if abs(completed) > ceiling:
            return lower, f"h=10^-{j}, |completed|={abs(completed).str(12)}, ceiling={ceiling.str(8)}"
    return None, "inconclusive"

if __name__ == '__main__':
    from fractions import Fraction
    from pathlib import Path
    rows = Path(__file__).with_name('symbols.txt').read_text().splitlines()
    assert [int(row.split()[0]) for row in rows] == [11,37,389]
    for row in rows:
        n,w,sym = row.split()
        N,root = int(n),int(w)
        a = coefficients(N,240 if N==389 else 72)
        order,reason = order_from_symbol(N,root,Fraction(sym),a)
        print(N, 'order',order,reason)
        assert order is not None
        h = arb(1)/10**7
        x,y = [value_ball(N,t,a,root) for t in (h,2*h)]
        assert x > 0 and y > 0
        ratio = y/x
        print('inner',x.str(20),'outer',y.str(20),'ratio',ratio.str(16))
        assert abs(ratio-2**order) < arb(1)/10**6
