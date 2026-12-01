"""Serial exact-certificate search for the 38 delegated upper-wing roots."""
import argparse
from collections import Counter,defaultdict
from fractions import Fraction as F
from functools import partial
import gzip
import json
from pathlib import Path
import sys
import time
sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
CONT=HERE.parents[1]
RICH=CONT/'wings'/'stronger'/'rich'
sys.path.insert(0,str(RICH))
import model as M

DELEGATE='52fe0c8cd8670ddc2cf8fd6536abe9fd72b22a4966e2ecad099c8f1d5ecda984'

def setup(work):
    assignment=(RICH/'sparse-delegated.json').read_bytes()
    assert M.common.sha(assignment)==DELEGATE
    state=json.loads(assignment)
    assert M.common.sha((RICH/'model.py').read_bytes())==state['model_sha256']
    M.setup(work)
    return state

def main(args):
    state=setup(args.work)
    from scipy import optimize
    optimize.linprog=partial(optimize.linprog,options={'threads':1})
    import fixed_prices,master_prices_frozen
    import level_prices, warm_prices
    ids=state['keys'];assert len(ids)==len(set(ids))==38
    outgoing=HERE/'receipts'
    ident=M.common.sha(M.common.jsonbytes(M.identity))
    local=defaultdict(list); nearby=[]
    for k,records in M.old_receipts().items():
        oldmode=M.archive[k][0][0]
        for l,r,p,q,_,_,row in records:
            if row.get('dual'):nearby.append((l,r,p,q,oldmode,M.OLD/row['dual'],row['dual_sha']))
    for k,records in M.rich_receipts().items():
        for l,r,p,q,_,_,row in records:
            if row.get('dual'):nearby.append((l,r,p,q,row['mode'],RICH/'receipts'/row['dual'],row['dual_sha']))
    for f in outgoing.glob('*.json'):
        row=json.loads(f.read_bytes());k=row['key']
        assert k in ids and row['identity']==ident and F(row['upper'])<=M.T
        l,r,p,q=row['l'],row['r'],F(row['p']),F(row['q'])
        local[k].append((l,r,p,q,f.name,row))
        if row.get('dual'):
            nearby.append((l,r,p,q,row['mode'],outgoing/row['dual'],row['dual_sha']))
    donors=HERE/'donors';donors.mkdir(exist_ok=True)
    for sf in donors.glob('*.json'):
        z=json.loads(sf.read_bytes())
        nearby.append((z['l'],z['r'],F(z['p']),F(z['q']),z['mode'],donors/z['dual'],z['sha256']))
    full_count=0
    def gaps():
        out=[]
        for k in ids:
            for l,r,pp,qq in state['uncovered_at_delegation'][k]:
                for a,b,p,q in M.missing(l,r,F(pp),F(qq),local[k]):
                    out.append((k,a,b,p,q))
        return out
    if args.audit:
        assert not gaps(),gaps()
        leaves=[];upstream={}
        old=M.old_receipts();new=M.rich_receipts()
        for k in ids:
            original_parts=old[k]+new[k]
            assert not M.missing(*M.bounds[k],original_parts+local[k]), ('uncovered original',k)
            baseline=M.missing(*M.bounds[k],original_parts)
            expected=[(a,b,F(p),F(q)) for a,b,p,q in state['uncovered_at_delegation'][k]]
            # The cooperating worker freezes these original keys at delegation.
            assert sorted(baseline)==sorted(expected),(k,baseline,expected)
            upstream[k]=[{'source':rec[4],'file':rec[5]} for rec in original_parts]
        for k in ids:
            for l,r,p,q,name,row in local[k]:
                if row['method']=='rich':
                    mat=M.make(k,l,r,p,q,row['mode'],row['width'])
                    compressed=(outgoing/row['dual']).read_bytes()
                    assert M.common.sha(compressed)==row['dual_sha']
                    bound=M.base.certify(mat,json.loads(gzip.decompress(compressed)))
                else:bound,kind=M.analytic(l,p,q);assert kind==row['method']
                assert bound==F(row['upper']) and bound<=M.T
                leaves.append(dict(row,file=name,receipt_sha256=M.common.sha((outgoing/name).read_bytes())))
        result=dict(pin=M.common.PIN,model_identity=ident,delegation=DELEGATE,keys=ids,admitted_legacy_gaps=state['uncovered_at_delegation'],
                    existing_receipts=upstream,leaves=leaves,geometry=True,fresh_replay=True,highest=str(max(F(r['upper']) for r in leaves)))
        M.common.atomic(HERE/'complete.json',M.common.jsonbytes(result))
        print('VERIFIED',len(ids),len(leaves),result['highest'],flush=True);return
    oldstore=HERE/'attempts.jsonl';seen=set()
    if oldstore.exists():
        for line in oldstore.read_bytes().splitlines():
            row=json.loads(line)
            seen.add(tuple(row['signature']))
    def save(k,l,r,p,q,mode,width,kind,upper,cert=None):
        name=M.common.sha(M.common.jsonbytes([k,l,r,str(p),str(q),mode,width]))[:24]
        h=dict(key=k,l=l,r=r,p=str(p),q=str(q),method=kind,upper=str(upper),mode=mode,width=width,identity=ident)
        if cert is not None:
            data=gzip.compress(M.common.jsonbytes(cert),mtime=0)
            path=outgoing/(name+'.dual.json.gz');M.common.atomic(path,data)
            h.update(dual=path.name,dual_sha=M.common.sha(data),sha256=M.common.sha(data))
            nearby.append((l,r,p,q,mode,path,h['dual_sha']))
        f=outgoing/(name+'.json');M.common.atomic(f,M.common.jsonbytes(h));local[k].append((l,r,p,q,f.name,h))
        print('PASS',time.strftime('%H:%M:%S'),k,l,r,p,q,mode,upper,flush=True)
    def try_leaf(k,l,r,p,q,mode,width,rounds):
        nonlocal full_count
        sig=(k,l,r,str(p),str(q),mode,width,rounds,'warm-all' if args.warm and mode!=25 else 'level-all' if args.all_cross and mode!=25 else 'level' if args.level and mode!=25 else 'one')
        if sig in seen:return False
        mat=M.make(k,l,r,p,q,mode,width)
        seed=M.archive[k][1][1];templates=[]
        imode=M.archive[k][0][0]
        if mode==imode:templates.append(seed)
        src=sorted((abs(l+r-aa-bb)/2000+float(abs(p+q-pp-qq)),path,dig) for aa,bb,pp,qq,md,path,dig in nearby if md==mode)
        for _,path,dig in src[:2]:
            data=path.read_bytes();assert M.common.sha(data)==dig;templates.append(json.loads(gzip.decompress(data)))
        seeds=sorted((abs(l+r-aa-bb)/2000+float(abs(p+q-pp-qq)),other) for other,(aa,bb,pp,qq) in M.bounds.items() if M.archive[other][0][0]==mode)
        for _,other in seeds[:2]:templates.append(M.archive[other][1][1])
        best=None
        for t in templates:
            v=[(i,z) for i,z in t[1] if i<mat[0].shape[1]-1]
            cross=[(i,z) for i,z in t[-1] if i<len(mat[4][1])]
            if len(t)==len(mat[2])+3:
                local_seed=[[(i,z) for i,z in part if i<len(block)] for part,block in zip(t[2:-1],mat[2])]
                skeleton=[[(i,z) for i,z in t[0] if i<len(mat[0])],v,*local_seed,cross]
                direct=M.base.certify(mat,skeleton)
                if best is None or direct<best[0]:best=(direct,skeleton)
                if direct<=M.T:break
            else:
                skeleton=[[],v,*[[] for _ in mat[2]],cross]
            u,c,_=fixed_prices.search(mat,skeleton,M.T)
            if best is None or u<best[0]:best=(u,c)
            if u<=M.T:break
        if best[0]>M.T and mode==25:
            c=M.base.discover(mat);u=M.base.certify(mat,c)
            if u<best[0]:best=(u,c)
        if best[0]>M.T and mode!=25 and rounds:
            extra=list(range(len(mat[4][1]))) if args.all_cross and mode in (36,40,41) else list(range(len(mat[4][1])-33,len(mat[4][1]),4))
            engine=warm_prices if args.warm else level_prices if args.level else master_prices_frozen
            v=engine.search(mat,best[1],M.T,rounds=rounds,radius=args.radius,extra_cross_ids=extra)
            if v is not None and v[0]<best[0]:best=v[:2]
        if best[0]>M.T and mode!=25 and args.full_key==k and full_count<args.full_limit:
            print('Full system',time.strftime('%H:%M:%S'),k,l,r,p,q,flush=True)
            c=M.base.discover(mat);u=M.base.certify(mat,c);full_count+=1
            datas=gzip.compress(M.common.jsonbytes(c),mtime=0)
            dh=M.common.sha(datas);dn=dh[:22]+'.dual.json.gz';M.common.atomic(donors/dn,datas)
            M.common.atomic(donors/(dh[:22]+'.json'),M.common.jsonbytes(dict(key=k,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,dual=dn,sha256=dh,upper=str(u),identity=ident)))
            nearby.append((l,r,p,q,mode,donors/dn,dh))
            print('Full-price result',time.strftime('%H:%M:%S'),k,l,r,p,q,u,flush=True)
            if u<best[0]:best=(u,c)
        u,c=best;assert M.base.certify(mat,c)==u
        if u<=M.T:save(k,l,r,p,q,mode,width,'rich',u,c);return True
        with oldstore.open('ab') as f:
            f.write(M.common.jsonbytes(dict(signature=sig,bound=str(u),identity=ident)));f.flush()
        seen.add(sig)
        print('GAP',time.strftime('%H:%M:%S'),k,l,r,p,q,mode,u,flush=True)
        return False
    def visit(k,l,r,p,q,depth):
        threshold,analytic=M.analytic(l,p,q)
        mode,width=M.archive[k][0]
        if threshold<=M.T:save(k,l,r,p,q,mode,width,analytic,threshold);return True
        if try_leaf(k,l,r,p,q,mode,width,args.rounds):return True
        if mode==25 and args.upgrade and try_leaf(k,l,r,p,q,36,'1/250',args.rounds):return True
        if not depth:return False
        if r-l>=7 or (r-l>=3 and q-p<=F(1,256)):
            c=(l+r)//2;a=visit(k,l,c,p,q,depth-1);b=visit(k,c,r,p,q,depth-1)
        else:
            c=(p+q)/2;a=visit(k,l,r,p,c,depth-1);b=visit(k,l,r,c,q,depth-1)
        return a and b
    for k,l,r,p,q in gaps():
        steps=max(1,(r-l+args.grid-1)//args.grid) if args.grid else 1
        knots=[l+(r-l)*j//steps for j in range(steps+1)]
        size=(q-p)*args.density_grid
        psteps=max(1,-(-size.numerator//size.denominator))
        ps=[p+(q-p)*j/psteps for j in range(psteps+1)]
        for a,b in zip(knots,knots[1:]):
            for pp,qq in zip(ps,ps[1:]):visit(k,a,b,pp,qq,args.depth)
        pending=gaps();h=dict(pending=[[k,l,r,str(p),str(q)] for k,l,r,p,q in pending],roots_covered=len(ids)-len({k for k,*_ in pending}),scope=38)
        M.common.atomic(HERE/'progress.json',M.common.jsonbytes(h))
    print('DONE',len(gaps()),flush=True)
if __name__=='__main__':
    assert __debug__
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--depth',type=int,default=0);ap.add_argument('--rounds',type=int,default=8);ap.add_argument('--upgrade',action='store_true');ap.add_argument('--level',action='store_true');ap.add_argument('--grid',type=int,default=0);ap.add_argument('--all-cross',action='store_true');ap.add_argument('--warm',action='store_true');ap.add_argument('--full-key');ap.add_argument('--full-limit',type=int,default=1);ap.add_argument('--radius',type=float,default=.003);ap.add_argument('--density-grid',type=int,default=0);ap.add_argument('--audit',action='store_true');main(ap.parse_args())
