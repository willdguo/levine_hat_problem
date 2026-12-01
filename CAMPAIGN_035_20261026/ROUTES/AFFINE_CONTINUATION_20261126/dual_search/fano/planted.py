"""Native cuts obtained by planting the distinguished high-pair difference in a fresh square."""
from fractions import Fraction as F
from itertools import product


def price_polynomial(five):
    """Coefficients of sum five[i+j] x_i x_j in order 1,p,tau,p²,p*tau,tau²."""
    x=((1,-2,1),(0,2,-2),(0,0,1))
    out=[F(0)]*6
    for i,j in product(range(3),repeat=2):
        a,b,c=x[i]
        d,e,f=x[j]
        terms=(a*d,a*e+b*d,a*f+c*d,b*e,b*f+c*e,c*f)
        for n,v in enumerate(terms):
            out[n]+=five[i+j]*v
    return out


def min_polygon(poly,p,q):
    """Exact minimum of a quadratic on p<=u<=q and 2u-1<=v<=u."""
    a,b,c,d,e,f=poly
    vertices=[(p,2*p-1),(q,2*q-1),(q,q),(p,p)]
    pts=list(vertices)
    for (x,y),(v,w) in zip(vertices,vertices[1:]+vertices[:1]):
        h,k=v-x,w-y
        slope=(b+2*d*x+e*y)*h+(c+e*x+2*f*y)*k
        bend=d*h*h+e*h*k+f*k*k
        if bend>0 and 0<-slope<2*bend:
            t=-slope/(2*bend)
            pts.append((x+t*h,y+t*k))
    det=4*d*f-e*e
    if det:
        x,y=(e*c-2*f*b)/det,(e*b-2*d*c)/det
        if p<=x<=q and 2*x-1<=y<=x:
            pts.append((x,y))
    return min(a+b*x+c*y+d*x*x+e*x*y+f*y*y for x,y in pts)


def rows(fano_bounds,tilts,p,q,a_upper,u_lower):
    """Yield inequalities (native coefficients, rhs, shared tau coefficient)."""
    assert F(1,2)<=p<=q<=1 and 0<=u_lower<=a_upper
    for i,t in enumerate(tilts):
        B=[max(F(0),fano_bounds.get((k,i),0)) for k in range(5)]
        poly=price_polynomial(B)
        a,b,c,d,e,f=poly
        # Candidate slopes from a small grid; every intercept is recomputed on
        # the full closed trapezoid, including any edge or interior stationary point.
        for x in sorted({p,(p+q)/2,q}):
            for j in range(5):
                y=(2*x-1)+F(j,4)*(1-x)
                bp,bt=b+2*d*x+e*y,c+e*x+2*f*y
                intercept=min_polygon([a,b-bp,c-bt,d,e,f],p,q)
                native=[F(k,4)*bp for k in range(5)]+[-F(2,3)]*5+[-F(1)]*5+[-t]*5
                yield tuple(native),a_upper-u_lower-intercept,bt


def unplanted_bank(fano_bounds,tilts,bank,a_upper,u_lower):
    """Add the two fixed highs and their fixed kernel direction to outside count j."""
    result=dict(bank)
    for j in range(3):
        for i,t in enumerate(tilts):
            price=fano_bounds.get((j+2,i))
            if price is not None:
                key=(j,F(1),t)
                bound=max(F(0),price-a_upper+(1-t)*u_lower)
                result[key]=max(result.get(key,0),bound)
    return result
