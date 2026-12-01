"""Prove broad (M,p) boxes with a complete closed A,U cover and the exact joint sampler."""
import argparse,fcntl,gzip,json,time,sys
from fractions import Fraction as F
from math import ceil,floor
from pathlib import Path
import model as m
import fano_joint as fj
import fano_aux,fano_common,high_precision,kernel_pair_charge


def process(o):
    fj.prepare(o.work,o.fixed_cache if o.action=='solve' else None)
    import strengthen
    strengthen.init()
    d=m.T;l,r=o.m;p,q=o.p;mode=o.mode;width=str(o.width);m0,n0=F(l,10000),F(r,10000)
    assert 8650<=l<r<=8900 and (r<=8750 or l>=8750) and F(1,2)<=p<q<=1
    assert mode in (25,36,40,41) and (10000*o.width).denominator==1
    assert mode not in (40,41) or n0<=F(8786,10000)
    assert mode!=41 or p>=F(5,8)
    ctx=m.context(l,r,mode,width);parts=m.native.refined.rows_at(ctx,m.profiles[2],m0,n0,p,q,d)
    basic=m.native.refined.matrix(parts,m0,n0,p,q,d)
    basic=m.previous._rich_system(basic,mode,m0,n0,p,q,m.base,m.np)
    basic=m.previous.density_rows.augment(basic,m0,n0,p,q,m.previous.lex_rows)
    if o.enhanced:
        basic=strengthen.tail.augment(basic,m0,n0,p,q,m.previous.lex_rows)
        basic=strengthen.raw.augment(basic,mode,m0,n0,p,q,m.previous.lex_rows,m.previous.density_rows)
        basic=strengthen.budget.augment(basic,ctx[3],m0,n0,d)
        basic=strengthen.unsigned.augment(basic,mode,m0,n0,p,q,d)
        basic=strengthen.oriented.augment(basic,mode,m0,n0,p,q,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows)
    D,W=fj.fx.D,fj.fx.W;M,N=floor(m0*D),ceil(n0*D);w,v=floor(p*W/2),ceil(q*W/2)
    assert fj.transfer.joint.previous.high_only_available(F(M,D),d)
    top,plan=fj.pilot.branch_plan(M,N,w,v,d,D,W,o.parts,o.u_parts,fj.line.maximum_deficit)
    mods=[m,m.previous,fj,fj.fa,fj.pr,fj.ga,fj.gr,fj.pilot,fano_aux,fano_common,fj.common_local,kernel_pair_charge,high_precision]
    digest={Path(z.__file__).name:m.admin.sha(Path(z.__file__).read_bytes()) for z in mods}
    ident=dict(target=str(d),old_upper=str(m.OLD),l=l,r=r,p=str(p),q=str(q),native=[mode,width],fixed_grid=[M,N,w,v,D,W],top=top,parts=o.parts,u_parts=o.u_parts,enhanced=o.enhanced,localized=o.localize,model_shas=digest,extra_shas=strengthen.hashes,orientation_shas=strengthen.orientation_hashes,driver=m.admin.sha(Path(__file__).read_bytes()))
    ih=m.admin.sha(m.admin.jsonbytes(ident));out=m.HERE/'fano-tiles'/ih[:20];out.mkdir(parents=True,exist_ok=True)
    path=out/'inputs.json'
    if path.exists():assert json.loads(path.read_bytes())==ident
    else:m.admin.atomic(path,m.admin.jsonbytes(ident))
    cache={};accepted=[];complete=True;worst=d
    def one(a,b,high,ul,ur,source):
        label=f'A{a}-{b}-U{ul}-{ur}';receipt=out/(label+'.json')
        rows=fj.coupled_rows(m0,n0,p,q,M,N,w,v,a,b,high,ul,ur)
        system=fano_aux.augment(source,rows,m0,n0)
        if o.localize:system=fano_common.augment(system,rows,m0,n0,d,m.OLD,fj.common_local,fano_aux)
        if o.action=='solve' and not receipt.exists():
            ts=time.monotonic();ub,cert,den,diag=high_precision.solve(system,cache,d,elastic=True)
            raw=gzip.compress(m.admin.jsonbytes(cert),mtime=0);f=out/(label+'.dual.json.gz');m.admin.atomic(f,raw)
            h=dict(id=ih,A=[a,b],U=[ul,ur],upper=str(ub),denominator=den,diagnostics=diag,dual=f.name,dual_sha=m.admin.sha(raw));m.admin.atomic(receipt,m.admin.jsonbytes(h))
            print(time.strftime('%H:%M:%S'),label,ub,den,round(time.monotonic()-ts,2),diag,flush=True)
        h=json.loads(receipt.read_bytes());assert h['id']==ih and h['A']==[a,b] and h['U']==[ul,ur]
        raw=(out/h['dual']).read_bytes();assert m.admin.sha(raw)==h['dual_sha']
        u=high_precision.price(system,json.loads(gzip.decompress(raw)),h['denominator']);assert u==F(h['upper']);return u,receipt.name,m.admin.sha(receipt.read_bytes())
    for a,b,high,bot,sub in plan:
        al=F(a,D)
        src=fj.pr.append_global(fj.graph_rows(basic,mode,ctx[3],al,m0),fj.pr.pair_rows(al))
        src=kernel_pair_charge.augment(src,mode,m0,n0,p,q,al)
        if not sub:continue
        full=one(a,b,high,bot,b,src)
        if full[0]<=d or len(sub)==1:
            sel=[(bot,b,*full)]
        else:sel=[(u,v,*one(a,b,high,u,v,src)) for u,v in sub]
        assert sel[0][0]==bot and sel[-1][1]==b and all(i[1]==j[0] for i,j in zip(sel,sel[1:]))
        for ul,ur,z,f,h in sel:
            accepted.append([a,b,ul,ur,str(z),f,h]);worst=max(worst,z);complete=complete and z<=d
    result=dict(inputs=ih,target=str(d),upper=str(worst),all_at_target=complete,A_top=top,actual_branches=accepted,source_rebuilt=o.action=='verify' or o.fixed_cache is None)
    m.admin.atomic(out/('verified.json' if o.action=='verify' else 'result.json'),m.admin.jsonbytes(result));print('TILE',out.name,len(accepted),worst,complete,'source-reconstructed',result['source_rebuilt'],flush=True)

if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('action',choices=['solve','verify']);ap.add_argument('--work',type=Path,required=True);ap.add_argument('--fixed-cache',type=Path);ap.add_argument('--m',nargs=2,type=int,required=True);ap.add_argument('--p',nargs=2,type=F,required=True);ap.add_argument('--mode',type=int,default=25);ap.add_argument('--width',type=F,default=F(3,1000));ap.add_argument('--parts',type=int,default=4);ap.add_argument('--u-parts',type=int,default=2);ap.add_argument('--enhanced',action='store_true');ap.add_argument('--localize',action='store_true');o=ap.parse_args()
    with (m.HERE/'worker.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);process(o)
