"""Shared exact construction of the newly available third-target native systems."""
from fractions import Fraction as F
from pathlib import Path
import sys
import model as m


def init():
    global density,tail,raw,budget,pair,oriented,unsigned,hashes,pair_hash,orientation_hashes
    sys.path.insert(0,str(m.HERE.parent/'stronger/rich'))
    import density_rows as density
    import tail_rows as tail
    import raw_rows as raw
    import budget_rows as budget
    import kernel_pair_charge as pair
    import oriented_rows as oriented
    sys.path[:0]=[str(m.CONT/'matched/third/experimental'),str(m.CONT/'matched')]
    import unsigned_pay as unsigned
    orientation_hashes={v.__name__:m.admin.sha(Path(v.__file__).read_bytes()) for v in (oriented,unsigned)}
    hashes={z.__name__:m.admin.sha(Path(z.__file__).read_bytes()) for z in (density,tail,raw,budget)}
    pair_hash=m.admin.sha(Path(pair.__file__).read_bytes());assert pair_hash=='63cc57494488c92c40a79724d60e24d04141f09b19fc1ebd3fbbec40d5ad8a43'

def make(i,l,r,p,q,mode,width,kind):
    assert kind in ('density','extended','pair','oriented')
    mat=m.system(i,l,r,p,q,'density',mode,width)
    if kind!='density':
        a,b=F(l,10000),F(r,10000);mat=tail.augment(mat,a,b,p,q,m.previous.lex_rows)
        mat=raw.augment(mat,mode,a,b,p,q,m.previous.lex_rows,m.previous.density_rows)
        mat=budget.augment(mat,m.context(l,r,mode,width)[3],a,b,m.T)
        if kind in ('pair','oriented'):mat=pair.augment(mat,mode,a,b,p,q)
        if kind=='oriented':
            mat=unsigned.augment(mat,mode,a,b,p,q,m.T)
            mat=oriented.augment(mat,mode,a,b,p,q,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows)
    return mat
