"""Search third-target rich systems using near-neighbor certificates and true full LPs.

This changes candidate discovery only. The pinned check.py driver still
constructs every target-dependent matrix and re-prices the full returned dual.
"""
from collections import OrderedDict
from contextlib import ExitStack
from fractions import Fraction as F
import gzip
import hashlib
import json
import os
from pathlib import Path
import runpy
import sys
from unittest.mock import patch

import check as state

HERE=Path(__file__).resolve().parent


class BasisCache(OrderedDict):
    def __setitem__(self,key,value):
        super().__setitem__(key,value)
        self.move_to_end(key)
        while len(self)>24:self.popitem(last=False)


def main():
    import argparse
    parser=argparse.ArgumentParser(add_help=False)
    parser.add_argument('--work',type=Path,required=True)
    known,_=parser.parse_known_args()
    if len(sys.argv)<2 or sys.argv[1]!='repair':
        raise SystemExit('Use repair with the arguments supported by check.py')
    for key in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[key]='1'
    exp=state.proof.verified_experiments(known.work)
    sys.dont_write_bytecode=True
    sys.path[:0]=[str(exp),str(state.SIMPLEX)]
    import numpy as np
    import r26_conditional_verify as base
    import r26_refined_dense as ref
    import native_simplex
    import bounded_discovery as caprows
    from functools import partial
    import scipy.optimize
    sep_dir=state.ROUTE/'far/middle_stronger'
    sys.path.insert(0,str(sep_dir))
    import separable
    assert state.proof.sha(Path(separable.__file__).read_bytes())=='e07c76c77ffa4580bc49d9cb46419149b3472d5558ba5816b27bc042a442663c'
    separable.linprog=partial(scipy.optimize.linprog,options={'threads':1})
    from scipy.sparse import csr_matrix
    from scipy.optimize._highspy._core import HighsStatus

    assert state.proof.sha(Path(native_simplex.__file__).read_bytes())==state.SIMPLEX_SHA
    assert state.proof.sha((state.SIMPLEX/'warm_lp.py').read_bytes())==state.WARM_SHA
    from warm_lp import WarmLP

    donor_blob=(state.STRONG/'proof_packet/central_6284.json.gz').read_bytes()
    assert state.proof.sha(donor_blob)==state.PKT_SHA
    packet=json.loads(gzip.decompress(donor_blob))
    archives=json.loads(gzip.decompress((exp/(state.ARC+'.json.gz')).read_bytes()))
    source_by_box={(v['box'][0],v['box'][1],F(v['box'][2]),F(v['box'][3])):v for v in packet['leaves']}
    initial=[dict(box=(z['box'][0],z['box'][1],F(z['box'][2]),F(z['box'][3])),
                  donor_index=z['dual'],mode=z['method']) for z in packet['leaves'] if 'dual' in z]
    meta=(HERE/'inputs.json').read_bytes()
    assert F(json.loads(meta)['target'])==state.TARGET
    ih=state.proof.sha(meta)
    seeds=HERE/'discovery-seeds';seeds.mkdir(exist_ok=True)
    samples=HERE/'primal-probes';samples.mkdir(exist_ok=True)
    sha=state.proof.sha(Path(__file__).read_bytes())
    extras={}; recent_bases=BasisCache()
    for path in seeds.glob('*.json'):
        info=json.loads(path.read_bytes())
        assert info['inputs']==ih
        l,r,p,q=info['box']
        extras[l,r,F(p),F(q)]=info
    old_matrix,old_full=ref.matrix,native_simplex.discover
    current={}
    def watch(parts,m,n,p,q,t,*rest,**kwargs):
        assert t==state.TARGET
        current['box']=int(m*10000),int(n*10000),p,q
        assert current['box'][0]==m*10000 and current['box'][1]==n*10000
        return old_matrix(parts,m,n,p,q,t,*rest,**kwargs)
    class RecordingLP(WarmLP):
        def solve(self,*args,**kw):
            result=super().solve(*args,**kw)
            if result.success:
                current['primal']=np.asarray(result.x).copy()
            return result
    def checked(system,cert):
        if len(cert)!=len(system[2])+3:return None
        try:return base.certify(system,cert)
        except (AssertionError,IndexError):return None
    def insist_full(system,unused):
        box=current['box'];l,r,p,q=box
        current.pop('primal',None)
        def rank(other):
            a,b,x,y=other
            return (abs(l-a)+abs(r-b),abs((x+y)-(p+q)),abs((y-x)-(q-p)))
        donor_ids=sorted(extras,key=rank)[:14]
        candidates=[]
        for previous in donor_ids:
            record=extras[previous];code=record['dual_sha']
            raw=(seeds/(code+'.json.gz')).read_bytes();assert state.proof.sha(raw)==code
            candidates.append((json.loads(gzip.decompress(raw)),['third',code]))
        for entry in sorted(initial,key=lambda h:rank(h['box']))[:7]:
            idx=entry['donor_index']
            candidates.append(([packet['parts'][j] for j in packet['duals'][idx]],['old-packed',idx]))
        original=source_by_box[box]
        if 'dual' in original:
            original_cert=[packet['parts'][j] for j in packet['duals'][original['dual']]]
        else:original_cert=archives[original['key']][1][1]
        candidates.insert(0,(original_cert,['same-box-prior',original['key']]))
        best=None
        for cert,desc in candidates:
            u=checked(system,cert)
            if u is None:continue
            if best is None or u<best[0]:best=(u,cert,desc)
            if u<=state.TARGET:break
        if best and best[0]<=state.TARGET:
            upper,cert,desc=best
            info={'transferred':desc,'search_driver':sha}
        else:
            t0=__import__('time').monotonic()
            # Retain prior link prices but recompute all expensive local costs
            # whenever their original rounded residual no longer fits.
            local_best=None
            selected=[]
            if best:selected.append((best[1],best[2]))
            if len(original_cert)==len(system[2])+3 and (not best or original_cert is not best[1]):
                selected.append((original_cert,['same-box-prior',original['key']]))
            for c,name in candidates[1:5]:
                if len(c)==len(system[2])+3 and all(c is not s[0] for s in selected):
                    selected.append((c,name))
                    break
            for c,name in selected:
                try:price,adjusted,modes=separable.search(system,c,state.TARGET)
                except (IndexError,AssertionError):continue
                assert base.certify(system,adjusted)==price
                if local_best is None or price<local_best[0]:
                    local_best=(price,adjusted,name,modes)
                if price<=state.TARGET:break
            if local_best and local_best[0]<=state.TARGET:
                upper,cert,which,modes=local_best
                info={'fixed_prices':which,'reoptimized_groups':modes}
            else:
                # Most original tiles have comfortable full-LP slack; use
                # the smaller native assembly first. Explicit cap augmentation
                # is reserved for the separate interval repair when needed.
                upper,cert,info=old_full(system,recent_bases)
                assert base.certify(system,cert)==upper
                if upper>state.TARGET and info.get('objective',1.)<float(state.TARGET):
                    actual,refined_cert,solved=separable.search(system,cert,state.TARGET)
                    if actual<upper:
                        upper,cert=actual,refined_cert
                        info['post_solve_groups']=solved
                if local_best and local_best[0]<upper:
                    upper,cert=local_best[:2]
                    info['preferred_fixed_prices']=local_best[2]
            info['seconds']=round(__import__('time').monotonic()-t0,3)
            info['search_driver']=sha
            if best:info['best_donor_upper']=str(best[0])
        # Save each best independent proposed witness; the main driver may
        # retain an even cheaper input donor as its incumbent on this box.
        blob=gzip.compress(state.proof.jsonbytes(cert),mtime=0)
        ds=state.proof.sha(blob);dest=seeds/(ds+'.json.gz')
        if not dest.exists():state.proof.atomic(dest,blob)
        enc=state.encode_box(box)
        rid=state.proof.sha(state.proof.jsonbytes(enc))[:24]
        rec=dict(inputs=ih,box=enc,upper=str(upper),dual_sha=ds,discovery=info)
        name=seeds/(rid+'.json')
        if not name.exists() or F(json.loads(name.read_bytes())['upper'])>upper:
            state.proof.atomic(name,state.proof.jsonbytes(rec));extras[box]=rec
        # Primal points are diagnostic only and are never used for acceptance.
        if upper>state.TARGET and 'primal' in current:
            temp=samples/(rid+'.pending.npz')
            np.savez_compressed(temp,point=current['primal'])
            os.replace(temp,samples/(rid+'.npz'))
            state.proof.atomic(samples/(rid+'.json'),state.proof.jsonbytes(dict(
                box=enc,inputs=ih,upper=str(upper),objective=info.get('objective'),
                num_global=system[0].shape[1],group_width=system[2][0].shape[1],groups=len(system[2]),
                data_sha=state.proof.sha((samples/(rid+'.npz')).read_bytes()))))
        state.proof.log('Global LP' if 'transferred' not in info else 'Donor',*enc,upper,info)
        return upper,cert,info
    with ExitStack() as stack:
        stack.enter_context(patch.object(ref,'matrix',watch))
        stack.enter_context(patch.object(native_simplex,'WarmLP',RecordingLP))
        stack.enter_context(patch.object(native_simplex,'discover',insist_full))
        runpy.run_path(str(HERE/'check.py'),run_name='__main__')


if __name__=='__main__':main()
