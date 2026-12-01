"""Identify and remove dispensable optional row families for the portable low band."""
import argparse,collections,gzip,json,sys
from fractions import Fraction as F
from pathlib import Path
import model as m,high_precision


def run(work):
    m.initialize(work);import strengthen as s;s.init()
    dst=m.HERE/'bridge';verified=json.loads((dst/'verified.json').read_bytes());basehash=m.admin.sha((dst/'verified.json').read_bytes());assert verified['complete']
    results=[];families=collections.Counter()
    for h in verified['leaves']:
        if h.get('portable_method') not in ('pair','oriented'):continue
        kind=h['portable_method'];i=h['index'];l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q']);mode,width=h['mode'],h['width'];m0,n0=F(l,10000),F(r,10000);m.T=F(h['premise']);m.previous.TARGET=m.T
        source=(dst/'proof-duals'/(h['portable_dual']+'.json.gz')).read_bytes();assert m.admin.sha(source)==h['portable_dual'];cert=json.loads(gzip.decompress(source));den=h['denominator']
        mat=m.system(i,l,r,p,q,'density',mode,width);n=len(mat[2]);groups=[]
        def lengths(mat):return [len(mat[0]),mat[0].shape[1]-1,*[len(b) for b in mat[2]],len(mat[4][1])]
        def extend(name,fn):
            nonlocal mat
            start=lengths(mat);mat=fn(mat);end=lengths(mat);groups.append((name,start,end))
        def common(z):return s.budget.augment(z,m.context(l,r,mode,width)[3],m0,n0,m.T)
        extend('marked_tail',lambda z:s.tail.augment(z,m0,n0,p,q,m.previous.lex_rows))
        extend('raw_mark',lambda z:s.raw.augment(z,mode,m0,n0,p,q,m.previous.lex_rows,m.previous.density_rows))
        extend('common_budget',common)
        extend('pair_charge',lambda z:s.pair.augment(z,mode,m0,n0,p,q))
        if kind=='oriented':
            extend('unsigned_pay',lambda z:s.unsigned.augment(z,mode,m0,n0,p,q,m.T))
            extend('orientation',lambda z:s.oriented.augment(z,mode,m0,n0,p,q,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows))
        assert high_precision.price(mat,cert,den)==F(h['portable_upper'])
        def without(name,old):
            _,lo,hi=next(entry for entry in groups if entry[0]==name)
            return [[[j,z] for j,z in block if not (lo[k]<=j<hi[k])] for k,block in enumerate(old)]
        def positive(name,c):
            _,lo,hi=next(entry for entry in groups if entry[0]==name)
            return any(lo[k]<=j<hi[k] and z for k,block in enumerate(c) for j,z in block)
        original=[name for name,_,_ in groups if positive(name,cert)];kept=cert
        for name in ('marked_tail','raw_mark','common_budget','orientation','unsigned_pay','pair_charge'):
            if name not in original:continue
            c=without(name,kept)
            if high_precision.price(mat,c,den)<=F(628391,1000000):kept=c
        active=[name for name,_,_ in groups if positive(name,kept)];families.update(active)
        ub=high_precision.price(mat,kept,den);assert ub<=F(628391,1000000)
        # Remove zero-priced optional constraint families from the actual matrix layout.
        maps=[];kept_ids=[]
        for k,N in enumerate(lengths(mat)):
            dead=set(j for name,lo,hi in groups if name not in active for j in range(lo[k],hi[k]));ids=[j for j in range(N) if j not in dead];maps.append({u:j for j,u in enumerate(ids)});kept_ids.append(ids)
        compact=[[[maps[k][j],z] for j,z in block if z] for k,block in enumerate(kept)]
        gp,bb,ls,tags,(cx,rs),aux=mat
        slim=(gp[kept_ids[0]],bb[kept_ids[0]],[z[ids] for z,ids in zip(ls,kept_ids[2:-1])],tags,([z[kept_ids[-1]] for z in cx],rs[kept_ids[-1]]),aux)
        assert high_precision.price(slim,compact,den)==ub
        raw=gzip.compress(m.admin.jsonbytes(compact),mtime=0);digest=m.admin.sha(raw);proof=dst/'proof-duals'/(digest+'.json.gz')
        if proof.exists():assert m.admin.sha(proof.read_bytes())==digest
        else:m.admin.atomic(proof,raw)
        results.append(dict(receipt=h['sha256'],original=original,active=active,upper=str(ub),dual=digest,mode=mode,width=width,denominator=den))
        print(i,original,'=>',active,ub,flush=True)
    out=dict(verified_sha=basehash,rows=results,active_counts=families)
    m.admin.atomic(dst/'optional-families.json',m.admin.jsonbytes(out));print('Optional families',families,flush=True)
if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);o=ap.parse_args();run(o.work)
