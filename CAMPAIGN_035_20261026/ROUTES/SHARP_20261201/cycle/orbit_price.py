from fractions import Fraction as F
import numpy as np

from orbit import X,chart
from weighted import compute,PIN,PATH
import subprocess

def dual(j,anchor,target,proof=None,linear_data=False,max_anchor=False):
    H=F(13,4)-8*target;Y=np.array(X)
    sc,plans,ds,bs=compute(j,anchor,H,True)
    xs=list(chart(((2,4),(4,4))[j])[0]);n=len(plans)
    # With inverse scale D, require that the positive-part envelope of the
    # two winning signs stays below target on each individual budget ray.
    v=np.asarray([r[1] for r in plans]);t=np.asarray([r[2] for r in plans]);base=sc/32
    def score(mass):
        mat=base+mass[:,None,None]*v
        tails=mass[:,None]*t
        return np.maximum.reduce((np.ptp(mat,axis=2),np.max(np.abs(mat),axis=2)+tails+1/16,2*tails+1/16)).mean(axis=1)/2
    if not isinstance(proof,dict) and not linear_data:
        low,high=np.zeros(n),np.ones(n)*2
        for _ in range(32):
            mid=(low+high)/2;l=score(mid)<=float(target)
            low=np.where(l,mid,low);high=np.where(l,high,mid)
    # The 15 selected directed arrows are genuine extremal head pairs.
    ns={};exec(subprocess.check_output(['git','show',PIN+':'+PATH]),ns)
    order,labels,ties,normals,edges=ns['CHARTS'][j]
    ch=np.array([[(-1)**((r&vv).bit_count()%2) for vv in range(1,16)] for r in range(16)])
    support={}
    for x,k in chart(ties)[0].items():
        orig=np.zeros(5,dtype=int);orig[list(order)]=x
        support[x]=np.array([u*(orig[i]-orig[z]) if side==0 else u*(orig[z]-orig[jj]) for r_i,(i,jj) in enumerate(edges) for side in (0,1) for z in range(5) for u in [1]])
    signs=lambda r:np.repeat(ch[r],10)
    tie_rhs=sum(support[x]*signs(labels[k]) for x,k in chart(ties)[0].items())
    assert min(tie_rhs)>=0
    md=np.zeros((n,195),dtype=np.int64)
    for k,(_,_,_,op) in enumerate(plans):
        x,r,*rest=op;md[k,:15]=ds[x][:,r];md[k,15+xs.index(x)]=1
        cell=chart(ties)[0][x];md[k,45:]=support[x]*(signs(labels[cell])-signs(r))
        if len(op)==5:md[k,15+xs.index(op[4])]=1
    obj=np.r_[bs/32-8*float(target),[1/32]*30,tie_rhs/32]
    if max_anchor:
        md=np.column_stack((md,md[:,:15]-md[:,[anchor-1]]))
        obj=np.r_[obj,obj[:15]-obj[anchor-1]]
    if linear_data:return sc,v,t,md.T,obj,plans
    if not isinstance(proof,dict):
        from scipy.optimize import linprog
        rhs=np.where(score(np.ones(n)*2)>float(target),1/low,0)
        sol=linprog(obj,A_ub=-md,b_ub=-rhs,bounds=(0,None),method='highs')
    if proof is not None:
        if isinstance(proof,dict):lam=np.asarray(proof['weights'],dtype=np.int64)
        else:
            if not sol.success or sol.fun>1-1e-7:return None
            lam=np.rint(np.maximum(sol.x,0)*(2**24)).astype(np.int64)
        assert np.min(lam)>=0 and len(lam)==md.shape[1]
        # All native costs and capacities on the 1/160 mesh are exact integers.
        assert np.max(np.abs(md-np.rint(md)))==0
        assert target==F(2,5)
        budgets=np.r_[5*bs-512,[5]*30,5*tie_rhs].astype(np.int64)
        if max_anchor:budgets=np.r_[budgets,budgets[:15]-budgets[anchor-1]]
        pay=int(budgets@lam);costs=md.astype(np.int64)@lam
        assert pay>0 and min(costs)>0
        worst=F(0)
        for entry,(_,vec,t,op) in zip(costs,plans):
            mass=F(pay,160*int(entry));D=mass.denominator;N=mass.numerator
            mat=sc*D+32*N*vec;away=32*N*t
            bounds=np.maximum.reduce((np.ptp(mat,axis=1),np.max(np.abs(mat),axis=1)+away+2*D,2*away+2*D))
            upper=F(int(np.sum(bounds)),2048*D)
            worst=max(worst,upper)
        assert worst<=target
        return dict(chart=j,anchor=anchor,target=str(target),max_ray=str(worst),weights=list(map(int,lam)))
    return sol.fun if sol.success else sol.message
if __name__=='__main__':
    for j in range(2):
        for a in range(1,16):print(j,a,dual(j,a,F(2,5)),flush=True)
