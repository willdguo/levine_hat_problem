"""Extend the exact ten signed marks and clipped four-high cap above M=19/20."""
from fractions import Fraction as F
from functools import lru_cache
import r26_dense_conditional as conditional
import r26_dense_four_wide as four
import r26_dense_signed_wide as signed

START,END=F(19,20),F(239,250)


@lru_cache(None)
def verify():
    signed.verify(START,END)
    four.verify(START,END)
    assert signed.CAP<=conditional.SIGNED_CAP
    return four.CAP


def certified_data(data):
    cap=verify()
    extended=conditional.ConditionalProfiles(data)
    extended.lower=START
    extended.upper=END
    return extended,cap


@lru_cache(None)
def tight_cap():
    verify()
    cap=F(301,480)
    four.verify(START,END,cap=cap)
    return cap


def tight_data(data):
    extended,_=certified_data(data)
    return extended,tight_cap()


@lru_cache(None)
def signed_upper():
    import r27_highwing_price as priced
    priced.verify()
    local=max(verify(),signed.CAP,priced.CAP)
    assert max(1-x/2+F(1,8)*(3*x/2-1) for x in (START,END))<=local
    du=F(3,4)-START/8
    rate=4*priced.PRICE
    upper=(local+rate*du)/(1+rate)
    assert upper==F(1513,2400)<F(1261,2000)
    return upper


def grid_covered(l,r,p,q):
    return (0<=p<=q<=1 and START<=F(l,10000)<=F(r,10000)<=END
            and signed_upper()<=F(1261,2000))


if __name__=='__main__':
    print('Certified signed bound',signed_upper(),'on',START,END)
