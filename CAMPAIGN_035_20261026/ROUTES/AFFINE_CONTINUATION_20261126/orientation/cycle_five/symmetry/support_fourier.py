"""Walsh coefficients of the 8-position unsigned support majorant."""
from collections import Counter

EDGE = ((1,2),(2,3),(3,4),(4,5),(5,1))
def support_planes():
    return {
        sum(1<<t for t in range(8) if (((i^j)&t).bit_count()&1)==b)
        for i,j in EDGE for b in (0,1)
    }

def main():
    planes=support_planes()
    assert sorted(planes)==[15,85,102,105,150,153,170,240]
    h=[max((z&p).bit_count() for p in planes) for z in range(256)]
    H=[sum(value*(-1 if (v&z).bit_count()%2 else 1) for z,value in enumerate(h))
       for v in range(256)]
    counts=Counter((v.bit_count(),(v&85).bit_count()%2,H[v]) for v in range(256))
    assert H[0]==768
    for v in range(256):
        w=v.bit_count(); mixed=(v&85).bit_count()%2
        if not w:continue
        if w==1:assert H[v]==-64
        elif w%2:assert H[v]==0
        elif w==2:
            i,j=[t for t in range(8) if v>>t&1]
            expect=0 if not mixed else 24 if i^j==3 else -24
            assert H[v]==expect
        else:
            assert H[v]==0 if not mixed else abs(H[v])==8
    for row in sorted(counts):
        print(*row,counts[row])

if __name__=='__main__':main()
