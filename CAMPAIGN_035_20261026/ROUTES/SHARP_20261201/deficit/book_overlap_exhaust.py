"""Exhaust all 24 pairs and 192 triangles, including their fresh-label extensions."""
from book_triples import *
def orbit(v):return min(tuple(v[i^s] for i in range(4)) for s in range(4))
def align(ref,v):
    poss=[tuple(v[i^s] for i in range(4)) for s in range(4)]
    return max(poss,key=lambda u:sum(x==y for x,y in zip(ref,u)))
def main():
    C=F(727,224);lo=F(155,48);unit=F(7,4)*(C-lo)
    T=loss_table();a=EX
    def projected(v,words):return T[layout(v,words)].astype(np.int16)
    def test(profiles,weights,w):
        return int(sum(d*c for c,d in zip(weights,profiles)).min(axis=1).sum())*unit.denominator<len(w)*sum(weights)*unit.numerator
    pc={}
    for b in maps(a,9):
        w=np.arange(1<<(1+max(8,*b)));profiles=[projected(u,w) for u in (a,b)]
        pc[b]=test(profiles,[1,1],w)
    pairs=[b for b in pc if pc[b] and not comp(a,b)]
    assert len(pairs)==24
    pair_results=Counter();triples=Counter();four_results=Counter();Ntested=Counter()
    for b in pairs:
        # Normalization changes only the names of fresh physical labels.
        fixed=[i for i,(x,y) in enumerate(zip(a,align(a,b))) if x==y]
        assert len(fixed)==2
        pool=sorted(set(a)|set(b))
        allowed=set();seen_triples=[]
        for c in maps(pool,11):
            c0=normalized(a,c);c1=normalized(b,c)
            if not pc[c0] or not pc[c1]:continue
            w=np.arange(1<<(1+max(8,*b,*c)));P=[projected(u,w) for u in (a,b,c)]
            if comp(a,c) or comp(b,c):
                Ntested['compatible neighbor labelings']+=1
                if any(not test(P,weights,w) for weights in ((1,1,1),(2,1,1),(1,2,1),(2,2,1),(1,0,1),(0,1,1))):continue
                assert any(all(c[i^shift]==a[i] for i in fixed) for shift in range(4)),(a,b,c,fixed)
                allowed.add(orbit(c))
            else:
                Ntested['incompatible triples']+=1
                if not test(P,[1,1,1],w):continue
                assert len(set(a)|set(b)|set(c))==6 and not set(a)&set(b)&set(c)
                seen_triples.append(c)
        pair_results[len(allowed)]+=1
        triples[len(seen_triples)]+=1
        for c in seen_triples:
            pool4=sorted(set(a)|set(b)|set(c));assert len(pool4)==6
            w=np.arange(1<<(1+max(8,*pool4)));tri=sum(projected(u,w) for u in (a,b,c))
            # Invariance under independent exterior slot translations is checked
            # here on the full joint input cube, including fixed interior hats.
            actual=set()
            for d in set(orbit(x) for x in permutations(pool4,4)):
                Q=projected(d,w)
                for shift in range(1,4):
                    dy=tuple(d[i^shift] for i in range(4))
                    assert np.array_equal(Q,projected(dy,w))
                Ntested['fourth labelings modulo translations']+=1
                if int((Q+tri).min(axis=1).sum())*unit.denominator<4*len(w)*unit.numerator:actual.add(d)
            assert actual=={orbit(v) for v in (a,b,c)}
            four_results[len(actual)]+=1
    assert Ntested['incompatible triples']==672 and four_results[3]==192
    print(json.dumps(dict(scope='155/48 <= ell <= 323/100',conditional_loss=str(unit),pairs=len(pairs),
          compatible_survivor_counts=pair_results,triple_counts=triples,fourth_survivor_counts=four_results,tests=Ntested),sort_keys=True))
if __name__=='__main__':main()
