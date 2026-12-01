"""Search just the remaining western middle-density holes at signed 201/320."""
import argparse,fcntl,gzip,importlib.util,json,sys,time
from fractions import Fraction as F
from pathlib import Path
import model as m,west_selection as ws
OUT=m.HERE/'endgame'
SCOPE=(8650,8662,F(9,16),F(5,8))
def run(o):
    global OUT,SCOPE
    if o.second:
        assert o.coarsen
        OUT=m.HERE/'endgame-second';SCOPE=(8662,8675,F(9,16),F(5,8))
    if o.central:
        assert not o.second
        OUT=m.HERE/'endgame-central';SCOPE=(8700,8725,F(9,16),F(5,8))
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    m.initialize(o.work)
    import strengthen as sh,high_precision as hp
    sh.init()
    sys.path[:0]=[str(m.CONT/'matched/stronger'),str(m.CONT/'far/upper_delegated')]
    import pruned_discovery as pd
    import window_sweep as window
    extra=window.load('endgame_extra',m.CONT/'far/third_upper_delegated/extra_rows.py')
    for name in ('receipts','duals','misses'):(OUT/name).mkdir(parents=True,exist_ok=True)
    cache={}
    stages=[(0,40,0,64)] if o.coarsen else [(1,40,0,0),(2,40,3,256),(3,40,1,512),(4,40,1,1024),(5,36,1,2048)]
    if o.central and not o.coarsen:stages=[(1,40,13,128),(2,40,7,256),(3,40,3,512)]
    for stage,mode,grid,dens in stages:
        if not o.coarsen and stage<o.begin:continue
        defs=ws.load();holes=m.missing(*SCOPE,[ws.rect(h) for h,_,_ in defs.values()])
        if o.coarsen:holes=[SCOPE]
        print('STAGE',stage,[(l,r,str(p),str(q)) for l,r,p,q in holes],flush=True)
        for ll,rr,pp,qq in holes:
            nx=max(1,-(-(rr-ll)//grid)) if grid else 1
            ny=max(1,-(-(qq-pp)*dens//1)) if dens else 1
            for j in range(nx):
                l=ll+(rr-ll)*j//nx;r=ll+(rr-ll)*(j+1)//nx
                for k in range(ny):
                    p=pp+(qq-pp)*k/ny;q=pp+(qq-pp)*(k+1)/ny
                    key=m.admin.sha(m.admin.jsonbytes([l,r,str(p),str(q),mode,'1/250']))
                    if any((OUT/folder/(key+'.json')).exists() for folder in ['receipts','misses']):continue
                    a,b=F(l,10000),F(r,10000);width='1/250';print('START',time.strftime('%X'),l,r,p,q,mode,flush=True)
                    ctx=m.context(l,r,mode,width);parts=m.native.refined.rows_at(ctx,m.profiles[2],a,b,p,q,m.T)
                    s=m.native.refined.matrix(parts,a,b,p,q,m.T)
                    s=m.previous._rich_system(s,mode,a,b,p,q,m.base,m.np)
                    cnt,lex,dr=m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows
                    s=dr.augment(s,a,b,p,q,lex);s=sh.tail.augment(s,a,b,p,q,lex)
                    s=sh.raw.augment(s,mode,a,b,p,q,lex,dr);s=sh.budget.augment(s,ctx[3],a,b,m.T)
                    s=sh.pair.augment(s,mode,a,b,p,q);s=sh.unsigned.augment(s,mode,a,b,p,q,m.T)
                    s=sh.oriented.augment(s,mode,a,b,p,q,cnt,lex,dr)
                    s=extra.augment(s,'common-window',mode,a,b,p,q,m.T,cnt,lex,dr,sh.tail)
                    small,maps,stats=pd.prune(s,propagate=True,dominance=True)
                    print('PRUNED',stats['input'],stats['retained'],flush=True)
                    u,c,den,diag=hp.solve(small,cache,m.T,elastic=False);c=pd.lift(c,maps)
                    assert hp.price(s,c,den)==u
                    data=gzip.compress(m.admin.jsonbytes(c),mtime=0);dig=m.admin.sha(data)
                    m.admin.atomic(OUT/'duals'/(dig+'.json.gz'),data)
                    h=dict(l=l,r=r,p=str(p),q=str(q),direct_box=True,mode=mode,width=width,method='common-window',dual=dig,denominator=den,upper=str(u))
                    folder='receipts' if u<=m.T else 'misses';m.admin.atomic(OUT/folder/(key+'.json'),m.admin.jsonbytes(dict(target=str(m.T),candidate=h,diagnostics=diag)))
                    print(folder,time.strftime('%X'),u,float(u),diag,flush=True)
        defs=ws.load();holes=m.missing(*SCOPE,[ws.rect(h) for h,_,_ in defs.values()])
        if not holes:print('COMPLETE',flush=True);return
    print('REMAINING',holes,flush=True)
if __name__=='__main__':
    pa=argparse.ArgumentParser();pa.add_argument('--work',type=Path,required=True);pa.add_argument('--begin',type=int,default=1);pa.add_argument('--coarsen',action='store_true');pa.add_argument('--second',action='store_true');pa.add_argument('--central',action='store_true');o=pa.parse_args()
    with (m.HERE/'worker.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o)
