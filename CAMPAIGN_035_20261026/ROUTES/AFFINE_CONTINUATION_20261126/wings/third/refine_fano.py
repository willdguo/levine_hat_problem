"""Refine only outstanding A,U boxes of a stored wide Fano tile."""
import argparse,fcntl,gzip,json,time
from fractions import Fraction as F
from math import ceil,floor
from pathlib import Path
import model as m
import fano_joint as fj
import fano_aux,fano_common,high_precision,kernel_pair_charge

def perform(o):
    fj.prepare(o.work,o.fixed_cache if o.action=='solve' else None)
    import strengthen
    strengthen.init()
    parent=m.HERE/'fano-tiles'/o.tile;cfg=json.loads((parent/'inputs.json').read_bytes());result=json.loads((parent/'result.json').read_bytes());idh=m.admin.sha(m.admin.jsonbytes(cfg));assert result['inputs']==idh and cfg['driver']==m.admin.sha((m.HERE/'fano_tiles.py').read_bytes())
    d=m.T;assert F(cfg['target'])==d and F(cfg['old_upper'])==m.OLD
    l,r=cfg['l'],cfg['r'];m0,n0=F(l,10000),F(r,10000);p,q=F(cfg['p']),F(cfg['q']);mode,width=cfg['native'];M,N,w,v,D,W=cfg['fixed_grid'];assert D==fj.fx.D and W==fj.fx.W and (M,N,w,v)==(floor(m0*D),ceil(n0*D),floor(p*W/2),ceil(q*W/2))
    assert cfg['code'] if 'code' in cfg else cfg['model_shas']
    for mod in (m,m.previous,fj,fj.fa,fj.pr,fj.ga,fj.gr,fj.pilot,fano_aux,fano_common,fj.common_local,kernel_pair_charge,high_precision):
        assert cfg['model_shas'][Path(mod.__file__).name]==m.admin.sha(Path(mod.__file__).read_bytes())
    assert cfg['extra_shas']==strengthen.hashes and cfg['orientation_shas']==strengthen.orientation_hashes
    top,plan=fj.pilot.branch_plan(M,N,w,v,d,D,W,cfg['parts'],cfg['u_parts'],fj.line.maximum_deficit);assert top==cfg['top']
    ctx=m.context(l,r,mode,width);parts=m.native.refined.rows_at(ctx,m.profiles[2],m0,n0,p,q,d);base0=m.native.refined.matrix(parts,m0,n0,p,q,d)
    basic=m.previous._rich_system(base0,mode,m0,n0,p,q,m.base,m.np);basic=m.previous.density_rows.augment(basic,m0,n0,p,q,m.previous.lex_rows)
    if cfg['enhanced']:
        basic=strengthen.tail.augment(basic,m0,n0,p,q,m.previous.lex_rows);basic=strengthen.raw.augment(basic,mode,m0,n0,p,q,m.previous.lex_rows,m.previous.density_rows);basic=strengthen.budget.augment(basic,ctx[3],m0,n0,d);basic=strengthen.unsigned.augment(basic,mode,m0,n0,p,q,d);basic=strengthen.oriented.augment(basic,mode,m0,n0,p,q,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows)
    root_by_a={}
    for a,b,u,v1,ub,f,digest in result['actual_branches']:
        assert m.admin.sha((parent/f).read_bytes())==digest
        root_by_a.setdefault((a,b),[]).append((u,v1))
    for a,b,high,bot,sub in plan:
        expected=root_by_a.get((a,b),[])
        assert (sub and (expected==[(bot,b)] or expected==sub)) or (not sub and not expected)
    assert set(root_by_a)=={(a,b) for a,b,high,bot,sub in plan if sub}
    cache={};group_cache={};fdir=parent/'refinements';fdir.mkdir(exist_ok=True);contents=[]
    def bounds(a,b,ul,ur):
        high=max(F(0),F(a,D)-1-n0/2+2*d) if 2*b<=3*M-2*D else F(0)
        ul=max(ul,floor(2*high*D));ur=min(ur,b)
        if ul>ur:return None
        a=max(a,ul) # U<=A, including their coincident endpoints
        return a,b,ul,ur
    def evaluate(a,b,ul,ur):
        label=f'A{a}-{b}-U{ul}-{ur}';old=parent/(label+'.json');path=old if old.exists() else fdir/(label+'.json');home=path.parent
        if a not in group_cache:
            src=fj.pr.append_global(fj.graph_rows(basic,mode,ctx[3],F(a,D),m0),fj.pr.pair_rows(F(a,D)));group_cache[a]=kernel_pair_charge.augment(src,mode,m0,n0,p,q,F(a,D))
        high=max(F(0),F(a,D)-1-n0/2+2*d) if 2*b<=3*M-2*D else F(0)
        rows=fj.coupled_rows(m0,n0,p,q,M,N,w,v,a,b,high,ul,ur)
        system=fano_aux.augment(group_cache[a],rows,m0,n0)
        if cfg['localized']:system=fano_common.augment(system,rows,m0,n0,d,m.OLD,fj.common_local,fano_aux)
        if o.action=='solve' and not path.exists():
            start=time.monotonic();ub,cert,den,diag=high_precision.solve(system,cache,d,elastic=True)
            raw=gzip.compress(m.admin.jsonbytes(cert),mtime=0);fn=home/(label+'.dual.json.gz');m.admin.atomic(fn,raw)
            h=dict(id=idh,A=[a,b],U=[ul,ur],upper=str(ub),denominator=den,diagnostics=diag,dual=fn.name,dual_sha=m.admin.sha(raw),search=m.admin.sha(Path(__file__).read_bytes()));m.admin.atomic(path,m.admin.jsonbytes(h));print(time.strftime('%H:%M:%S'),label,ub,round(time.monotonic()-start,2),flush=True)
        h=json.loads(path.read_bytes());assert h['id']==idh and h['A']==[a,b] and h['U']==[ul,ur]
        raw=(home/h['dual']).read_bytes();assert m.admin.sha(raw)==h['dual_sha'];score=high_precision.price(system,json.loads(gzip.decompress(raw)),h['denominator']);assert score==F(h['upper'])
        return score,str(path.relative_to(parent)),m.admin.sha(path.read_bytes())
    def visit(a,b,ul,ur,depth):
        box=bounds(a,b,ul,ur)
        if box is None:return []
        a,b,ul,ur=box;val,file,dig=evaluate(*box)
        if val<=d or depth==o.depth or a==b and ul==ur:return [[a,b,ul,ur,str(val),file,dig]]
        if b-a>=ur-ul and b-a>1:
            mid=(a+b)//2;return visit(a,mid,ul,min(ur,mid),depth+1)+visit(mid,b,ul,ur,depth+1)
        if ur-ul>1:
            mid=(ul+ur)//2;return visit(a,b,ul,mid,depth+1)+visit(a,b,mid,ur,depth+1)
        return [[a,b,ul,ur,str(val),file,dig]]
    for a,b,high,bot,sub in plan:
        for ul,ur in root_by_a.get((a,b),[]):contents.extend(visit(a,b,ul,ur,0))
    worst=max([d,*[F(x[4]) for x in contents]])
    result=dict(inputs=idh,depth=o.depth,target=str(d),upper=str(worst),all_at_target=worst==d,actual_branches=contents,source_rebuilt=o.action=='verify' or o.fixed_cache is None,driver=m.admin.sha(Path(__file__).read_bytes()))
    m.admin.atomic(fdir/(o.action+f'-depth{o.depth}.json'),m.admin.jsonbytes(result));print('REFINED',o.tile,len(contents),worst,worst==d,flush=True)
if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('action',choices=['solve','verify']);ap.add_argument('--work',required=True,type=Path);ap.add_argument('--tile',required=True);ap.add_argument('--fixed-cache',type=Path);ap.add_argument('--depth',type=int,default=2);o=ap.parse_args();assert o.depth>=0
    with (m.HERE/'worker.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);perform(o)
