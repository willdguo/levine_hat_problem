"""Price all two-atom vertices in the marked-head physical mismatch polytope."""
from fractions import Fraction as F
from itertools import product

M=F(25,304)
HEADS=[w for w in product((-1,1),repeat=3) if len(set(w))>1]
WORDS=list(product((-1,1),repeat=5))


def selected(x,step):
    return next(i for i in range(3) if x[i]==1 and x[(i+step)%3]==-1)


def hits(x,j):
    a=selected(x,1)
    return [int(len(set(y[:3]))>1 and x[selected(y,-1)]*y[a]==1 and y[j]!=y[a]) for y in WORDS]


def verify(m=M):
    patterns={(x,j):hits(x,j) for x in HEADS for j in range(5) if j!=selected(x,1)}
    worst={}
    count=0
    for (x,j),v in patterns.items():
        for (z,k),w in patterns.items():
            if x==z:continue
            a,b=int(j<3),int(k<3)
            p=F(4+2*b,5+a+2*b)
            gain=sum(max(0,4*m*(p*i+(1-p)*s)-F(1,4)) for i,s in zip(v,w))/len(WORDS)
            loss=m*(1+p*a+(1-p)*b)/4
            worst[a,b]=max(worst.get((a,b),-1),gain-loss)
            count+=1
    assert count==480
    return worst


if __name__=='__main__':
    values=verify()
    assert values=={(1,1):-F(1,608),(1,0):-F(53,3648),(0,1):-F(15,8512),(0,0):F(0)}
    for key in sorted(values):
        print(*key,values[key])
