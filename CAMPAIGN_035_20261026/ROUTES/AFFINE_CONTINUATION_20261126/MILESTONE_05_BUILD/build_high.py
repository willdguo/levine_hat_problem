"""Pack the verified 201/320 upper-wing selection, without search code or logs."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import gzip,hashlib,json
from zipfile import ZipFile

BUILD=Path(__file__).resolve().parent
CONT=BUILD.parent
OUT=BUILD/'high_bands'
RUN=CONT/'far/third_upper_delegated'
WINGS=CONT/'wings/third'
OLD=CONT/'MILESTONE_02_DRAFT/replay/upper_bands/certificates.zip'
RECORD='32f09fe321202fdf7bdc6fcd7563ee8db871010a4a76f4b5c2fb515aa6b714f4'
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
OLD_SHA='28322689471b0830ab602cc9b2d1193692e24a95e040605bc88734c267256e60'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def content(value):
    return (json.dumps(value,sort_keys=True,separators=(',',':'))+'\n').encode()


def main():
    assert __debug__
    record=(RUN/'complete.json').read_bytes()
    assert sha(record)==RECORD and sha(OLD.read_bytes())==OLD_SHA
    proof=json.loads(record)
    assert proof['complete_geometry'] and proof['target']=='201/320' and proof['domain']==[8775,8900,'1/2','1']
    assert len(proof['selected'])==752 and len(proof['local_leaves'])==594
    helpers={p.stem:p for p in (CONT/'bridge_upper_628391/high_bands/rows').glob('*.py')}
    for name in ('pd_kernel','matched_cut_rows','raw_signed_cut','common_score'):
        helpers[name]=RUN/(name+'.py')
    helpers['common_local']=CONT/'matched/third/experimental/common_local.py'
    source_hashes={}
    for name,path in sorted(helpers.items()):
        data=path.read_bytes();source_hashes[name]=sha(data)
        (OUT/'rows'/(name+'.py')).write_bytes(data)
    assert source_hashes['joint_oriented_rows']=='b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57'
    leaves=[];parts=[];part_index={};certs=[];cert_index={}
    def intern(bits,expected):
        assert sha(bits)==expected
        if expected in cert_index:return cert_index[expected]
        ix=[]
        for part in json.loads(gzip.decompress(bits)):
            part_key=tuple((i,w) for i,w in part)
            if part_key not in part_index:
                part_index[part_key]=len(parts);parts.append(part)
            ix.append(part_index[part_key])
        cert_index[expected]=len(certs);certs.append(ix)
        return cert_index[expected]
    with ZipFile(OLD) as prior:
        old=json.loads(prior.read('leaves.json'))['leaves']
        for h in proof['selected']:
            src=h['source'];n=h['index'];oldleaf=old[n]
            assert h['key']==oldleaf['key'] and F(h['upper'])<=F(201,320)
            file=RUN/h['source_receipt'] if src=='local' else WINGS/h['source_receipt']
            rep=file.read_bytes();assert sha(rep)==h['receipt_sha256']
            original=json.loads(rep)
            for name in ('key','l','r','p','q','method','upper'):
                assert h[name]==original[name]
            leaf={name:h[name] for name in ('key','l','r','p','q','method','upper')}
            leaf['source_box']=[oldleaf[x] for x in ('l','r','p','q')]
            if 'mode' in oldleaf:leaf['source_mode']=[oldleaf['mode'],oldleaf['width']]
            if 'mode' in h:leaf['mode']=[h['mode'],str(h['width'])]
            leaf['receipt']=h['receipt_sha256']
            leaf['denominator']=h.get('denominator',2**22)
            leaf['families']=h.get('new_row_families',[])
            if h.get('dual'):
                folder=RUN if src=='local' else WINGS/src
                bits=(folder/h['dual']).read_bytes()
                leaf['certificate']=intern(bits,h['dual_sha'])
            elif h.get('source_dual'):
                digest=h['source_dual'];assert digest==oldleaf['dual']
                leaf['certificate']=intern(prior.read('duals/'+digest+'.json.gz'),digest)
            else:
                assert h['method'] in ('archive','thin','paid')
            leaves.append(leaf)
    counts=dict(Counter(h['method'] for h in leaves))
    fam=dict(Counter(f for h in leaves for f in h['families']))
    assert counts==proof['methods']
    assert fam=={'joint-oriented':535,'pd-joint':44,'matched-cut':229,'raw-signed':118,'common-window':133}
    result=dict(pin=PIN,target='201/320',source_record=RECORD,domain=[8775,8900,'1/2','1'],
                methods=counts,active_families=fam,helpers=source_hashes,leaves=leaves,multipliers=parts,certificates=certs)
    data=gzip.compress(content(result),compresslevel=9,mtime=0)
    (OUT/'certificates.json.gz').write_bytes(data)
    print('bundle SHA',sha(data),'leaves',len(leaves),'separate duals',len(certs),'unique multiplier lists',len(parts),'bytes',len(data))
if __name__=='__main__':
    main()
