"""Cycle orbit support tests using the individual four-dimensional raw frequency losses."""
from itertools import product
from fractions import Fraction as F
from pathlib import Path
import subprocess
import numpy as np
from orbit import chart,X
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
PATH='research_checkpoints/levine_v2/exterior_refinements_20261128/sources_by_packet/Levine_exterior_bound_v1/experiments/cycle_loss.py'

def compute(which,a,h,return_data=False):
    ns={};exec(subprocess.check_output(['git','show',PIN+':'+PATH]),ns)
    order,labels,ties,normals,edges=ns['CHARTS'][which];cells,V=chart(ties)
    Y=np.array(X); scores=Y@np.array(V).T
    # Geometry of actual full frequencies in the given anchor split.
    mapbin={r:[] for r in range(16)};groups={}
    for i,r in enumerate(labels):
        mapbin[r].append((i,1));mapbin[r^a].append((i,-1));groups.setdefault(min(r,r^a),[]).append(i)
    inside=[g for g in groups.values() if len(g)==2]
    all_wts=np.array([[(n&v).bit_count()%2 for v in range(1,16)] for n in range(1,16)])
    detailed={};baseline=np.zeros(15,dtype=int)
    loss={};wts=np.array([sum((n&v).bit_count()%2 for n in normals) for v in range(1,16)])
    chars=np.array([[(-1)**((r&v).bit_count()%2) for v in range(1,16)] for r in range(16)])
    for x,i in cells.items():
        original=[0]*5
        for j,z in zip(order,x):original[j]=z
        z=chars@(wts*np.array([(original[j]-original[k])//2 for j,k in edges]))
        assert z.max()==z[labels[i]];loss[x]=z.max()-z
        exact=(all_wts*np.array([(original[j]-original[k])//2 for j,k in edges]))@chars.T
        detailed[x]=exact[:,[labels[i]]]-exact;baseline+=exact[:,labels[i]]
    plans=[]
    def move(x,b,sg):
        err=sg*(Y[:,b] if b<5 else 1)-Y[:,cells[x]]
        return err[:,None]*np.array(x),np.abs(err)
    for x,i in cells.items():
        for r in range(16):
            if r==labels[i]:continue
            moves=mapbin[r] or [(5,1),(5,-1)]
            for b,sg in moves:
                # For a wrong sign on its own shared cell the paired moves below
                # separately price the correct words reassigned on the lighter side.
                v,t=move(x,b,sg)
                plans.append((int(loss[x][r]),v,t,(x,r,b,sg)))
                if b==i and sg==-1 and r in labels:
                    other=labels.index(r)
                    for z,k in cells.items():
                        if k!=other:continue
                        u,t2=move(z,b,sg)
                        plans.append((int(loss[x][r]),v+u,t+t2,(x,r,b,sg,z)))
    if return_data:return scores,plans,detailed,baseline
    worst=F(0);info=None
    for cost,v,t,op in plans:
        mass=5*h/cost;den=mass.denominator*32
        v1=scores*mass.denominator+32*mass.numerator*v;t1=32*mass.numerator*t
        z=np.maximum.reduce((np.ptp(v1,axis=1),np.max(np.abs(v1),axis=1)+t1+den//16,2*t1+den//16))
        price=F(int(z.sum()),64*den)
        if price>worst:worst=price;info=(cost,op)
    return worst,info
if __name__=='__main__':
    for h in (F(1,50),F(1,20)):
        for chartno in (0,1):
            results=[(compute(chartno,a,h),a) for a in range(1,16)]
            print(h,chartno,max(results),flush=True)
