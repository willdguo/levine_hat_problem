"""Diagnostic LP/MIP for one sharp orbit, with exact comparison geometry as in orbit_price."""
from fractions import Fraction as F
import argparse
import numpy as np
from scipy.optimize import linprog,milp,LinearConstraint,Bounds
from scipy.sparse import hstack,csr_matrix,vstack
from orbit_price import dual

def model(j,a,seconds):
    sc,v,t,A,b,plans=dual(j,a,F(2,5),linear_data=True);n=len(plans)
    # Add all constraints expressing the prescribed anchor as a smallest exterior.
    extra=A[:15]-A[a-1];ex_b=b[:15]-b[a-1]
    A=np.r_[A,extra];b=np.r_[b,ex_b]
    keep=(np.max(A,axis=1)>0)|(b<0)
    A,b=A[keep],b[keep];sa=csr_matrix(A)
    options={'threads':1}
    def sup(cost):
        z=linprog(-cost,A_ub=sa,b_ub=b,bounds=(0,None),method='highs',options=options)
        assert z.success,z.message
        return -z.fun
    cases=[]
    for y,s in enumerate(sc/32):
        curves=[]
        for i in range(5):
            for k in range(5):
                if i!=k:curves.append((s[i]-s[k],v[:,y,i]-v[:,y,k]))
            for sg in (-1,1):curves.append((sg*s[i]+1/16,sg*v[:,y,i]+t[:,y]))
        curves.append((1/16,2*t[:,y]))
        start=max(curves,key=lambda z:z[0]);eligible=[]
        for c,x in curves:
            dif=x-start[1]
            if c-start[0]+np.max(np.maximum(0,dif))*.0625< -1e-10:continue
            if c-start[0]+sup(dif)>=-1e-9:
                if not any(c==p and np.array_equal(x,q) for p,q in eligible):eligible.append((c,x))
        cases.append(eligible)
    print('remaining options',list(map(len,cases)),flush=True)
    dim=n+32+sum(len(h) for h in cases if len(h)>1);mat=[hstack((sa,csr_matrix((len(b),dim-n))))];rhs=list(b)
    integr=np.zeros(dim,int);lo=np.zeros(dim);hi=np.full(dim,np.inf);zstart=n+32
    for y,h in enumerate(cases):
        upper=max(c+sup(x) for c,x in h);hi[n+y]=upper
        if len(h)>1:
            k=len(h);integr[zstart:zstart+k]=1;hi[zstart:zstart+k]=1
            row=np.zeros(dim);row[zstart:zstart+k]=-1;mat.append(csr_matrix(row));rhs.append(-1)
        for k,(c,x) in enumerate(h):
            row=np.zeros(dim);row[:n]=-x;row[n+y]=1
            if len(h)>1:
                big=max(0,upper-c+sup(-x))+1e-10;row[zstart+k]=big;c+=big
            mat.append(csr_matrix(row));rhs.append(c)
        if len(h)>1:zstart+=len(h)
    assert zstart==dim
    cost=np.zeros(dim);cost[n:n+32]=-1/64
    z=milp(cost,integrality=integr,bounds=Bounds(lo,hi),constraints=LinearConstraint(vstack(mat),-np.inf,np.array(rhs)),options={'time_limit':seconds,'threads':1,'mip_rel_gap':1e-7})
    print('MIP',j,a,z.message,z.fun,getattr(z,'mip_dual_bound',None),'active',[(i,float(z.x[i])) for i in range(n) if z.x is not None and z.x[i]>1e-7],flush=True)
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('chart',type=int);p.add_argument('anchor',type=int);p.add_argument('--seconds',type=float,default=25);q=p.parse_args();model(q.chart,q.anchor,q.seconds)
