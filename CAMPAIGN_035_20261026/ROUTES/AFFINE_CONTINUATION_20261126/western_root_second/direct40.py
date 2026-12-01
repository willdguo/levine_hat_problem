"""Use the pinned ordinary-superhigh mode directly on the missing rectangle."""
from fractions import Fraction as F
import gzip
import json
from pathlib import Path
import sys
import time


HERE=Path(__file__).resolve().parent
ROUTE=HERE.parent
DOMAIN=(8662,8675,F(9,16),F(5,8))


def run(args, driver, *, folder=HERE, domain=DOMAIN, stages=None):
    m=driver.model
    sh=driver.strengthen
    m.initialize(args.work)
    sh.init()
    sys.path.insert(0,str(ROUTE/"far/upper_delegated"))
    from scipy.optimize._highspy._core import _Highs
    _Highs.resetGlobalScheduler(True)
    import pruned_discovery
    hp=driver.high_precision
    out=folder/"direct40"
    for subdir in ("receipts","duals","misses"):
        (out/subdir).mkdir(parents=True,exist_ok=True)
    known=driver.load_rows("receipts")
    known.extend(json.loads(f.read_bytes()) for f in sorted((out/"receipts").glob("*.json")))
    cache={}
    neighbors=[]
    for source in (ROUTE/"wings/third/endgame",ROUTE/"wings/third/endgame-second",out):
        for f in sorted((source/"receipts").glob("*.json")):
            rec=json.loads(f.read_bytes())
            h=rec.get("candidate",rec)
            if h["mode"]!=40:continue
            path=(source/"duals"/(h["dual"]+".json.gz") if "candidate" in rec
                  else out/h["dual"])
            if path.is_file():
                neighbors.append((driver.geometry(h),path,h.get("dual_sha",h["dual"]),h["denominator"]))
    if stages is None:
        stages=((0,64),(5,128),(3,256),(2,512),(1,1024))
    for grid,dens in stages:
        missing=m.missing(*domain,[driver.geometry(h) for h in known])
        print("DIRECT STAGE",grid,dens,missing,flush=True)
        if not missing:break
        for ll,rr,pp,qq in missing:
            nx=max(1,(rr-ll+grid-1)//grid) if grid else 1
            ny=max(1,-(-(qq-pp)*dens//1))
            for ix in range(nx):
                l=ll+(rr-ll)*ix//nx;r=ll+(rr-ll)*(ix+1)//nx
                for iy in range(ny):
                    p=pp+(qq-pp)*iy/ny;q=pp+(qq-pp)*(iy+1)/ny
                    sig=driver.key(-1,(l,r,p,q),"direct-40")
                    if (out/"misses"/(sig+".json")).exists():continue
                    a,b=F(l,10000),F(r,10000);width="1/250";mode=40
                    assert F(3,4)<=a<=b<=F(4393,5000) and F(1,2)<=p<=q<=1
                    start=time.monotonic()
                    ctx=m.context(l,r,mode,width);parts=m.native.refined.rows_at(ctx,m.profiles[2],a,b,p,q,m.T)
                    system=m.native.refined.matrix(parts,a,b,p,q,m.T)
                    system=m.previous._rich_system(system,mode,a,b,p,q,m.base,m.np)
                    cnt,lex,dr=m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows
                    system=dr.augment(system,a,b,p,q,lex)
                    system=sh.tail.augment(system,a,b,p,q,lex)
                    system=sh.raw.augment(system,mode,a,b,p,q,lex,dr)
                    system=sh.budget.augment(system,ctx[3],a,b,m.T)
                    system=sh.pair.augment(system,mode,a,b,p,q)
                    system=sh.unsigned.augment(system,mode,a,b,p,q,m.T)
                    system=sh.oriented.augment(system,mode,a,b,p,q,cnt,lex,dr)
                    system=driver.extra_rows.augment(system,"common-window",mode,a,b,p,q,m.T,cnt,lex,dr,sh.tail)
                    closest=sorted(neighbors,key=lambda h:abs(l+r-h[0][0]-h[0][1])/1000+
                                   float(abs(p-h[0][2])+abs(q-h[0][3])))[:4]
                    for _,path,digest,den in closest:
                        data=path.read_bytes();assert driver.sha256(data).hexdigest()==digest
                        cert=driver.fit(json.loads(gzip.decompress(data)),system)
                        u=hp.price(system,cert,den)
                        if u<=m.T:break
                    else:
                        print("DIRECT SOLVE",l,r,str(p),str(q),flush=True)
                        small,maps,stats=pruned_discovery.prune(system)
                        u,prices,den,_=hp.solve(small,cache,m.T,elastic=False)
                        cert=pruned_discovery.lift(prices,maps)
                    assert hp.price(system,cert,den)==u
                    data=gzip.compress(m.admin.jsonbytes(cert),mtime=0)
                    digest=driver.sha256(data).hexdigest()
                    dest=out/"duals"/(digest+".json.gz")
                    m.admin.atomic(dest,data)
                    row=dict(l=l,r=r,p=str(p),q=str(q),mode=40,width=width,method="common-window",
                             direct_box=True,target=str(m.T),upper=str(u),accepted=u<=m.T,
                             denominator=den,dual=str(dest.relative_to(out)),dual_sha=digest)
                    subdir="receipts" if u<=m.T else "misses"
                    m.admin.atomic(out/subdir/(sig+".json"),m.admin.jsonbytes(row))
                    if u<=m.T:
                        known.append(row);neighbors.append(((l,r,p,q),dest,digest,den))
                    print("DIRECT",subdir,l,r,str(p),str(q),str(u),round(time.monotonic()-start,1),flush=True)
    gaps=m.missing(*domain,[driver.geometry(h) for h in known])
    result=dict(target=str(m.T),domain=[str(v) for v in domain],complete=not gaps,
                covered=len(known) if not gaps else None,
                receipts=len(known),gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps])
    m.admin.atomic(folder/"progress.json",m.admin.jsonbytes(result))
    print("DIRECT END",result,flush=True)
