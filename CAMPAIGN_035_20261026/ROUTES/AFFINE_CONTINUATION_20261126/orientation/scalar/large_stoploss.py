"""Integer/rational one-block induction with Gaussian cubic hinge and moment controls."""
from fractions import Fraction as F
from math import isqrt
from pathlib import Path
import json
C=F(211,250)
S=2**40
D=2**16
T=512
Z=64
def up(a,b):
    return -((-a)//b)
def integer(x):
    return up(x.numerator*S,x.denominator)
def sqrt_up(x):
    n=up(x.numerator*S*S,x.denominator)
    k=isqrt(n)
    return F(k if k*k==n else k+1,S)
def gaussian_cubic(z):
    if z==0:
        return 4*F(398943,10**6)
    k=64
    # 1/(z+1/(z+2/( ... +63/z))) is a lower convergent of the Mills ratio.
    tail=F(0)
    for j in range(k-1,0,-1):
        tail=F(j)/(z+tail)
    mills=1/(z+tail)
    shape=z*z+2-(z**3+3*z)*mills
    assert shape>=0
    density=F(398943,10**6)/(1+z*z/1024)**512
    return 2*shape*density

def stop_table():
    moments=[integer(gaussian_cubic(F(i,Z))) for i in range(7*Z+1)]
    out=[integer(C)]
    for j in range(1,8*T+1):
        t=F(j,T)
        m=min(C,1/(2*t))
        bound=min(C,1/(4*t),(m-t+sqrt_up(1-2*t*m+t*t))/2)
        v=integer(bound)
        for i in range(min(len(moments), (j-1)//(T//Z)+1)):
            gap=j-i*(T//Z)
            v=min(v,up(4*moments[i]*T*T,27*gap*gap))
        out.append(v)
    assert all(x>=0 for x in out)
    return out

def verify():
    tab=stop_table(); c_up=integer(C)
    boxes=[(0,D//2,0,D,0)]
    count=outside=depth=0
    while boxes:
        a,b,r,s,level=boxes.pop()
        norm2=D*D+b*b+(D-b)**2+r*r
        if norm2*13**2>D*D*20**2:
            outside+=1
            continue
        # If s>0, t_true >= t_lower at the upper endpoint s.
        qi=lambda h:tab[min(8*T,T*h//s)] if s else 0
        num=4*D*S+s*(c_up+qi(2*a)+qi(2*(D-b))+qi(2*D))
        if num*num*C.denominator**2 <= 16*S*S*C.numerator**2*norm2:
            count+=1;depth=max(level,depth)
            continue
        if s-r>=b-a:
            mid=(r+s)//2
            if mid==r: raise ValueError((a,b,r,s))
            boxes.extend([(a,b,r,mid,level+1),(a,b,mid,s,level+1)])
        else:
            mid=(a+b)//2
            if mid==a:raise ValueError((a,b,r,s))
            boxes.extend([(a,mid,r,s,level+1),(mid,b,r,s,level+1)])
    row=dict(target=str(C),minimum_b="13/20",certified_boxes=count,excluded_boxes=outside,
             maximum_depth=depth,stoploss_mesh=T,gaussian_knot_mesh=Z)
    (Path(__file__).parent/'large_stoploss_receipt.json').write_text(json.dumps(row,indent=2)+'\n')
    print(row)
if __name__=='__main__':
    verify()
