"""Exact arithmetic in the price-interval proof, after the published classifications."""

from fractions import Fraction as Q


def main():
    price = Q(1, 8)
    deficit = Q(1, 2**16)
    assert 16 * (Q(1, 2**21) + Q(1, 2**21)) == deficit
    assert 48 < 64 and Q(64, 2**48) == Q(1, 2**42)
    assert Q(1, 2**14) > deficit
    seven = Q(25, 8)
    assert seven - 7*price == Q(9, 4)
    assert Q(3, 8)*5 < Q(9, 4)-deficit
    assert Q(9, 4)-9*deficit > max(Q(33, 16), Q(17, 8), Q(207, 64)-1, Q(784, 256)-1)
    assert Q(1, 16)+2*(deficit/2+36*deficit) < Q(7, 64)
    lam = 17*deficit
    error = deficit+Q(9, 2)*lam
    translated = deficit+16*error
    assert error == Q(155, 2)*deficit < Q(1, 16)
    assert translated == 1241*deficit and 2*translated < Q(1, 16)
    assert Q(1, 16)+2*(error+translated) == Q(1, 16)+2637*deficit < Q(7, 64)
    for s in (Q(7,64), price):
        child = Q(3,4)*(Q(1,2)-4*s)
        value = Q(3,4)*(Q(1,2)-s)+child/16
        assert value == Q(9,32)+Q(15,16)*(price-s)
    print("Verified the coset cutoff, seven-position separation, split errors, and both price endpoints.")
    print("The unrestricted interval has slope -15/16 on its stated left neighborhood.")


if __name__ == "__main__":
    main()
