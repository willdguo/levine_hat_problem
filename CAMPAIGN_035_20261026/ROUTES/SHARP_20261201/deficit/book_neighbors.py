"""Extensions compatible with at least one of two incompatible book charts."""
from book_triples import *
def orbit(m):return min(tuple(m[i^s] for i in range(4)) for s in range(4))
def run():
    lo=F(155,48);C=F(727,224);unit=F(7,4)*(C-lo)
    a=EX;b=(2,4,9,10);pool=sorted(set(a)|set(b))
    tab=loss_table();rows={};w=np.arange(1<<12)
    A=tab[layout(a,w)];B=tab[layout(b,w)]
    for row in maps(pool,11):
        if not(comp(a,row) or comp(b,row)):continue
        if max(row)>11:continue
        row=orbit(row)
        if row in rows:continue
        K=tab[layout(row,w)]
        values=[]
        for c,t in product(range(3),repeat=2):
            s=c*A+t*B+K
            values.append(F(int(s.min(axis=1).sum()),len(w)*(c+t+1)))
        if max(values)<unit:rows[row]=str(max(values))
    for x in rows:print(x,rows[x])
if __name__=='__main__':run()
