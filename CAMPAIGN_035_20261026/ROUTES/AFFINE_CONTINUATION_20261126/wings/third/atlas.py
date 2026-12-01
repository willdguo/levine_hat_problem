"""Serial coverage search, reusing duals and simplex bases between physical parameter boxes."""
import argparse,collections,fcntl,gzip,json,os,sys,time,traceback
from fractions import Fraction as F
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
import fano_joint as j
import fano_tiles
import refine_fano
import fano_geometry
import high_precision,support_master
import model as m


def area(gaps):return sum((r-l)*(q-p) for l,r,p,q in gaps)

def run(o):
    import numpy as np
    from scipy.optimize._highspy._core import HighsBasis,HighsBasisStatus
    j.prepare(o.work,o.fixed_cache)
    native_solve=high_precision.solve;native_coupled=j.coupled_rows
    from warm_lp import WarmLP
    import warm_lp
    cache={};donors=[];memo={};bank_shapes={};case={};recent=[];state=m.HERE/'atlas';state.mkdir(exist_ok=True);basis_folder=o.work/'upper-third-fano-bases';basis_folder.mkdir(exist_ok=True)
    for folder in (m.HERE/'fano-tiles').glob('*'):
        if not (folder/'inputs.json').exists():continue
        cfg=json.loads((folder/'inputs.json').read_bytes())
        for f in list(folder.glob('A*.json'))+list((folder/'refinements').glob('A*.json')):
            h=json.loads(f.read_bytes());assert h['A'] and h['U'];
            donors.append((cfg['native'][0],cfg['l'],cfg['r'],F(cfg['p']),F(cfg['q']),*h['A'],*h['U'],f.parent/h['dual'],h['dual_sha'],h['denominator']))
    def rows(m0,n0,p,q,M,N,w,v,a,b,h,u,r):
        case['geom']=(case['mode'],int(m0*10000),int(n0*10000),p,q,a,b,u,r)
        return native_coupled(m0,n0,p,q,M,N,w,v,a,b,h,u,r)
    def solve(system,unused,t,elastic=True):
        g0,l,r,p,q,a,b,u,v=case['geom'];size=len(system[2]);best=None
        def distance(z):
            return 20*abs(l+r-z[1]-z[2])/10000+float(abs(p+q-z[3]-z[4]))+(abs(a-z[5])+abs(b-z[6])+abs(u-z[7])+abs(v-z[8]))/550000
        candidates=sorted((z for z in donors+recent if z[0]==g0),key=distance)[:8]
        usable=[]
        for z in candidates:
            fp,dig,den=z[-3:]
            if fp not in memo:
                if not hasattr(fp,'read_bytes'):continue
                data=fp.read_bytes();assert m.admin.sha(data)==dig
                if len(memo)>80:memo.pop(next(iter(memo)))
                memo[fp]=json.loads(gzip.decompress(data))
            prior=memo[fp];loc=prior[2:-1]
            def fit(vv,h):return [[i,k] for i,k in vv if 0<=i<h]
            c=[fit(prior[0],len(system[0])),fit(prior[1],system[0].shape[1]-1),*[fit(loc[i*len(loc)//size],len(block)) for i,block in enumerate(system[2])],fit(prior[-1],len(system[4][1]))]
            val=high_precision.price(system,c,den);usable.append((c,den))
            if best is None or val<best[0]:best=(val,c,den,dict(donor=str(fp),proposal_sha256=dig))
            if val<=t:return best
        if usable:
            combined=support_master.combine(system,usable,t)
            if best is None or combined[0]<best[0]:best=combined
            if best[0]<=t:return best
        B=system[2];ncols=system[0].shape[1]+len(B)*B[0].shape[1]+int(elastic);nrows=len(system[0])+sum(map(len,B))+len(system[4][1]);eq=system[0].shape[1]-1
        shape=((nrows,ncols),(eq,ncols),elastic);f=basis_folder/f'{g0}-{nrows}-{ncols}-{eq}-{int(elastic)}.npz'
        if shape not in cache and f.exists():
            z=np.load(f);h=HighsBasis();h.row_status=[HighsBasisStatus(int(k)) for k in z['row']];h.col_status=[HighsBasisStatus(int(k)) for k in z['col']];h.valid=True;cache[shape]=h
        def limited(method,seconds,use_cache):
            class ControlledLP(WarmLP):
                def __init__(self,*args,**kwargs):
                    super().__init__(*args,**kwargs)
                    self.highs.setOptionValue('time_limit',float(seconds))
                    self.highs.setOptionValue('solver',method)
                    if method=='ipm':self.highs.setOptionValue('run_crossover','off')
            def decline(system):raise RuntimeError('single discovery solver did not reach its stopping condition')
            with patch.object(warm_lp,'WarmLP',ControlledLP),patch.object(m.base,'discover',decline):
                return native_solve(system,use_cache,t,elastic=elastic)
        child=None
        for method,duration,use in [('simplex',45,cache),('ipm',45,{})]:
            try:
                child=limited(method,duration,use);break
            except RuntimeError as exc:
                print('Discovery fallback',method,str(exc),flush=True)
        if child is None:
            if best is not None:return best
            empty=[[],[],*[[] for block in system[2]],[]]
            return high_precision.price(system,empty,2**22),empty,2**22,dict(discovery_timed_out=True)
        if len(cache)>16:cache.pop(next(iter(cache)))
        if shape in cache:
            h=cache[shape];np.savez_compressed(f,row=np.array(list(map(int,h.row_status)),dtype='int8'),col=np.array(list(map(int,h.col_status)),dtype='int8'))
        answer=child if best is None or child[0]<best[0] else best
        tag=str(case['geom'])+str(time.monotonic());memo[tag]=answer[1]
        recent.append((*case['geom'],tag,'in-memory exact-priced donor',answer[2]))
        if len(recent)>40:
            expired=recent.pop(0);memo.pop(expired[-3],None)
        return answer
    def coverage():
        tiles=[]
        for name in ('scan','accepted'):
            for f in (m.HERE/name).glob('*.json'):
                h=json.loads(f.read_bytes())
                if h['accepted']:tiles.append((h['l'],h['r'],F(h['p']),F(h['q'])))
        for h in fano_geometry.regions():
            if F(h['score'])<=m.T:tiles.append((h['l'],h['r'],F(h['p']),F(h['q'])))
        tiles.append((8659,8662,F(33,64),F(133,256))) # independently frozen earlier Fano pilot
        tiles.append((8650,8775,F(1,2),F(1,2)+4*(m.T-F(313,500))))
        edges=sorted({8650,8775}|{x for a,b,_,_ in tiles for x in (a,b) if 8650<=x<=8775})
        for a,b in zip(edges,edges[1:]):tiles.append((a,b,F(17,4)-F(a,10000)-4*m.T,F(1)))
        return tiles
    def status():
        gaps=m.missing(8650,8775,F(1,2),F(1),coverage());h={'target':str(m.T),'remaining_area_fraction':str(area(gaps)/F(125,2)),'gaps':[[l,r,str(p),str(q)] for l,r,p,q in gaps]};m.admin.atomic(state/'status.json',m.admin.jsonbytes(h));return gaps
    def load_donors(folder):
        cfg=json.loads((folder/'inputs.json').read_bytes())
        existing={z[-3] for z in donors}
        for f in [*folder.glob('A*.json'),*(folder/'refinements').glob('A*.json')]:
            h=json.loads(f.read_bytes());dp=f.parent/h['dual']
            if dp in existing:continue
            donors.append((cfg['native'][0],cfg['l'],cfg['r'],F(cfg['p']),F(cfg['q']),*h['A'],*h['U'],dp,h['dual_sha'],h['denominator']))
    def folder_for(l,r,p,q,mode):
        matches=[]
        for folder in (m.HERE/'fano-tiles').glob('*'):
            h=json.loads((folder/'inputs.json').read_bytes());tag=(h['l'],h['r'],F(h['p']),F(h['q']),h['native'][0],h['native'][1],h['parts'],h['u_parts'],h['localized'],h['enhanced'])
            if tag==(l,r,p,q,mode,str(o.width),o.parts,o.u_parts,True,True):matches.append(folder)
        assert len(matches)==1,(l,r,p,q,matches);return matches[0]
    # One shared prepared source and one serial numerical solver; no worker spawning.
    with patch.object(j,'prepare',lambda work,cache:None),patch.object(j,'coupled_rows',rows),patch.object(high_precision,'solve',solve):
        ps=[F(1,2)+4*(m.T-F(313,500)),*[F(k,32) for k in range(17,29)]]
        if o.p:ps=[F(o.p[0]),F(o.p[1])]
        coeff=o.m or [8650,8775];ms=[coeff[0],*[k for k in range(coeff[0]+o.step,coeff[1],o.step)],coeff[1]]
        if 8750 not in ms and min(ms)<8750<max(ms):ms=sorted(ms+[8750])
        delegate=json.loads((m.HERE/'delegated-handoff.json').read_bytes());dl,dr=delegate['l'],delegate['r'];dp,dq=F(delegate['p']),F(delegate['q'])
        ms=sorted(set(ms)|{v for v in (dl,dr) if ms[0]<v<ms[-1]});ps=sorted(set(ps)|{v for v in (dp,dq) if ps[0]<v<ps[-1]})
        additional=json.loads((m.HERE/'delegated-handoff-block.json').read_bytes())['domain'];ll,rr,pp,qq=additional[0],additional[1],F(additional[2]),F(additional[3]);ms=sorted(set(ms)|{v for v in (ll,rr) if ms[0]<v<ms[-1]});ps=sorted(set(ps)|{v for v in (pp,qq) if ps[0]<v<ps[-1]})
        newdom=json.loads((m.HERE/'delegated-root.json').read_bytes())['domain'];rl,rrt,rp,rq=newdom[0],newdom[1],F(newdom[2]),F(newdom[3]);ms=sorted(set(ms)|{v for v in (rl,rrt) if ms[0]<v<ms[-1]});ps=sorted(set(ps)|{v for v in (rp,rq) if ps[0]<v<ps[-1]})
        sd=json.loads((m.HERE/'delegated-sparse-extension.json').read_bytes())['domain'];sl,sr,sp,sq=sd[0],sd[1],F(sd[2]),F(sd[3]);ms=sorted(set(ms)|{v for v in (sl,sr) if ms[0]<v<ms[-1]});ps=sorted(set(ps)|{v for v in (sp,sq) if ps[0]<v<ps[-1]})
        pending=[(l,r,p,q) for l,r in zip(ms,ms[1:]) for p,q in zip(ps,ps[1:]) if not (dl<=l<r<=dr and dp<=p<q<=dq) and not (ll<=l<r<=rr and pp<=p<q<=qq) and not (rl<=l<r<=rrt and rp<=p<q<=rq) and not (sl<=l<r<=sr and sp<=p<q<=sq)]
        reserved=json.loads((m.HERE/'delegated-handoff-next.json').read_bytes())['domains']
        reserved=list(reserved)
        for name in ('central-new','cut-range'):reserved+=json.loads((m.HERE/f'delegated-{name}.json').read_bytes())['domains']
        pending=[x for x in pending if not any(max(x[0],a)<min(x[1],b) and max(x[2],F(p))<min(x[3],F(q)) for a,b,p,q in reserved)]
        # Sweep one density range across neighboring coefficients to favor reusable duals.
        pending.sort(key=lambda z:(z[2],z[0]));processed=0
        for ml,mr,pl,qr in pending:
            if o.max_tiles and processed>=o.max_tiles:break
            holes=m.missing(ml,mr,pl,qr,coverage())
            if not holes:continue
            l=min(h[0] for h in holes);r=max(h[1] for h in holes);p=min(h[2] for h in holes);q=max(h[3] for h in holes)
            mode=o.mode;case['mode']=mode
            code=m.admin.sha(m.admin.jsonbytes([l,r,str(p),str(q),mode,str(o.width),o.parts,o.u_parts,o.depth]))[:20];receipt=state/(code+'.json')
            if receipt.exists():continue
            args=SimpleNamespace(work=o.work,fixed_cache=o.fixed_cache,action='solve',m=[l,r],p=[p,q],mode=mode,width=o.width,parts=o.parts,u_parts=o.u_parts,enhanced=True,localize=True)
            try: prior=folder_for(l,r,p,q,mode)
            except AssertionError:prior=None
            if prior is not None:
                completed=[prior/'verified.json',prior/'result.json'] if o.depth==0 else [prior/'refinements'/f'solve-depth{o.depth}.json',prior/'refinements'/f'verify-depth{o.depth}.json']
                completed=[pc for pc in completed if pc.exists()]
                if completed:
                    row=json.loads(completed[-1].read_bytes());m.admin.atomic(receipt,m.admin.jsonbytes(dict(l=l,r=r,p=str(p),q=str(q),packet=prior.name,upper=row['upper'],passed=row['all_at_target'],already=True)));continue
            ts=time.monotonic();print('ATLAS START',time.strftime('%H:%M:%S'),l,r,p,q,flush=True)
            fano_tiles.process(args);folder=folder_for(l,r,p,q,mode);load_donors(folder);h=json.loads((folder/'result.json').read_bytes())
            if not h['all_at_target'] and o.depth>0:
                refine_fano.perform(SimpleNamespace(work=o.work,fixed_cache=o.fixed_cache,action='solve',tile=folder.name,depth=o.depth));load_donors(folder);h=json.loads((folder/'refinements'/f'solve-depth{o.depth}.json').read_bytes())
            m.admin.atomic(receipt,m.admin.jsonbytes(dict(l=l,r=r,p=str(p),q=str(q),packet=folder.name,upper=h['upper'],passed=h['all_at_target'],discovery_seconds=time.monotonic()-ts,driver=m.admin.sha(Path(__file__).read_bytes()))));processed+=1
            gs=status();print('ATLAS TILE',code,h['upper'],'open area',float(area(gs)/F(125,2)),flush=True)
    status()
if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);ap.add_argument('--fixed-cache',type=Path);ap.add_argument('--step',type=int,default=25);ap.add_argument('--m',type=int,nargs=2);ap.add_argument('--p',type=F,nargs=2);ap.add_argument('--mode',type=int,default=25);ap.add_argument('--width',type=F,default=F(3,1000));ap.add_argument('--parts',type=int,default=4);ap.add_argument('--u-parts',type=int,default=2);ap.add_argument('--depth',type=int,default=3);ap.add_argument('--max-tiles',type=int,default=0);o=ap.parse_args()
    assert o.step>0 and o.depth>=0 and o.parts>0 and o.u_parts>0
    if o.m:assert 8650<=o.m[0]<o.m[1]<=8775
    with (m.HERE/'worker.lock').open('a') as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);f.seek(0);f.truncate();f.write(str(os.getpid())+'\n');f.flush();run(o)
