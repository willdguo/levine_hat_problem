"""Match sharp projected-error upper bounds on literal raw charts with an indicated least exterior."""
import json
from fractions import Fraction as F
from math import lcm
from pathlib import Path
import numpy as np
from scipy import sparse
from scipy.optimize import linprog,OptimizeWarning
import warnings
from find import V,layout

def find(record,anchor,eta,price=0):
    pay,r=layout(record);n=len(r)
    mix=r>=0
    others=(np.arange(16)[None,:]!=r[:,None])&(np.arange(16)[None,:]!=(r^anchor)[:,None])&mix[:,None]
    lift=(np.arange(16)[None,:]==(r^anchor)[:,None])&mix[:,None]
    target=F(16,5)
    g=pay[:,:,anchor-1][:,:,None]-pay
    mat=np.concatenate([-pay[:,:,anchor-1:anchor],g],axis=2).reshape(-1,16).T
    eq=[sparse.kron(sparse.eye(n),np.ones((1,16)))]
    rhs=[1]*n
    if eta is not None:
        eq.append(sparse.csr_matrix(others.reshape(1,-1)));rhs.append(float(n*eta))
    obj=-(lift+float(price)*others).reshape(-1)
    with warnings.catch_warnings():
        warnings.simplefilter("ignore",OptimizeWarning)
        sol=linprog(obj,A_ub=sparse.csr_matrix(mat),b_ub=np.r_[-n*float(target),np.zeros(15)],A_eq=sparse.vstack(eq),b_eq=rhs,bounds=(0,None),method="highs-ds",options={"threads":1})
    if not sol.success:return None
    prob=[[ (j,F(float(z)).limit_denominator(1000000)) for j,z in enumerate(row) if z>1e-8] for row in sol.x.reshape(n,16)]
    den=lcm(*(w.denominator for row in prob for _,w in row));assert all(sum(w for _,w in row)==1 for row in prob)
    dec=[[(j,int(w*den)) for j,w in row] for row in prob]
    p=np.zeros((n,16),dtype=np.int64)
    for x,row in enumerate(dec):
        for j,w in row:p[x,j]=w
    E=[F(int(h),den*n) for h in (pay*p[:,:,None]).sum((0,1))]
    q=F(int((lift*p).sum()),den*n);wrong=F(int((others*p).sum()),den*n)
    assert E[anchor-1]==min(E)>=target and (eta is None or wrong==eta)
    return dict(record=record,anchor=anchor,eta=str(wrong),lifted=str(q),denominator=den,decoder=dec,exteriors=list(map(str,E)))

if __name__=="__main__":
    cases=[('old-minus.json',F(0),F(1,80)),('old-lift.json',F(1,160),F(3,160)),('wrong-lift.json',F(0),F(7,640))]
    out=[]
    for filename,eta,goal in cases:
        data=json.load(open(filename))
        found=False
        for cls in data['classes']:
            for case in cls['cases']:
                w=find(cls['record'],case['anchor'],eta)
                if w and F(w['lifted'])==goal:
                    out.append(w)
                    print(filename,cls['index'],case['anchor'],w['eta'],w['lifted'],flush=True)
                    found=True;break
            if found:break
    Path('sharp-witnesses.json').write_text(json.dumps(out,separators=(',',':'))+'\n')
