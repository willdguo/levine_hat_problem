"""One-worker exact replay and repair of the 35 assigned upper-wing parents."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import partial
import fcntl
import gzip
import json
from pathlib import Path
import sys
import warnings

HERE=Path(__file__).resolve().parent
RICH=HERE.parents[1]/"wings/stronger/rich"
sys.path.insert(0,str(RICH))
import model as M

ROSTER="b0afafa4b0af2a1a07b0a31ae2f39b1080597a058e51aec4839b3b67d4292207"
DATA=HERE/"leaves"
MISSES=HERE/"misses"


def fp(key,l,r,p,q,mode,width):
    ident=M.common.sha(M.common.jsonbytes([key,l,r,str(p),str(q),mode,str(width)]))
    return ident[:24]


def add_gap(table,row):
    table[row["key"]].append((row["l"],row["r"],F(row["p"]),F(row["q"]),"delegated",row.get("file"),row))


def setup(work):
    global initial,assigned,identity,search_sha
    M.setup(work)
    orig=(RICH/"central-delegated.json").read_bytes()
    assert M.common.sha(orig)==ROSTER
    assigned=json.loads(orig)["keys"]
    assert len(set(assigned))==len(assigned)==35 and all(M.bounds[k][0]>=8800 for k in assigned)
    identity=M.common.sha(M.common.jsonbytes(M.identity))
    search_sha=M.common.sha(Path(__file__).read_bytes())
    snap=HERE/"assignment_inputs.json"
    if not snap.exists():
        old=M.old_receipts();rich=M.rich_receipts()
        initial={}
        for k in assigned:
            prior=old[k]+rich[k]
            initial[k]=dict(rectangles=[[l,r,str(p),str(q),src,file] for l,r,p,q,src,file,_ in prior],
                            gaps=[[l,r,str(p),str(q)] for l,r,p,q in M.missing(*M.bounds[k],prior)])
        M.common.atomic(snap,M.common.jsonbytes(dict(roster=ROSTER,identity=identity,initial=initial)))
    snapshot=json.loads(snap.read_bytes())
    assert snapshot["roster"]==ROSTER and snapshot["identity"]==identity
    initial=snapshot["initial"]
    assert set(initial)==set(assigned)
    for k in assigned:
        prior=[(l,r,F(p),F(q),src,f) for l,r,p,q,src,f in initial[k]["rectangles"]]
        gaps=[[l,r,str(p),str(q)] for l,r,p,q in M.missing(*M.bounds[k],prior)]
        assert gaps==initial[k]["gaps"]


def receipt(k,l,r,p,q,mode,width,ub,cert):
    tag=fp(k,l,r,p,q,mode,width)
    if cert is not None:
        raw=gzip.compress(M.common.jsonbytes(cert),mtime=0)
        dual=DATA/(tag+".dual.json.gz");M.common.atomic(dual,raw)
        h=dict(dual=dual.name,dual_sha=M.common.sha(raw),sha256=M.common.sha(raw),method="rich")
    else:
        safe,method=M.analytic(l,p,q);assert safe==ub;h=dict(method=method)
    h.update(key=k,l=l,r=r,p=str(p),q=str(q),mode=mode,width=str(width),upper=str(ub),identity=identity,
             search=search_sha,assignment=ROSTER)
    M.common.atomic(DATA/(tag+".json"),M.common.jsonbytes(h))
    return h


def parse_rect(k,row):
    l,r,p,q=row["l"],row["r"],F(row["p"]),F(row["q"])
    L,R,P,Q=M.bounds[k];assert L<=l<r<=R and P<=p<q<=Q
    assert F(row["upper"])<=M.T and row["identity"]==identity and row["assignment"]==ROSTER
    if row["method"]=="rich":
        d=DATA/row["dual"];assert M.common.sha(d.read_bytes())==row["dual_sha"]
    else:assert row["method"] in ("thin","paid")
    return l,r,p,q


def warmize(cert,mat):
    link=[[i,z] for i,z in cert[1] if i<mat[0].shape[1]-1]
    cs=[[i,z] for i,z in cert[-1] if i<len(mat[4][1])]
    local=cert[2:-1] if len(cert)==len(mat[2])+3 else [[] for _ in mat[2]]
    return [[],link,*local,cs]


def load_success():
    out={k:[] for k in assigned}
    for f in DATA.glob("*.json"):
        row=json.loads(f.read_bytes());k=row["key"];assert k in out
        parse_rect(k,row);row["file"]=f.name;add_gap(out,row)
    return out


def update(available):
    gaps={}
    for k in assigned:
        old=[(l,r,F(p),F(q),src,f) for l,r,p,q,src,f in initial[k]["rectangles"]]
        todo=[[l,r,str(p),str(q)] for l,r,p,q in M.missing(*M.bounds[k],old+available[k])]
        if todo:gaps[k]=todo
    result=dict(identity=identity,assignment=ROSTER,covered=len(assigned)-len(gaps),parents=len(assigned),
                gaps=gaps)
    M.common.atomic(HERE/"progress.json",M.common.jsonbytes(result))
    return gaps


def solve(work,depth):
    setup(work)
    import scipy.optimize
    scipy.optimize.linprog=partial(scipy.optimize.linprog,options={"threads":1})
    warnings.filterwarnings("ignore",message="Unrecognized options detected.*threads")
    import fixed_prices,master_prices_frozen
    available=load_success()
    def checks(k,l,r,p,q,level):
        safe,_=M.analytic(l,p,q);om,ow=M.archive[k][0]
        if safe<=M.T:
            return receipt(k,l,r,p,q,om,ow,safe,None)
        for cutoff in (F(1,2)+4*(M.T-F(313,500)),F(17,4)-F(l,10000)-4*M.T):
            if p<cutoff<q:return [(l,r,p,cutoff),(l,r,cutoff,q)]
        mode,width=om,ow
        tag=fp(k,l,r,p,q,mode,width);failed=MISSES/(tag+".json")
        if not failed.exists():
            mat=M.make(k,l,r,p,q,mode,width)
            seeds=[M.archive[k][1][1]]
            for name in sorted(MISSES.glob("*.json")):
                v=json.loads(name.read_bytes())
                if v["key"]==k and "dual" in v and v["l"]<=l<r<=v["r"] and F(v["p"])<=p<q<=F(v["q"]):
                    seeds.append(json.loads(gzip.decompress((MISSES/v["dual"]).read_bytes())))
            near=[v for v in available[k] if v[-1].get("dual")]
            if near:
                x=min(near,key=lambda v:abs(v[0]+v[1]-l-r)/10000+float(abs(v[2]+v[3]-p-q)))[-1]
                seeds.append(json.loads(gzip.decompress((DATA/x["dual"]).read_bytes())))
            best=None
            def take(z,c):
                nonlocal best
                assert M.base.certify(mat,c)==z
                if best is None or z<best[0]:best=z,c
                return z<=M.T
            for seed in seeds[-3:]:
                try:
                    z=M.base.certify(mat,seed)
                    if take(z,seed):break
                except (IndexError,AssertionError):pass
                if mode!=25:
                    z,c,_=fixed_prices.search(mat,warmize(seed,mat),M.T)
                    if take(z,c):break
            if (best is None or best[0]>M.T) and mode!=25:
                if best is None:
                    z,c,_=fixed_prices.search(mat,warmize(seeds[0],mat),M.T);take(z,c)
                ci=len(mat[4][1]);free=list(range(max(0,ci-36)+3,ci,4))
                a=master_prices_frozen.search(mat,best[1],M.T,rounds=10,radius=.003,extra_cross_ids=free)
                if a is not None:take(a[0],a[1])
            if best is None or best[0]>M.T:
                c=M.base.discover(mat);take(M.base.certify(mat,c),c)
            z,c=best
            if z<=M.T:return receipt(k,l,r,p,q,mode,width,z,c)
            raw=gzip.compress(M.common.jsonbytes(c),mtime=0);f=failed.with_suffix(".dual.json.gz")
            M.common.atomic(f,raw)
            M.common.atomic(failed,M.common.jsonbytes(dict(key=k,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,
                upper=str(z),level=level,dual=f.name,dual_sha=M.common.sha(raw),identity=identity)))
        if level<depth:
            if level%2==1 and r-l>1:
                h=(l+r)//2;return [(l,h,p,q),(h,r,p,q)]
            h=(p+q)/2;return [(l,r,p,h),(l,r,h,q)]
        return None
    todo=update(available)
    worklist=[(k,l,r,F(p),F(q),0) for k,cells in todo.items() for l,r,p,q in cells]
    worklist.sort(key=lambda c:(M.archive[c[0]][0][0],c[1],c[3]))
    while worklist:
        nex=[]
        for k,l,r,p,q,level in worklist:
            if not M.missing(l,r,p,q,available[k]):continue
            result=checks(k,l,r,p,q,level)
            if isinstance(result,dict):
                result["file"]=fp(k,l,r,p,q,result["mode"],result["width"])+".json"
                add_gap(available,result)
                gaps=update(available);M.common.log("Delegated",35-len(gaps),"/35",k,l,r,p,q)
            elif result:
                step=level+1
                # Analytic threshold cuts are not refinement-depth limited.
                nex.extend((k,*cell,step) for cell in result)
        worklist=nex
    gaps=update(available)
    M.common.log("Terminal search",35-len(gaps),"/35",len(gaps),"unclosed parents")
    return not gaps


def fresh(work):
    setup(work);available=load_success();gaps=update(available)
    if gaps:raise RuntimeError(f"{len(gaps)} original parents retain uncovered area")
    top=F(0);hashes={}
    for k in sorted(assigned):
        for l,r,p,q,_,name,row in available[k]:
            if row["method"]=="rich":
                data=(DATA/row["dual"]).read_bytes();assert M.common.sha(data)==row["dual_sha"]
                u=M.base.certify(M.make(k,l,r,p,q,row["mode"],row["width"]),json.loads(gzip.decompress(data)))
            else:
                u,method=M.analytic(l,p,q);assert method==row["method"]
            assert u==F(row["upper"])<=M.T
            top=max(top,u);hashes[name]=M.common.sha((DATA/name).read_bytes())
    M.common.atomic(HERE/"verified.json",M.common.jsonbytes(dict(target=str(M.T),identity=identity,assignment=ROSTER,
        closed_parents=sorted(assigned),new_leaf_count=len(hashes),new_leaves=hashes,max_upper=str(top),
        inherited_geometry=M.common.sha((HERE/"assignment_inputs.json").read_bytes()))))
    M.common.log("Fresh verification",len(assigned),"parents,",len(hashes),"new leaves, max",top)


if __name__=="__main__":
    ap=argparse.ArgumentParser();ap.add_argument("--work",type=Path,required=True)
    ap.add_argument("--depth",type=int,default=5);ap.add_argument("--fresh",action="store_true")
    args=ap.parse_args();assert __debug__ and args.depth>=0
    with (HERE/"worker.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        if args.fresh:fresh(args.work)
        elif solve(args.work,args.depth):fresh(args.work)
