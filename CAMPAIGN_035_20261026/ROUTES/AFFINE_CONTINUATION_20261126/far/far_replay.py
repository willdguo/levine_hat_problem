"""Run from any directory; argument is path to packaged experiments directory."""
import gzip
import json
import sys
from fractions import Fraction as F
from pathlib import Path
sys.path.insert(0, str(Path(sys.argv[1]).resolve()))
import r26_adaptive_dense as replay
import r26_conditional_verify as base
import r26_dense_asymmetric as asymmetric
import r28_signed_farwing as far

target=F(1257,2000)-F(1,10**int(sys.argv[2]))
print("target",target,flush=True)
raw,marks=base.global_lp.setup()
profiles=(raw, marks, base.outer.profiles(), base.conditional.profiles(extended=True), asymmetric.profiles())
print("profiles ready",flush=True)
records=json.loads(gzip.decompress(far.DENSE.read_bytes()))
run=lambda records, first, last, check: replay.run(*profiles,False,records,first,last,limit=target,premise=target,check_geometry=check)
count,bound=run(records,9120,9440,True)
assert count==276 and bound<=target
print('original cover',count,bound,flush=True)
densities=[F(1,2),F(9,16),F(5,8),F(11,16),F(3,4),F(13,16)]
extended={f'9420/9441/{p}/{q}':records[f'9420/9440/{p}/{q}'] for p,q in zip(densities,densities[1:])}
count,bound=run(extended,None,None,False)
assert count==5 and bound<=target
assert (1-F(9420,20000)+F(5,8)+(1-F(13,16))/2)/2 < F(5,8)
assert far.upper(F(9441,10000))<=target
print('extended cover',count,bound,'analytic',far.upper(F(9441,10000)),flush=True)
