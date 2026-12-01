"""Integer verification of the four-slot alignment bound at deficit 1/56."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, permutations
import numpy as np

EDGES=((1,2),(0,3),(0,4),(1,3),(1,4),(0,1),(0,2),(1,5),
       (1,6),(0,7),(0,8),(1,7),(1,8),(0,5),(0,6))
OLD=(0,1,3,5,7)
SLOTS=(2,4,6,8)
A=(0,1,2,3)
B=(0,1,4,5)

def translate(s,k):
    return tuple(s[i^k] for i in range(4))

def canonical(s):
    return min(translate(s,k) for k in range(4))

def can_pair(s,t):
    overlap=len(set(s)&set(t))
    aligned=max(sum(x==y for x,y in zip(s,translate(t,k))) for k in range(4))
    return aligned>=3 or aligned==overlap==2

def patterns(old_count):
    for n in range(5):
        for slots in combinations(range(4),n):
            for vals in permutations(range(old_count),n):
                present=dict(zip(slots,vals))
                fresh=iter(range(old_count,old_count+4))
                yield tuple(present[i] if i in present else next(fresh) for i in range(4))

def losses():
    bit=(np.arange(512)[:,None]>>np.arange(9))&1
    dif=bit[:,[i for i,j in EDGES]]-bit[:,[j for i,j in EDGES]]
    chars=np.array([[(-1)**((r&v).bit_count()) for v in range(1,16)] for r in range(16)])
    assert int((dif@chars.T).max(1).sum())==3164
    assert [int((dif[:,mask]@chars[:,mask].T).max(1).sum())
            for a in (1,2,3) for mask in [chars[a]>0]]==[1600,1500,1500]
    dif[:,5]=0
    scores=dif@chars.T
    assert int(scores.max(1).sum())==2908
    return scores.max(1)[:,None]-np.maximum(scores[:,::2],scores[:,1::2])

def cost(arr,heads):
    total=1<<(6+max(max(h) for h in heads))
    w=np.arange(total)
    common=sum(((w>>i)&1)<<j for i,j in enumerate(OLD))
    joint=0
    for h in heads:
        word=common+sum(((w>>(5+i))&1)<<j for i,j in zip(h,SLOTS))
        joint=joint+arr[word]
    return F(int(joint.min(1).sum()),total)

def verify():
    d=losses()
    pairs=list(patterns(4))
    assert len(pairs)==209
    spectra=Counter(cost(d,(A,c)) for c in pairs)
    assert all(can_pair(A,c)==(cost(d,(A,c))<F(1,16)) for c in pairs)
    candidates={canonical(c) for c in patterns(6) if can_pair(A,c) and can_pair(B,c)}
    assert len(candidates)==16
    good={c for c in candidates if cost(d,(A,B,c))<F(3,32)}
    expected={A,B,(0,1,2,5),(0,1,4,3),(0,1,2,6),(0,1,4,6),
              (0,1,6,3),(0,1,6,5),(2,3,4,5),(2,3,5,4)}
    assert good==expected
    assert cost(d,(A,B,(0,1,6,7)))==F(63,512)
    for exotic in [(2,3,4,5),(2,3,5,4)]:
        assert {c for c in good if can_pair(c,exotic)}=={exotic,A,B}
        assert all(cost(d,ij)==F(7,128) for ij in combinations((A,B,exotic),2))
    print('209 pair types; spectra',dict(sorted(spectra.items())))
    print('16 third-book candidates; ten survive; three disjoint graph edges fail.')

if __name__=='__main__':verify()
