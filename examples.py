"""Numerical illustrations only. Run with Python 3 and mpmath 1.3.0."""
import mpmath as m
m.mp.dps = 40

def coefficients(N, limit):
    # Models y^2 + y = x^3 + b x^2 + c x + d from LMFDB.
    b,c,d = {11:(-1,-7820,-263580),37:(0,-1,0),389:(1,-2,0)}[N]
    a = [0,1] + [0]*(limit-1)
    for n in range(2,limit+1):
        p = next((k for k in range(2,n) if n%k==0),n)
        if p == n:
            affine = sum((y*y+y-x**3-b*x*x-c*x-d)%p==0
                         for x in range(p) for y in range(p))
            a[p] = p-affine
        else:
            a[n] = a[p]*a[n//p]
            if n%(p*p)==0 and N%p:
                a[n] -= p*a[n//(p*p)]
    return a

def value(N, h, a):
    # Split the completed Mellin integral at 1 and use the functional equation.
    root = {11:1,37:-1,389:1}[N]
    s = 1+h
    k = 2*m.pi/m.sqrt(N)
    def tail(z):
        return m.fsum(an*m.gammainc(z,k*n,m.inf)/(k*n)**z
                      for n,an in enumerate(a) if an)
    return (tail(s)+root*tail(2-s))*k**s/m.gamma(s)

def omitted_tail(N, limit):
    """Rational upper bound for the omitted L-series terms, 1 <= s <= 2.
    See EXPOSITION.md. This excludes finite-sum roundoff.
    """
    from fractions import Fraction
    from math import isqrt, factorial
    if N < 11 or limit < 1:
        raise ValueError("requires N >= 11 and a positive cutoff")
    a = Fraction(6, isqrt(N-1)+1)
    q = 1 / sum(a**j / factorial(j) for j in range(9))
    m0 = limit + 1
    return 72*q**m0*((m0/(1-q)+q/(1-q)**2)/a + 1/(a*a*(1-q)))

if __name__ == '__main__':
    for N,r,ref in [(11,0,'0.25384186085591068433775892335'),
                    (37,1,'0.30599977383405230182048368332'),
                    (389,2,'0.75931650028842677023019260790')]:
        limit = 240 if N == 389 else 72
        a = coefficients(N, limit)
        tail_bound = omitted_tail(N, limit)
        exponent = 0
        while tail_bound * 10**(exponent+1) < 1:
            exponent += 1
        print(f"N={N}: omitted absolute tail < 10^(-{exponent})")
        print('LMFDB',str(N)+'.a1','h, L(1+h), L(1+2h), ratio, extrapolation')
        for j in [1,2,3,5,7]:
            h = m.mpf(10)**(-j)
            x,y = (value(N,t,a) for t in (h,2*h))
            estimate = 2*x/h**r-y/(2*h)**r
            print(', '.join(m.nstr(z,15) for z in [h,x,y,y/x,estimate]))
        assert abs(estimate-m.mpf(ref)) < m.mpf('1e-12')
