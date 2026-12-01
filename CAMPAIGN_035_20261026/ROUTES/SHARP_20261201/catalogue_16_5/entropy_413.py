"""Integer and rational endpoints of the truncated-binomial entropy comparison."""
from fractions import Fraction as F
d=F(3,128)
ell=F(13,4)-d
k=F(13,32)*d
D=F(5,64)
assert ell==F(413,128) and ell-3-F(13,64)==d
assert F(155,48)-ell==F(1,384) and F(3,4)*(F(155,48)-ell)<F(13,32)*(F(13,4)-F(155,48))
assert 65**44<2*64**44 and 33**22<2*32**22
assert F(45,13)**5<2**9 and F(1097,169)**4<2**11
assert F(32,5)*k+F(3,176)<D
for b,j,K,a,q in [(F(1,2),2,64,F(1,44),F(11,4)),(F(1),1,32,F(1,22),F(9,5))]:
    z=F(3,4)/(K*b*k)
    assert z==F(32,13)
    print(j,(D-b*k)*(1-a)-(K.bit_length()-1)*k-b*k*q)
    assert (D-b*k)*(1-a)>(K.bit_length()-1)*k+b*k*q
assert (1+ell/8)/4==F(1437,4096)
print("All three entropy regimes pass at ell=413/128.")
