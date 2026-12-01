"""Bounded physical conditional losses when at most two exterior leaves are known."""
from fractions import Fraction as F
from itertools import combinations
import numpy as np
from book_triples import EX,loss_table
errors=np.minimum(loss_table(),4).astype(np.int64)
rates={}
for k in range(5):
    vals=set()
    for cols in combinations(EX,k):
        keep={0,1,3,5,7}|set(cols)
        words=np.arange(512);tags=words & sum(1<<j for j in keep)
        total=sum(int(errors[tags==tag].sum(axis=0).min()) for tag in set(tags.tolist()))
        vals.add(F(total,512))
    rates[k]=min(vals)
assert rates[2]==F(7,64) and min(rates[k] for k in (0,1,2))==F(7,64)
C=F(727,224);ell=F(16,5)
raw=(C-ell)*F(7,4);diff=(rates[2]-raw)/4
assert diff==F(19,2560)
# Pinsker in the direction true distribution versus the conditionally
# independent product, applied just to a single Bernoulli loss tester.
a=raw/4;b=rates[2]/4
# log inequality: d''(p||b)/dp²=1/(p(1-p))>=1/b on [a,b].
information=diff**2/(2*b)
assert information==F(361,358400)
# ln 8 < 21/10. Subsequent steps expose at most four new labels each.
steps=int(F(21,10)/information)
print(dict(averaged_loss_rates={k:str(q) for k,q in rates.items()},cut=str(ell),actual_budget=str(raw),information_per_step=str(information),max_steps=steps,max_labels=4*steps))
