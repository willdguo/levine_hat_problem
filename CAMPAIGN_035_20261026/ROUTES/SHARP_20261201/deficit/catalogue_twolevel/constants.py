"""Elementary triangle and cycle arithmetic for the two new cutoffs."""
from fractions import Fraction as F
L=F(1447,448)
for l in (L-F(1,2400),F(155,48)):
    x=F(13,4)-l
    e,kappa=3*x/4,13*x/32
    assert 2*e<F(1,8) and e+23*kappa<F(1,4) and 7*kappa<F(1,16) and 3+F(13,64)<l
    assert l+x/128<L
    E,K=5*x/4,2*x/3
    d0=F(1,8)-F(13,512);z=d0-2*x
    assert 2*E<F(1,16) and F(3,16)-E>11*K
    assert l+2*x/2048<L and l+x/64<L
    assert E+25*x/18<z and E+2*K<z
    assert d0-x-(E+3*K)>x/8
    if l!=F(155,48):
        assert d0-x-(E+15*K/4)>x/16 and l+5*x/256<L
    else:assert d0-x-(E+7*K/2)>x/16 and l+3*x/128<L-(L-l)/4
print('triangle and cycle bounds passed')
