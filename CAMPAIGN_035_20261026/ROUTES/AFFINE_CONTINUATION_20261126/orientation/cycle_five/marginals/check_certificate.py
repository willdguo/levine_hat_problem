"""Exact independent checker; needs only the Python standard library."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
import json
from pathlib import Path
import sys

N=8
REFLECT=(0,7,4,3,2,5,6,1)
ID=tuple(range(N))
GROUP=tuple((tuple(r[t]^shift for t in range(N)),sign) for sign in (1,-1)
            for r in (ID,REFLECT) for shift in range(N))
CHARS=tuple(tuple(1-2*((s&t).bit_count()%2) for t in range(N)) for s in range(1,6))
FORMS={tuple((a+d*b)//2 for a,b in zip(CHARS[i],CHARS[(i+1)%5]))
       for i in range(5) for d in (-1,1)}
FORMS|={tuple(-a for a in w) for w in FORMS}


def act(b,p,s):
    return tuple(s*b[i] for i in p)


def encode(b):
    out=0
    for a in b:out=3*out+a+1
    return out


def decode(c,k):
    out=[]
    for _ in range(k):
        c,d=divmod(c,3);out.append(d-1)
    assert c==0
    return tuple(reversed(out))


def score(b):
    return max(sum(x*y for x,y in zip(b,w)) for w in FORMS)


def local_subsets(k):
    seen=set();out=[]
    for S in combinations(range(N),k):
        if S in seen:continue
        seen|={tuple(sorted(p[j] for j in S)) for p,_ in GROUP}
        stab={(tuple(S.index(p[j]) for j in S),sign) for p,sign in GROUP if {p[j] for j in S}==set(S)}
        local_words=list(product((-1,0,1),repeat=k))
        reps=[min(encode(act(b,p,s)) for p,s in stab) for b in local_words]
        rank={r:i for i,r in enumerate(sorted(set(reps)))}
        out.append((S,sorted(stab),[rank[r] for r in reps]))
    assert seen==set(combinations(range(N),k))
    return out


def partitions(k,ties):
    seq=[0]*(2*k)
    def rec(i,count):
        if i==2*k:
            yield tuple(seq)
            return
        for j in range(count+1):
            if i%2 and j==seq[i-1] and not ties:continue
            seq[i]=j
            yield from rec(i+1,max(count,j+1))
    yield from rec(1,1)


def physical_codes(seq,k):
    assert len(seq)==2*k and seq[0]==0 and all(0<=s<=1+max(seq[:i]) for i,s in enumerate(seq) if i)
    m=max(seq)+1; coeff=[0]*m
    for j in range(k):
        place=3**(k-1-j)
        coeff[seq[2*j]]+=place;coeff[seq[2*j+1]]-=place
    codes=[(3**k-1)//2]
    for c in coeff:codes.extend([z+c for z in codes])
    return codes


def primal(cert,subs):
    k=cert["k"]; fullmass=Counter();v=F(0)
    for raw,prob in cert["orbit_masses"]:
        b=decode(raw,N);orb={act(b,p,s) for p,s in GROUP};mass=F(prob)
        assert encode(min(orb))==raw and not any(x in fullmass for x in orb) and mass>0
        for x in orb:fullmass[x]=mass/len(orb)
        v+=mass*score(b)
    assert sum(fullmass.values())==1 and v==F(cert["primal_score"])
    assert len(subs)==len(cert["local_physical_mixtures"])
    for (S,stab,_),(labels,mixture) in zip(subs,cert["local_physical_mixtures"]):
        assert tuple(labels)==S
        pending=Counter()
        for b,w in fullmass.items():pending[encode(tuple(b[j] for j in S))]+=w
        assert sum(F(x[1]) for x in mixture)==1
        for seq,mass in mixture:
            assert F(mass)>0 and (cert['ties'] or all(a!=b for a,b in zip(seq[::2],seq[1::2])))
            hist=Counter(physical_codes(seq,k));den=sum(hist.values())*len(stab)
            for word,count in hist.items():
                b=decode(word,k)
                for p,s in stab:pending[encode(act(b,p,s))]-=F(mass)*count/den
        assert all(a==0 for a in pending.values()),S
    return v


def dual(cert,subs):
    k=cert["k"];den=cert["price_denominator"]
    assert isinstance(den,int) and den>0 and len(cert["local_dual_prices"])==len(subs)
    y=[]
    for (S,_,ids),values in zip(subs,cert["local_dual_prices"]):
        assert len(values)==max(ids)+1 and all(isinstance(x,int) for x in values)
        y.append([values[j] for j in ids])
    seen=set();residual=None
    for b in product((-1,0,1),repeat=N):
        if b in seen:continue
        orb={act(b,p,s) for p,s in GROUP};seen.update(orb)
        charge=sum(table[encode(tuple(x[j] for j in S))] for x in orb for (S,_,_),table in zip(subs,y))
        u=score(b)-F(charge,den*len(orb))
        residual=u if residual is None else max(residual,u)
    assert len(seen)==3**N
    maxpaid=[None]*len(subs);count=0; scale=1<<(2*k)
    for seq in partitions(k,cert['ties']):
        codes=physical_codes(seq,k);mult=scale//len(codes);count+=1
        for i,price in enumerate(y):
            cost=sum(map(price.__getitem__,codes))*mult
            if maxpaid[i] is None or cost>maxpaid[i]:maxpaid[i]=cost
    upper=residual+F(sum(maxpaid),den*scale)
    assert upper==F(cert['upper']),(upper,cert['upper'])
    return upper,count


def check(path):
    cert=json.loads(path.read_bytes());k=cert['k'];assert 1<=k<=N and isinstance(cert['ties'],bool)
    assert all({act(w,p,s) for w in FORMS}==FORMS for p,s in GROUP)
    assert len(set(GROUP))==len(GROUP)==32
    # Group closure, inverses and identity follow directly from this finite test.
    assert all((tuple(p[q[j]] for j in range(N)),a*b) in GROUP for p,a in GROUP for q,b in GROUP)
    subs=local_subsets(k)
    lower=primal(cert,subs) if 'primal_score' in cert else None
    upper,count=dual(cert,subs)
    if lower is not None:assert lower<=upper
    print('Exact k =',k,'lower',lower,'upper',upper,'local partitions',count,'subset representatives',len(subs),flush=True)


if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run with Python assertions enabled.')
    check(Path(sys.argv[1]))
