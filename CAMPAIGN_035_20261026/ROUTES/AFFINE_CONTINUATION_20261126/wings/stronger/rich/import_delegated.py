"""Copy verified immutable evidence from the two disjoint delegated sources."""
import argparse,gzip,json,sys
from fractions import Fraction as F
from pathlib import Path
import model as m


def ingest(which):
    if which=='central':assignment=m.HERE/'central-delegated.json';origin=m.CONT/'central/upper_delegated';directory=origin/'leaves'
    else:assignment=m.HERE/'sparse-delegated.json';origin=m.CONT/'far/upper_delegated';directory=origin/'receipts'
    target=json.loads(assignment.read_bytes());allowed=set(target['keys'])
    assert len(allowed)==target['count'] and F(target['target'])==m.T
    proof=origin/('verified.json' if which=='central' else 'complete.json');assert proof.is_file(),f'Awaiting {proof}'
    proofsha=m.common.sha(proof.read_bytes());identity=m.common.sha((m.HERE/'inputs.json').read_bytes())
    imported=[];m.DATA.mkdir(exist_ok=True)
    for source in sorted(directory.glob('*.json')):
        raw=source.read_bytes();h=json.loads(raw);assert h['key'] in allowed and h['identity']==identity
        if 'upper' not in h or F(h['upper'])>m.T:continue
        assert h['method'] in ('rich','paid','thin')
        file='from-'+which+'-'+source.name
        h.update(inherited_from=which,inherited_hash=m.common.sha(raw),inherited_verification=proofsha)
        if h.get('dual'):
            assert Path(h['dual']).name==h['dual'];packed=(directory/h['dual']).read_bytes();assert m.common.sha(packed)==h['dual_sha']
            nd='from-'+which+'-'+h['dual'];df=m.DATA/nd
            if df.exists():assert m.common.sha(df.read_bytes())==h['dual_sha']
            else:m.common.atomic(df,packed)
            h['dual']=nd
        path=m.DATA/file;raw=m.common.jsonbytes(h)
        if path.exists():assert path.read_bytes()==raw
        else:m.common.atomic(path,raw)
        imported.append([file,m.common.sha(raw)])
    m.common.atomic(m.HERE/('imported-'+which+'.json'),m.common.jsonbytes(dict(assignment=m.common.sha(assignment.read_bytes()),verification=proofsha,leaves=imported)))
    print('Imported',which,len(imported),'receipts for',len(allowed),'original keys',proofsha,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('source',choices=['central','sparse']);o=ap.parse_args();ingest(o.source)
