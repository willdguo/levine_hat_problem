"""Construct a new immutable leaf bank, reusing old duals only after new exact pricing."""
from collections import Counter
from datetime import datetime,timezone
from fractions import Fraction as F
from functools import partial
from hashlib import sha256
import gzip
import json
import os
from pathlib import Path
import pickle
import sys
import warnings

import geometry
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE/"far_bands"))
import verify as proof
OLD_SHA="18c660694d364b43ac751d729a9cf8f2965c5cedc042b2aa811ff734797cc577"
PROFILE="912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"


def data(obj):
    return (json.dumps(obj,separators=(",",":"),sort_keys=True)+'\n').encode()


def log(message):
    line=f"{datetime.now(timezone.utc).isoformat(timespec='seconds')} {message}"
    print(line,flush=True)
    with (HERE/"build.log").open("a") as f:print(line,file=f,flush=True)


def object_id(band,row):
    return sha256(data([band,row.get('root'),row['kind'],row['l'],row['r'],row['p'],row['q']])).hexdigest()[:24]


def main():
    for key in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):os.environ[key]='1'
    source=HERE.parent/"MILESTONE_02_DRAFT/replay/far_bands/certificates.json"
    old=json.loads(proof.pin(source,OLD_SHA));assert F(old['target'])==geometry.OLD
    work=Path(sys.argv[1]).resolve()
    ex=work/'tree'/proof.CHECKPOINT/'sources_by_packet/Levine_affine_upper_bound_v1/experiments'
    sys.path.insert(0,str(ex))
    profiles=pickle.loads(proof.pin(work/'profiles.pkl',PROFILE))
    geo,base,banks,make=proof.systems(ex,profiles)
    import scipy.optimize
    scipy.optimize.linprog=partial(scipy.optimize.linprog,options={'threads':1})
    warnings.filterwarnings('ignore',message='Unrecognized options detected.*threads')
    target=proof.TARGET;assert target==geometry.TARGET
    duals=dict(old['duals'])
    output={b:[] for b in proof.ARCHIVES};pending=[]
    counts=Counter()
    def consider(band,row):
        l,r,p,q=row['l'],row['r'],F(row['p']),F(row['q'])
        kind=row['kind'];m=F(l,10000)
        if kind=='thin':return max(F(5,8),F(313,500)+(q-F(1,2))/4),None,None
        if kind=='paid':return max(F(5,8),F(17,16)-(m+p)/4),None,None
        (mode,width),node=banks[band][row['root']]
        assert mode in (25,36) and node[0]=='dual'
        mat=make(l,r,p,q,mode,width,kind)
        cert=node[1] if kind=='archive' else duals[row['dual']]
        try:u=base.certify(mat,cert)
        except (IndexError,AssertionError):u=None
        return u,mat,cert
    def accept(band,row,upper):
        assert upper<=target
        r=dict(row,upper=str(upper));output[band].append(r);return r
    for band,orig in old['bands'].items():
        rows=geometry.adjusted(band,orig)
        _,lo,_,hi,_,_=proof.ARCHIVES[band]
        geo.check_cover([(x['l'],x['r'],F(x['p']),F(x['q'])) for x in rows],target,lo,hi,allow_overlaps=True)
        rows.sort(key=lambda x:(x['l'],x['r'],x.get('root',''),F(x['p'])))
        log(f"Checking original {len(rows)} clipped/enlarged candidates in {band}")
        for row in rows:
            upper,_,_=consider(band,row)
            if upper is not None and upper<=target:accept(band,row,upper)
            else:pending.append((band,row))
            counts[band]+=1
            with (HERE/"first_pass.jsonl").open("ab") as f:
                f.write(data(dict(band=band,id=object_id(band,row),box=[row['l'],row['r'],row['p'],row['q']],
                                  kind=row['kind'],upper=str(upper) if upper is not None else 'incompatible',target=str(target))))
        log(f"{band} exact first pass: {sum(x[0]==band for x in pending)} residual misses")
    log(f"{len(pending)} roots requiring repairs")
    repairs=[]
    def fix(band,row,depth):
        p,q=F(row['p']),F(row['q']);l,r=row['l'],row['r']
        assert row['kind'] not in ('thin','paid')
        old_bound,mat,_=consider(band,row)
        if old_bound is not None and old_bound<=target:
            accept(band,row,old_bound);return True
        # A density bisection may certify both children with the already stored
        # vector; their application is independently checked on each new box.
        mid=(p+q)/2
        halves=[dict(row,p=str(a),q=str(b)) for a,b in ((p,mid),(mid,q))]
        pair_bounds=[consider(band,x)[0] for x in halves]
        if all(v is not None and v<=target for v in pair_bounds):
            for x,v in zip(halves,pair_bounds):accept(band,x,v)
            repairs.append(dict(band=band,original=object_id(band,row),kind='density-bisection',
                                upper=str(max(pair_bounds)),children=[object_id(band,x) for x in halves]))
            return True
        proposed=base.discover(mat);upper=base.certify(mat,proposed)
        if upper<=target:
            i=sha256(data(proposed)).hexdigest();duals[i]=proposed
            x=dict(row,kind='custom' if row['kind']=='archive' else row['kind'],dual=i)
            accept(band,x,upper)
            repairs.append(dict(band=band,original=object_id(band,row),kind='native rediscovery',upper=str(upper),dual=i))
            return True
        # The rows and auxiliary dimensions above have not changed family.
        # Record the failed exact certificate before refining another scalar.
        with (HERE/"failed_extended.jsonl").open("ab") as f:
            f.write(data(dict(band=band,row=row,depth=depth,old=str(old_bound),optimized=str(upper),target=str(target))))
        if depth>=4:return False
        if depth%2 and r-l>1:
            k=(l+r)//2;halves=[dict(row,r=k),dict(row,l=k)]
        return all(fix(band,x,depth+1) for x in halves)
    missed=[]
    for band,row in pending:
        good=fix(band,row,0)
        if not good:missed.append(dict(band=band,row=row))
        log(f"Repair {band} {object_id(band,row)}: {'pass' if good else 'open'}")
    (HERE/"repair_summary.json").write_bytes(data(dict(target=str(target),first_failures=len(pending),repairs=repairs,pending=missed)))
    if missed:return
    for b,rows in output.items():
        _,lo,_,hi,_,_=proof.ARCHIVES[b]
        geo.check_cover([(x['l'],x['r'],F(x['p']),F(x['q'])) for x in rows],target,lo,hi,allow_overlaps=True)
    used={row['dual'] for rows in output.values() for row in rows if 'dual' in row}
    assert used<=duals.keys()
    packet=dict(pin=proof.PIN,target=str(target),duals={k:duals[k] for k in sorted(used)},bands=output)
    compressed=gzip.compress(data(packet),mtime=0)
    (HERE/'far_bands/certificates.json.gz').write_bytes(compressed)
    log(f"Complete geometry and candidate checks. {len(used)} stored duals, {len(compressed)} bytes, {sha256(compressed).hexdigest()}")


if __name__=="__main__":main()
