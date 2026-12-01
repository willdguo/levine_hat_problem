"""Allowed fourth chart in the representative near-tight incompatible triangle."""
from book_triples import *
def run():
    lo=F(155,48);C=F(727,224);unit=F(7,4)*(C-lo)
    a=EX;b=(2,4,9,10);c=(6,8,9,10)
    base=[a,b,c];pool=set(a)|set(b)|set(c)
    words=np.arange(1<<11);T=loss_table()
    assets=[T[layout(m,words)] for m in base]
    seen=set();rows=[]
    for row in permutations(sorted(pool),4):
        rep=min(tuple(row[i^s] for i in range(4)) for s in range(4))
        if rep in seen:continue
        seen.add(rep)
        mat=T[layout(rep,words)]
        opts={};limit=F(0)
        for ws in product(range(3),repeat=3):
            w=1;v=mat.copy()
            for s,d in zip(ws,assets):v+=s*d;w+=s
            mean=F(int(v.min(axis=1).sum()),w*len(words));limit=max(mean,limit)
        if limit<unit:
            rows.append((rep, str(limit),[comp(i,rep) for i in base]))
    print(json.dumps(dict(count=len(rows),allowed=rows),sort_keys=True))
if __name__=='__main__':run()
