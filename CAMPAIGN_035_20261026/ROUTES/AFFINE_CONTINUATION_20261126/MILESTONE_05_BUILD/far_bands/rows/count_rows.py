"""Independent conditional-count rows, valid on arbitrary closed density intervals."""
from fractions import Fraction as F
from math import comb


def bernstein_lower(coeff, lo, hi):
    """Lower bound for sum c_i*x**i on [lo,hi] by its Bernstein ordinates."""
    n=len(coeff)-1
    shifted=[sum(coeff[j]*comb(j,i)*lo**(j-i)*(hi-lo)**i for j in range(i,n+1))
             for i in range(n+1)]
    return min(sum(shifted[i]*F(comb(k,i),comb(n,i)) for i in range(k+1))
               for k in range(n+1))


def inequalities(p,q):
    """Rows are polynomials in the true p, each multiplied by R_k and summed."""
    assert F(1,2)<=p<=q<=1
    lower=2*p-1
    upper=q
    output=[]
    def add(f,opposite=False):
        polynomials=[tuple(map(F,f(k,comb(k,2),comb(k,3),int(k==4)))) for k in range(5)]
        output.append([bernstein_lower(a,p,q) for a in polynomials])
        if opposite:
            output.append([bernstein_lower(tuple(-v for v in a),p,q) for a in polynomials])
    add(lambda k,c2,c3,h:(k,-4),True)
    add(lambda k,c2,c3,h:(c3,-2*c2,0,8),True)
    # The first moment of a_h belongs to [2*p_actual-1, p_actual].
    add(lambda k,c2,c3,h:(-2-c2,4,4))
    add(lambda k,c2,c3,h:(c2,-2,-4))
    for i in range(9):
        z=lower+(upper-lower)*F(i,8)
        add(lambda k,c2,c3,h:(-h+z*c2-z*z,0,-4*z))
    # (a_h-(2*x-1))*(x-a_h)>=0, where x is the true density.
    add(lambda k,c2,c3,h:(h+F(c2,2),-3*F(c2,2)-1,0,6))
    return output


def augment_native(system,p,q,m=None):
    import numpy as np
    from r26_conditional_verify import lower_integer
    rows=inequalities(p,q)
    g,b,blocks,*rest=system
    cap=None if m is None else 5-F(m)/2
    if cap is not None: assert 0<=m<=1
    def materialize(spec,width):
        count=len(spec)
        add=np.zeros((count*(2 if cap is not None else 1),width),dtype=np.int64)
        for i,c in enumerate(spec):
            add[i,5:10]=[lower_integer(x) for x in c]
            if cap is not None:
                # The complementary weights per kernel direction are cap-D_h.
                add[count+i,:5]=[lower_integer(3*cap*x) for x in c]
                add[count+i,5:10]=[lower_integer(-x) for x in c]
        return add
    extra=materialize(rows,g.shape[1])
    updated=[np.vstack((block,materialize(rows[:2],block.shape[1]))) for block in blocks]
    return (np.vstack((g,extra)),np.r_[b,np.zeros(len(extra),dtype=b.dtype)],updated,*rest)
