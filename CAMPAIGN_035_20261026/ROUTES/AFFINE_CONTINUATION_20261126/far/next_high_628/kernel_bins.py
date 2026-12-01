"""Valid after the common score reduction, conditional on a global ER interval."""
from fractions import Fraction as F

def full(m,t):return F(3,4)*(6-m-8*t)
def augment(system,m,n,t,eps,a,b):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    assert 0<=a<b<=full(m,t)
    g,rhs,blocks,*rest=system
    global_rows=[]
    for sign in (-1,1):
        head=np.zeros(g.shape[1],dtype=g.dtype)
        head[5:10]=lower_integer(sign);global_rows.append(head)
    c=6-m-8*t-4*a/3
    d=6-n-8*(t+eps)-4*b/3
    assert c>=0 and d<=c
    def local(sign,which,v):
        # sign*(L+A-(k-2)e-v) or either separated summand.
        row=[F(0)]*20
        for k in range(5):
            raw=[sign*(-(k-2)*(3*x/2-1)-v) if 'A' in which else -sign*v for x in (m,n)]
            row[k]=min(raw)
            row[10+k]=sign*int('L' in which and k!=4)
            row[15+k]=sign*int('A' in which and k!=0)
        return [lower_integer(w) for w in row]
    extra=[local(1,'LA',c),local(-1,'LA',d),local(1,'L',c),local(1,'A',c),local(-1,'A',0)]
    return np.vstack((g,global_rows)),np.r_[rhs,upper_integer(-a),upper_integer(b)],[
        np.vstack((z,np.pad(np.asarray(extra,dtype=z.dtype),((0,0),(0,z.shape[1]-20))))) for z in blocks],*rest
