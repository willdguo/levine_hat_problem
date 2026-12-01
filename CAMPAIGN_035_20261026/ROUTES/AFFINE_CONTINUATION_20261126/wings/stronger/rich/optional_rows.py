"""Freeze optional comparisons separately from the delegated canonical model."""
from fractions import Fraction as F
from pathlib import Path
import density_rows,tail_rows,budget_rows,raw_rows


def digest(model):
    return {s.__name__:model.common.sha(Path(s.__file__).read_bytes()) for s in (density_rows,tail_rows,budget_rows,raw_rows)}


def augment(system,model,l,r,p,q,mode,width):
    m,n=F(l,10000),F(r,10000)
    system=density_rows.augment(system,m,n,p,q,model.lex_rows)
    system=tail_rows.augment(system,m,n,p,q,model.lex_rows)
    system=raw_rows.augment(system,mode,m,n,p,q,model.lex_rows,density_rows)
    return budget_rows.augment(system,model.context(l,r,mode,F(width))[3],m,n,model.T)
