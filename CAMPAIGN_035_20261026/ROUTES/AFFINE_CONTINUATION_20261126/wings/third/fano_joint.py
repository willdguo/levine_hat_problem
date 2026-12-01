"""Full joint native/Fano LP on closed minimizing-line parameter branches."""
import argparse,fcntl,gzip,hashlib,importlib.util,json,os,pickle,sys,time
from fractions import Fraction as F
from math import ceil,floor
from pathlib import Path
import model as m
import fano_aux, fano_common

PILOT=m.CONT/'dual_search/fano';CENTRAL=m.CONT/'matched/third/fano';FIXHASH='170567331a989d98b271dd914e96175ace13c25e0e79b3c247cb2cfde803539a'

def prepare(work,cache):
    m.initialize(work)
    sys.path[:0]=[str(PILOT),str(CENTRAL),str(m.CONT/'matched/third/experimental'),str(m.HERE.parent/'stronger/rich')]
    global pilot,fa,pr,ga,gr,rooted,transfer,line,fx,src,full,common_local
    import central_fano as pilot
    import oracle as fa
    import projection as pr
    import graph_adapter as ga
    import graph_rows as gr
    import common_local
    import r29_flat_fixed_difference as fx
    import r29_maximum_line_hyperplanes as line
    import r27_dense_sparse_transfer as transfer
    from r29_rooted_fano_deficits import rooted_rows as rooted
    import r27_sparse_marked_line as marked
    import full_basis as full
    if cache is None:src=fx.Profiles(source=marked.Profiles())
    else:
        buf=cache.read_bytes();assert m.admin.sha(buf)==FIXHASH;src=pickle.loads(buf)


def graph_rows(system,mode,intervals,a,m0):
    if mode in (40,41):return ga.augment(system,a,m0,mode,intervals)
    if mode==25:return system
    assert mode==36 and intervals.component_charge and intervals.pair_graphs==30 and not getattr(intervals,'superhigh',False)
    blocks=system[2];width=blocks[0].shape[1];prefix=width-5
    checks=ga.normalization_rows(prefix,30,m0);padded=m.np.pad(checks,((0,0),(0,5)));required={r.tobytes() for r in padded}
    for block in blocks:assert required<={row.tobytes() for row in block}
    stub=(system[0],system[1],[checks],*system[3:]);app=gr.augment(stub,F(a),m0,30)[2][0][len(checks):];assert len(app)==27
    rows=m.np.pad(app,((0,0),(0,5)));return (*system[:2],[m.np.vstack((z,rows)) for z in blocks],*system[3:])


def coupled_rows(m0,n0,p,q,M,N,w,v,a,b,high,ul,ur):
    D,W=fx.D,fx.W;old=src.source.old;fan=old.fano(M,N)
    rr,bb=transfer.comparisons(M,N,a,b,w,v,fan,old.exterior(M,N,a,b),high_only=True,target=m.T)
    if high:
        rr.append([0]*5+[-1]*4+[0]*14);bb.append(-7*F(w,W)*high)
    rooted(rr,bb,p,q,F(a,D))
    bank=dict(src.bounds(M,N,a,b,ul,ur));simple=src.source.bounds(M,N,a,b,ul,ur)[17]
    bank.update({(j,F(1),t):s for (j,t),s in simple.items()})
    return fa.inputs(rr,bb,bank,p,q,m0,n0,F(a,D),F(ul,D),F(ur,D))


def run(o):
    prepare(o.work,o.fixed_cache if o.action=='solve' else None)
    i=o.index;prior=m.leaves[i];ll,rr,pp,qq=m.rect(prior);l,r=(o.m or (ll,rr));p,q=(o.p or (pp,qq));assert ll<=l<r<=rr and pp<=p<q<=qq
    mode,width=m.parameters(prior)
    if o.upgrade:mode,width=36,'1/250'
    M,N=floor(F(l,10000)*fx.D),ceil(F(r,10000)*fx.D)
    w,v=floor(p*fx.W/2),ceil(q*fx.W/2);m0,n0=F(l,10000),F(r,10000)
    assert transfer.joint.previous.high_only_available(F(M,fx.D),m.T)
    top,plan=pilot.branch_plan(M,N,w,v,m.T,fx.D,fx.W,o.parts,o.u_parts,line.maximum_deficit)
    codehash={Path(mod.__file__).name:m.admin.sha(Path(mod.__file__).read_bytes()) for mod in (fa,pr,ga,gr,pilot,fano_aux,fano_common,common_local)}
    identity=dict(pin=m.PIN,old_selection=m.SELECT,profile=m.PROFILE,target=str(m.T),signed_upper=str(m.OLD),index=i,key=prior['key'],mode=mode,width=width,l=l,r=r,p=str(p),q=str(q),fixed_grid=[M,N,w,v,fx.D,fx.W],A_top=top,parts=o.parts,u_parts=o.u_parts,localized=o.localize,code=codehash,driver=m.admin.sha(Path(__file__).read_bytes()))
    idh=m.admin.sha(m.admin.jsonbytes(identity));out=m.HERE/'fano'/idh[:20];out.mkdir(parents=True,exist_ok=True);conf=out/'inputs.json'
    if conf.exists():assert json.loads(conf.read_bytes())==identity
    else:m.admin.atomic(conf,m.admin.jsonbytes(identity))
    canonical=m.system(i,l,r,p,q,'density',mode,width);ctx=m.context(l,r,mode,width);basecache={};res=[]
    for a,b,high,bottom,ubands in plan:
        basic=pr.append_global(graph_rows(canonical,mode,ctx[3],F(a,fx.D),m0),pr.pair_rows(F(a,fx.D)))
        for u,v1 in ubands:
            tag=f'{a}-{b}-{u}-{v1}';stored=out/(tag+'.json');rows=coupled_rows(m0,n0,p,q,M,N,w,v,a,b,high,u,v1)
            system=fano_aux.augment(basic,rows,m0,n0)
            if o.localize:system=fano_common.augment(system,rows,m0,n0,m.T,m.OLD,common_local,fano_aux)
            if o.action=='solve' and not stored.exists():
                ts=time.monotonic();ub,cert,info=full.discover(system,basecache);assert m.base.certify(system,cert)==ub
                db=gzip.compress(m.admin.jsonbytes(cert),mtime=0);df=out/(tag+'.dual.json.gz');m.admin.atomic(df,db)
                val=dict(A=[a,b],U=[u,v1],high_floor=str(high),upper=str(ub),passed=ub<=m.T,dual=df.name,dual_sha=m.admin.sha(db),identity=idh)
                m.admin.atomic(stored,m.admin.jsonbytes(val));print(time.strftime('%H:%M:%S'),tag,ub,info,round(time.monotonic()-ts,2),flush=True)
            certrec=json.loads(stored.read_bytes());assert certrec['identity']==idh and certrec['A']==[a,b] and certrec['U']==[u,v1] and F(certrec['high_floor'])==high
            data=(out/certrec['dual']).read_bytes();assert m.admin.sha(data)==certrec['dual_sha']
            ub=m.base.certify(system,json.loads(gzip.decompress(data)));assert ub==F(certrec['upper']);res.append([tag,str(ub),m.admin.sha(stored.read_bytes())])
    passed=all(F(z[1])<=m.T for z in res)
    record=dict(inputs=idh,branches=res,passed=passed,signed_upper=str(max([m.T,*[F(z[1]) for z in res]])),source_rebuilt=o.fixed_cache is None or o.action!='solve')
    m.admin.atomic(out/('verified.json' if o.action=='verify' else 'result.json'),m.admin.jsonbytes(record));print(out.name,len(res),record['signed_upper'],passed,flush=True)

if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('action',choices=['solve','verify']);ap.add_argument('--index',type=int,required=True);ap.add_argument('--work',type=Path,required=True);ap.add_argument('--m',type=int,nargs=2);ap.add_argument('--p',type=F,nargs=2);ap.add_argument('--parts',type=int,default=1);ap.add_argument('--u-parts',type=int,default=1);ap.add_argument('--localize',action='store_true');ap.add_argument('--upgrade',action='store_true');ap.add_argument('--fixed-cache',type=Path);o=ap.parse_args();assert min(o.parts,o.u_parts)>0
    with (m.HERE/'worker.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o)
