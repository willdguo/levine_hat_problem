from fractions import Fraction as F
from book_triples import EDGES,characters
from itertools import product
from collections import Counter
C=F(727,224);D=F(1,64);L=C-D
leaves=(1,4,5,8,9,12,13)
def main():
    # Check all fixed-chart stronger samples.
    counts=Counter()
    for x in product((-1,1),repeat=9):
        fs=[sum((x[i]-x[j])//2*characters(r,v) for v,(i,j) in enumerate(EDGES,1) if v!=6) for r in range(16)]
        hits=[]
        for r in range(16):
            if characters(r,6)!=1:continue
            nmis=sum(x[i]!=-characters(r,t) for i,t in enumerate(leaves,2))
            if nmis>1:continue
            if x[:2] not in ((1,-1),(-1,-1) if r else (1,1)):continue
            assert fs[r]-max(fs[:r]+fs[r+1:])>=4
            hits.append(r);counts[r]+=1
        assert len(hits)<=1
    assert len(counts)==8 and set(counts.values())=={16}
    for ell in (F(108511,33600),F(155,48)):
        h=L-ell
        assert h<=F(1,1344) and 16*h<=D+h and 96*h/25<=D+h
        book=ell+(C-ell)/32
        cycle=ell+3*(F(13,4)-ell)/128
        tri=ell+(F(13,4)-ell)/128
        assert book>max(cycle,tri)
        print('cut',ell,'book',book,'cycle',cycle,'game',(1+book/8)/4)
if __name__=='__main__':main()
def check_collision_at_lower_cuts():
    from math import factorial
    assert sum(F(11**j,factorial(j)) for j in range(25))>40000
    assert (F(155,48)-F(101,32)-F(1,500))**2>F(1,200)
    assert F(155,48)>F(101,32)+F(1,500)
    for f in (F(108511,33600),F(155,48)):
        cap=f+(C-f)/32;cy=f+3*(F(13,4)-f)/128
        assert cap-cy>F(1,100000)
if __name__=='__main__':check_collision_at_lower_cuts()
