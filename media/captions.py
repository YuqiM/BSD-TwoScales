"""Build the text alternatives from the film's actual timing."""
from pathlib import Path
from film import cues
def stamp(t):
    m,ms=divmod(round(1000*t),60000)
    return f'00:{m:02d}:{ms//1000:02d}.{ms%1000:03d}'
def main():
    base=Path(__file__).parent
    v=['WEBVTT','']
    doc=['# When doubling looks like sixteen','',
         'English transcript with visual descriptions. The film uses synthetic narration. Times are minutes and seconds.','']
    desc={1:'The displayed ratio is near sixteen. The first bar has length one and the second approaches sixteen.',
          20.5:'For f(t) = t⁴ + 10⁻¹⁴ t² the orange ratio drops from near sixteen to near four as h decreases. For t⁴ alone it stays at sixteen.',
          40:'For curve 234446.a1 the points shown are (−10,7), (−9,19), (−8,23) and (0,17). The equation is y² + xy = x³ − x² − 79x + 289.',
          51.3:'Nine affine solutions plus the point at infinity give ten points modulo five. The trace is −4.',
          63.5:'A relation has coefficients a, b, c, d. Reducing at primes 5, 11, 23 and 73 and multiplying by half each group size gives the rows 0110, 0010, 1010 and 0111. A one denotes the order-two point. Each row must sum to zero modulo two when weighted by the coefficients.',
          79:'The rows force c, b, a and d even in that order. Good reduction at 3 has group order seven. This excludes rational two-torsion and allows descent.',
          97:'Birch and Swinnerton-Dyer equate algebraic rank with the order of the L-function at one. Completion preserves that order.',
          117:'For G(t) = C + A t² + D t⁴ + higher even terms, the weighted readings at h, 2h, 3h give zero, zero and 120 as factors of C, A h² and D h⁴.',
          143:'The points-to-vanishing result is from OpenAI’s external proof. The fourth coefficient of G is approximately 689.232782. The bounds force 4 ≤ rank ≤ order ≤ 4. Lean checks the conditional implication. Arb checks the 24,000 comparisons.'}
    last=0
    for a,b,s in cues+[(163,171,'Yuqi Meng · BSD-TwoScales | OpenAI rank proof, 19 December 2026. | AI-assisted production and synthetic narration.')]:
        assert last<=a<b<=171
        last=b
        v.extend([stamp(a)+' --> '+stamp(b),s.replace('|',chr(10)),''])
        if a in desc:doc+=['','**Visual**  '+desc[a],'']
        doc.append('- '+stamp(a)[3:8]+'  '+s.replace('|',' '))
    (base/'rc1'/'TwoScales-English.vtt').write_text(chr(10).join(v))
    (base/'TRANSCRIPT.md').write_text(chr(10).join(doc)+chr(10))
if __name__=='__main__':main()
