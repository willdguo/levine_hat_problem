"""Build the standalone selected upper-band packet from a successful bridge replay."""
from collections import Counter
from fractions import Fraction as F
import gzip
import json
from pathlib import Path
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile, ZipInfo
import replay

def main():
    source=replay.BASE
    here=replay.HERE
    dest=here/'upper_bands'
    dest.mkdir(exist_ok=True)
    data=(here/'receipts.jsonl').read_bytes()
    result=json.loads((here/'summary.json').read_bytes())
    inputs=json.loads((here/'inputs.json').read_bytes())
    assert result['complete'] and not result['failures'] and result['count']==847
    assert replay.sha(data)==result['receipts_sha256']
    assert replay.sha((here/'inputs.json').read_bytes())==result['manifest_sha256']
    assert inputs['pin']==replay.PIN and F(inputs['target'])==replay.TARGET
    assert inputs['runner']==replay.sha((here/'replay.py').read_bytes())
    receipts=[json.loads(line) for line in data.splitlines()]
    receipts.sort(key=lambda x:x['index'])
    assert len(receipts)==847
    packet_bytes=(source/'certificates.zip').read_bytes()
    assert replay.sha(packet_bytes)==inputs['packet']
    with ZipFile(source/'certificates.zip') as old:
        meta=json.loads(old.read('leaves.json'))
        assert meta['selection_sha256']==inputs['selection'] and F(meta['target'])==replay.OLD
        leaves=meta['leaves']
        for i,(leaf,rec) in enumerate(zip(leaves,receipts)):
            assert rec['index']==i and rec['inputs']==result['manifest_sha256']
            assert rec['pass'] and F(rec['upper'])<=replay.TARGET
            assert (leaf['key'],leaf['method'],leaf['upper'])==(rec['key'],rec['method'],rec['old_upper'])
            l,r,p,q=rec['box'];assert (leaf['l'],leaf['r'])==(l,r)
            assert replay.moved(F(leaf['p']))==F(p) and replay.moved(F(leaf['q']))==F(q)
            leaf.update(p=p,q=q,upper=rec['upper'],receipt_sha256=replay.sha(replay.jsonbytes(rec)))
        assert Counter(v['method'] for v in leaves)==result['counts']
        selection=replay.sha(replay.jsonbytes(leaves))
        meta.update(selection_sha256=selection,target=str(replay.TARGET))
        assert meta['helpers']==inputs['helpers']
        for name,h in meta['helpers'].items():
            content=(source/name).read_bytes();assert replay.sha(content)==h
            (dest/name).write_bytes(content)
        duals={'duals/'+v['dual']+'.json.gz' for v in leaves if 'dual' in v}
        assert set(old.namelist())==duals|{'leaves.json'}
        tmp=dest/'certificates.zip.incomplete'
        with ZipFile(tmp,'w') as new:
            for name in sorted(duals|{'leaves.json'}):
                header=ZipInfo(name,date_time=(1980,1,1,0,0,0))
                if name=='leaves.json':
                    content=replay.jsonbytes(meta);header.compress_type=ZIP_DEFLATED
                else:
                    content=old.read(name);assert replay.sha(content)==name[6:-8]
                    header.compress_type=ZIP_STORED
                new.writestr(header,content)
        tmp.replace(dest/'certificates.zip')
    zip_digest=replay.sha((dest/'certificates.zip').read_bytes())
    src=(source/'verify.py').read_bytes();assert replay.sha(src)==replay.CORE
    text=src.decode()
    replacements={
        'Verify the signed threshold 1571/2500':'Verify the signed threshold 62839999/100000000',
        'TARGET = Fraction(1571, 2500)':'TARGET = Fraction(62839999, 100000000)',
        inputs['selection']:selection, inputs['packet']:zip_digest,
    }
    for old,new in replacements.items():
        assert text.count(old)==1,old
        text=text.replace(old,new)
    (dest/'verify.py').write_text(text)
    paths=['certificates.zip','verify.py',*sorted(meta['helpers'])]
    manifest=dict(pin=replay.PIN,target=str(replay.TARGET),geometry=result['domain']+['1/2','1'],
                  source_archive=inputs['archive'],selection=selection,counts=result['counts'],
                  receipt_collection=result['receipts_sha256'],files={x:replay.sha((dest/x).read_bytes()) for x in paths})
    replay.atomic(dest/'MANIFEST.json',manifest)
    print('bundle',zip_digest,'manifest',replay.sha((dest/'MANIFEST.json').read_bytes()),
          'bytes',sum((dest/p).stat().st_size for p in paths+['MANIFEST.json']))

if __name__=='__main__':main()
