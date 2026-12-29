"""Check every recorded term two ways, independently of Lean's sum proof."""
from pathlib import Path
from flint import arb, ctx
from check_coefficients import coefficients, MODELS

def poly(z):
    # P_z(y) = sum_{j<640} (-y)^j / (j! (j+1+z)).
    fac = 1
    factors = []
    for j in range(640):
        if j:
            fac *= j
        factors.append((-1)**j/(arb(fac)*(1+z+j)))
    def evaluate(y):
        value = factors[-1]
        for a in reversed(factors[:-1]):
            value = value*y+a
        return value
    top = evaluate(arb(160))
    return lambda r: (160/r)**(1+z)*top - evaluate(r)

def verify(k, coeff):
    ctx.prec = 640
    h = arb(k)/10**7
    c = 2*arb.pi()/arb(234446).sqrt()
    data = [int(x) for x in Path(f'centers/{k}.txt').read_text().splitlines()]
    if len(data) != len(coeff) or len(data) != 8000:
        raise ValueError("Incorrect number of terms")
    plus, minus = poly(h), poly(-h)
    for n, (b, m) in enumerate(zip(coeff, data), 1):
        if not b:
            if m:
                raise ArithmeticError((k, n, b, m))
            continue
        r = c*n
        if not 0 < r < 160:
            raise ArithmeticError((k, n, r))
        val = b*(plus(r)+minus(r))*10**42
        if not abs(val-m) < arb(51)/100:
            raise ArithmeticError(('polynomial', k, n, val, m))
        with ctx.workprec(320):
            def kernel(z):
                return r.gamma_upper(1+z) / r**(1+z)
            g = b*(kernel(h)+kernel(-h))*10**42
            if not abs(g-m) < arb(51)/100:
                raise ArithmeticError(('gamma', k, n, g, m))
    print(f'k={k}, both evaluations passed, total={sum(data)}', flush=True)

if __name__ == '__main__':
    level, _, _, model = MODELS[1]
    coeff = coefficients(level, model, 8000)
    for k in (1,2,3):
        verify(k, coeff)
