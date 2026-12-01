"""Exact evaluation of the same residual bound with a declared dyadic dual denominator.

Uses Python integer arithmetic and the archived checker. The global is restored
before returning; call only in the single-worker verifier, never concurrently.
"""
from contextlib import contextmanager


@contextmanager
def denominator(base,bits):
    if type(bits) is not int or not 22<=bits<=40:
        raise ValueError('Use a checked dyadic precision between 22 and 40 bits.')
    original=base.MULTIPLIER
    assert original==2**22
    base.MULTIPLIER=2**bits
    try:
        yield
    finally:
        base.MULTIPLIER=original


def price(base,system,certificate,bits):
    with denominator(base,bits):
        return base.certify(system,certificate)


def fractionally_rescale(certificate,old_bits,new_bits):
    if new_bits<old_bits:raise ValueError('Exact upscaling requires a finer grid.')
    factor=2**(new_bits-old_bits)
    return [[[index,value*factor] for index,value in part] for part in certificate]
