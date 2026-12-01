from fractions import Fraction as F

def inputs(archive_rows, archive_rhs, bank, p, q, m, n, a, ul, ur):
    zero=[F(0)]*20
    blank=[F(0)]*12
    result=[]
    def put(x,y,r=0):
        result.append((tuple(map(F,x)),tuple(map(F,y)),F(r)))
    def equal(x,y,r=0):
        put(x,y,r)
        put([-v for v in x],[-v for v in y],-r)
    for row,rhs in zip(archive_rows,archive_rhs):
        x,c=projection.project_row(row[:14],[0]*3,[0]*3,[0]*3,[0]*3,rhs,
                                   density=(p,q),coefficient=(m,n))
        put(x,[*row[14:20],*row[20:23],*row[20:23]],c)
    for (j,gamma,t),price in sorted(bank.items()):
        y=blank.copy()
        y[j],y[3+j],y[6+j],y[9+j]=price,-t,-gamma,-1
        put(zero,y)
    for j in (1,2):
        y=blank.copy()
        y[j],y[3+j],y[6+j],y[9+j]=2*a-ur,-(3-j),-1,-1
        put(zero,y)
    y=blank.copy()
    y[2],y[5]=ul,-1
    put(zero,y)
    equal(zero,[1,1,1,*blank[3:]],1)
    x=zero.copy()
    x[:5]=[-F(k,2) for k in range(5)]
    equal(x,[0,1,2,*blank[3:]])
    for offset,native,scale in ((3,15,F(1,2)),(6,5,F(2,3)),(9,10,F(1,2))):
        x,y=zero.copy(),blank.copy()
        x[native:native+5]=[-scale]*5
        y[offset:offset+3]=[1]*3
        equal(x,y)
        for j in range(3):
            count=j if offset==3 else 2 if offset==6 else 2-j
            cap=4+n if offset==3 else 5-m/2
            y=blank.copy()
            y[j],y[offset+j]=-count*cap,1
            put(zero,y)
    return result
