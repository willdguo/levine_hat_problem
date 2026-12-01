from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import numpy as np,json
from pathlib import Path
from fractions import Fraction as F
from tape import data,certify
OUT=Path(__file__).resolve().parent
def run(all_choices=False):
    for a in ((2,12) if all_choices else range(1,16)):
        for choice in range(4):
            sc,v,t,A,B,labels,cell=data(a,choice);m=len(A)
            sol=linprog(B,A_ub=-csr_matrix(A),b_ub=np.zeros(m),A_eq=np.ones((1,len(B))),b_eq=[1],bounds=(0,None),method='highs',options={'threads':1})
            if sol.fun<-.0001:
                lam=np.rint(sol.x*2**23).astype(np.int64);mc=min(lam@A.T)
                if mc<0:lam[15:45]-=mc
            else:
                lo,hi=np.zeros(m),np.ones(m)*2
                for _ in range(32):
                    md=(lo+hi)/2;y=sc/32+md[:,None,None]*v;away=md[:,None]*t
                    score=np.maximum.reduce((np.ptp(y,axis=2),np.max(np.abs(y),axis=2)+away+1/16,2*away+1/16)).mean(axis=1)/2
                    good=score<=.4;lo=np.where(good,md,lo);hi=np.where(good,hi,md)
                if min(lo)==0:print(a,choice,'baseline above',flush=True);continue
                opt=linprog(B/160,A_ub=-csr_matrix(A),b_ub=-1/lo,bounds=(0,None),method='highs',options={'threads':1})
                print(a,choice,'dual',opt.fun,flush=True)
                if not opt.success or opt.fun>1-1e-7:continue
                lam=np.rint(opt.x*2**24).astype(np.int64)
            weights=list(map(int,lam));kind,upper=certify(a,choice,weights);assert upper<=F(2,5)
            r=dict(a=a,choice=choice,kind=kind,upper=str(upper),weights=weights);(OUT/(f'a{a}-choice{choice}.json' if all_choices else f'a{a}.json')).write_text(json.dumps(r)+'\n');print('PASS',a,choice,kind,upper,flush=True)
            if not all_choices:break
if __name__=='__main__':
    import sys;run('--all-choices' in sys.argv)
