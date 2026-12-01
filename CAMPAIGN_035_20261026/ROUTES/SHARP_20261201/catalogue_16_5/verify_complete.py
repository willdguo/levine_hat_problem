"""Check complete rank coverage, frozen class multiplicities, and exact minimax prices."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
from tempfile import TemporaryDirectory
import gzip
import hashlib
import json
import subprocess
import classify
import native
import progress
import quotients

ROOT=native.HERE
def read(path):return json.loads(path.read_bytes())
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    state=progress.summary(ROOT)
    assert all(not r["missing"] for r in state["ranks"].values())
    ledger=read(ROOT/"quotients/quotient-receipts.json")
    assert ledger['pin']==native.PIN
    for item in ledger['ranks']:
        table=(ROOT/"quotients"/item['file']).read_bytes()
        assert hashlib.sha256(table).hexdigest()==item['sha256']
        quotients.verify(item['rank'],table,item['orbits'])
    assert [e["orbits"] for e in ledger["ranks"]]==[12,130,1522,5952,4349,648,37,1]
    assert (ROOT/"quotients/quotient-rank-8.data").read_text().strip()=="8 864 1 2 4 8 16 32 64 1920"
    subprocess.run(["python3","-B",str(ROOT.parent/"catalogue/analytic/verify_rank8.py")],check=True)
    classmap={};seen={};totals={}
    with TemporaryDirectory(prefix="sharp-final-shapes-") as scratch:
        sh=classify.canon_module(Path(scratch))
        canonical=lambda r:classify.key(sh,r)
        for z in json.loads(native.source(classify.ORIGINAL))['representatives']:
            sh.check_value(z);seen[canonical(z['record'])]=F(*z['value'])
        for z,old in zip(read(classify.BASELINE/"boundary_prices.json"),classify.verify_boundary.bank(),strict=True):
            assert z['record']==old['record']
            lo,hi=classify.verify_boundary.check(z)
            assert lo==hi==F(z['value'])
            seen[canonical(z['record'])]=hi
        for label,ranks in [('through-four',range(1,5)),('rank-five',range(5,6))]:
            path=ROOT/'classes'/label
            result=read(path/'verified.json')
            raw=[]
            for rank in ranks:
                for x in sorted((ROOT/'shards').glob(f'r{rank}-*/receipt.json')):
                    receipt=read(x);f=x.parent/'physical.data'
                    assert result['shards'][x.parent.name]==receipt['sha256']==sha(f)
                    raw+=f.read_text().splitlines()
            counts=Counter(map(canonical,raw))
            assert len(counts)==result['classes'] and len(raw)==result['records']
            assert counts=={v['key']:v['count'] for v in result['values']}
            for v in result['values']:
                key=v['key'];value=F(v['value']);assert canonical(v['row'])==key and key not in classmap
                if v['source']=='new':
                    c=read(path/'new'/(key+'.json'))
                    lo,hi=classify.verify_boundary.check(c)
                    assert lo==hi==value and canonical(c['record'])==key
                else:
                    assert seen[key]==value
                classmap[key]=value
            totals[label]=(len(raw),len(counts),sum(F(v['value'])>F(16,5) for v in result['values']))
        r6bad=[p.parent for p in (ROOT/'shards').glob('r6-*/rank6-receipt.json') if read(p)['surviving_physical_spaces']]
        assert len(r6bad)==1 and r6bad[0].name=='r6-00240-00255'
        folder=r6bad[0];high=read(folder/'rank6-receipt.json')
        assert all(x['quotient']==251 for x in high['surviving_physical_spaces'])
        assert len(high['surviving_physical_spaces'])==169
        recovery=read(folder/'recovery.json')
        assert recovery['cover_sha256']==high['files']['pending-covers.data'] and recovery['sha256']==sha(folder/'recovered.data')
        counts=Counter(map(canonical,(folder/'recovered.data').read_text().splitlines()))
        price=ROOT/'classes/rank-six-251';r6=read(price/'verified.json')
        assert r6['source_sha']==recovery['sha256'] and recovery['count']==sum(counts.values())==1288
        assert counts=={x['key']:x['multiplicity'] for x in r6['exact_classes']}
        for row in r6['exact_classes']:
            key=row['key'];f=price/'minimax'/(key+'.json.gz')
            assert sha(f)==row['certificate_sha'] and canonical(row['representative'])==key and key not in classmap
            c=json.loads(gzip.decompress(f.read_bytes()))
            lo,hi=classify.verify_boundary.check(c)
            assert canonical(c['record'])==key and lo==hi==F(row['value'])
            classmap[key]=hi
        totals['rank-six']=(sum(counts.values()),len(counts),sum(F(v['value'])>F(16,5) for v in r6['exact_classes']))
    hist=Counter(str(v) for v in classmap.values() if v>F(16,5))
    assert sum(hist.values())==121 and len(classmap)==477
    assert totals=={'through-four':(1466,334,111),'rank-five':(219,109,6),'rank-six':(1288,34,4)}
    assert not state['ranks'][7]['unpriced']
    prices=read(ROOT/'high-price-replay.json')
    assert prices['totals']=={'6':[24029,537],'7':[3599,0]}
    out=dict(pin=native.PIN,strict_threshold='16/5',surviving_classes=121,classified_minimax_classes=len(classmap),physical_canonical_counts=totals,strict_histogram=dict(sorted(hist.items(),key=lambda it:F(it[0]),reverse=True)),rank_orbits=[e['orbits'] for e in ledger['ranks']],high_price_replay=sha(ROOT/'high-price-replay.json'))
    quotients.put(ROOT/'complete.json',(json.dumps(out,sort_keys=True,indent=2)+'\n').encode())
    print(json.dumps(out,sort_keys=True),flush=True)
if __name__=='__main__':
    assert __debug__
    main()
