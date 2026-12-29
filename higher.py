"""Two-scale coefficient enclosures for completed functions. No BSD input."""
import json
from math import isqrt
import sys
from intervals import arb, ctx, value_ball

ctx.prec = 320

def test(N, w, coeff):
    # Bound G on |z| < 1 using a < 2*pi/sqrt(N), q > exp(-a).
    a = arb(6)/(isqrt(N)+1)
    q = 1/(1+a)
    B = 2*(q/((1-q)**2*a)+q/((1-q)*a*a))
    h = arb(1)/10**6
    c = 2*arb.pi()/arb(N).sqrt()
    def completed(t):
        assert 0 < t and t < 1
        return value_ball(N,t,coeff,w)*(1+t).gamma()/c**(1+t)
    x,y = completed(h),completed(2*h)
    # Odd case uses degrees 1 and 3. Even case assumes G(0)=0.
    d = 1 if w==-1 else 2
    u,v = x/h**d, y/(2*h)**d
    # Remainder after dividing by t^d starts at t^4 by parity.
    def rem(t):
        return B*t**4/(1-t*t)
    low = (4*u-v)/3 + arb(0,(4*rem(h)+rem(2*h))/3)
    high = (v-u)/(3*h*h) + arb(0,(rem(h)+rem(2*h))/(3*h*h))
    assert abs(x) > B*h**(d+4)
    assert high > 0 and low.contains(0)
    print(N,"disk bound",B.str(10),"ratio",(y/x).str(14))
    print("completed coefficients",d,low.str(10),d+2,high.str(12))
    print("absolute sample",abs(x).str(12),"ceiling",(B*h**(d+4)).str(12))

if __name__ == '__main__':
    rows=sys.stdin.read().splitlines()
    assert len(rows)==2
    for row,expected in zip(rows,[(5077,-1,1300),(234446,1,9000)]):
        n,w,values=row.split(' ',2)
        coeff=json.loads(values)
        assert (int(n),int(w),len(coeff))==expected
        test(int(n),int(w),[0]+coeff)
