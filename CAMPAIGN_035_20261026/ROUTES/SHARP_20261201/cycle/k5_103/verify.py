"""Certify the sharp orbit checks for the 103/32 K5 and all old/new merged-bin identifications."""
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import sys,json,gzip
import tape,multi_joint as m
HERE=Path(__file__).resolve().parent
def verify():
    priced=[];impossible=[]
    for a in range(1,16):
        alt=HERE/f'cross-a{a}.json'
        if alt.is_file():
            h=json.loads(alt.read_bytes());cells=dict(zip([x for x in tape.xs if min(x)!=max(x)],h['cells'],strict=True));k,u=tape.certify(a,h['choice'],h['weights'],cells)
        else:
            h=json.loads((HERE/f'a{a}.json').read_bytes());k,u=tape.certify(a,h['choice'],h['weights'])
        assert k==h['kind'] and str(u)==h['upper'] and u<=F(2,5)
        if k=='impossible':impossible.append(a);continue
        priced.append(u)
        *_,labels,_=tape.data(a,0);mer=any((x^y)==a for x in labels for y in labels if x!=y)
        hats={v for i,e in enumerate(tape.EDGE,1) if not (a&i).bit_count()%2 for v in e}
        assert len(hats)==(4 if mer else 5)
        if mer:assert a in (1,2,6,12)
    assert impossible==[4,5,7,8,9,14]
    m.run(verify=True)
    recs=[v for a in (1,2,6,12) for v in json.loads(gzip.decompress((HERE/'joint-certs'/f'a{a}.json.gz').read_bytes()))]
    assert len(recs)==224 and all(v['status'] in ('aligned','excluded') for v in recs)
    files=['chart.json','tape.py','joint.py','multi_joint.py','verify.py','THEOREM.tex']+[f'a{a}.json' for a in range(1,16)]+[f'cross-a{a}.json' for a in (1,6)]+[f'joint-certs/a{a}.json.gz' for a in (1,2,6,12)]
    data=dict(pin=m.jc.PIN,raw_value='103/32',cutoff='16/5',all_normals=15,excluded_normals=impossible,max_local_ray=str(max(priced)),joint_cases=224,aligned=sum(x['status']=='aligned' for x in recs),excluded=sum(x['status']=='excluded' for x in recs),original_two_cycle_proof='b7b39928a69d4d8a19f48eb5e48108f083004ae213125b6000e79b4db7ca9e56',files={n:sha256((HERE/n).read_bytes()).hexdigest() for n in files},conditional_statement='If all good extensions are among these three oriented K5 charts then w<=2/5')
    out=HERE/'verified.json';out.write_text(json.dumps(data,indent=2)+'\n');print(sha256(out.read_bytes()).hexdigest())
if __name__=='__main__':verify()
