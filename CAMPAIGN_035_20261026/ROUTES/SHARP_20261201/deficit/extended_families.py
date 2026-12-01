from fractions import Fraction as F
def verify(l):
    M=F(13,4);d=M-l
    e=3*d/4;k=13*d/32
    assert F(1,2)-2*e>M/8 and 2*e<F(1,8)
    assert F(1,4)-e>23*k and 7*k<F(1,16)
    assert F(3,8)+F(13,32)/16<l/8
    E=5*d/4;K=2*d/3;d0=F(1,8)-F(13,512);z=d0-2*d
    assert 2*E<min(F(3,32),F(2,32))
    assert F(3,16)-E>10*K
    assert 2*F(1,1024)<F(1,32)
    assert E+5*(5*d/18)<z
    assert E+2*K<z
    assert d0-d-E-F(7,2)*K>d/8
    return dict(cut=str(l),triangle=str(l+d/128),cycle=str(l+3*d/128))
if __name__=='__main__':
    for l in (F(1447,448)-F(1,2400), F(155,48)):
        print(verify(l))
