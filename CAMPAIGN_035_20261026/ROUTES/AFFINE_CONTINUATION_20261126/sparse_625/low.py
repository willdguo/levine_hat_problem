"""Replay the full-price sparse-low comparison on a requested low-M interval."""
import argparse
from fractions import Fraction as F
from pathlib import Path
import hashlib
import json
import os
import pickle
import sys

for var in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS'):
    os.environ[var]='1'
sys.dont_write_bytecode=True
ap=argparse.ArgumentParser(description=__doc__)
ap.add_argument('experiments',type=Path)
ap.add_argument('left',type=F); ap.add_argument('right',type=F)
ap.add_argument('--fixed-cache',type=Path)
args=ap.parse_args()
sys.path.insert(0,str(args.experiments.resolve()))
import numpy as np
import r28_flat_sparse_low as old
import r26_flat_line_verify as line
from r26_flat_combined_verify import LOCAL
assert __debug__ and F(7,10)<=args.left<=args.right<=F(3,4)
if args.fixed_cache:
    outside=pickle.loads(args.fixed_cache.read_bytes()).source.old.outside
else:
    outside=line.local_profiles(LOCAL,F(47,5),29650,True)
D=old.GRID
S=old.SCALE
tables=[]
for j in range(3):
    rows=-outside[j,F(1)]
    rows[:,:,0]+=(4-j)*S
    rows[:,:,1]+=(3*j-4)*(S//2)
    tables.append(rows)
def ceilq(x):
    return -(-x.numerator//x.denominator)
n=ceilq(args.right*D)
todo=[(int(args.left*D),n,0,ceilq(F(3*n,2)-F(7*D,8)))]
passed=0
while todo:
    m,n,a,b=todo.pop()
    if 2*a>3*n-7*D//4:
        passed+=1;continue
    upper=[]
    for rows in tables:
        assert (D+n+b)*int(np.abs(rows).max())<2**62
        v=D*rows[:,:,0]+np.maximum(m*rows[:,:,1],n*rows[:,:,1])+np.maximum(a*rows[:,:,2],b*rows[:,:,2])
        upper.append(F(int(v.min(axis=1).max()),4*D*S))
    x,y,z=upper
    if max(x,y,(3*x+5*z)/8,(3*y+z)/4)<=F(5,8):
        passed+=1;continue
    if max(n-m,b-a)<=1:
        print('UNRESOLVED',m,n,a,b,'grid',D,'scores',list(map(str,upper)),'earlier leaves',passed)
        sys.exit(1)
    if b-a>1 and (n-m<=1 or b-a>3*(n-m)):
        c=(b+a)//2;todo.extend(((m,n,c,b),(m,n,a,c)))
    else:
        c=(m+n)//2;todo.extend(((c,n,a,b),(m,c,a,b)))
print(json.dumps(dict(pin='51b697fce5d26401c8dc0ab347434a75cc94a484',target='5/8',
    source_archive=hashlib.sha256(LOCAL.read_bytes()).hexdigest(),low=str(args.left),
    high=str(args.right),leaves=passed,profiles='cached' if args.fixed_cache else 'fresh')))
