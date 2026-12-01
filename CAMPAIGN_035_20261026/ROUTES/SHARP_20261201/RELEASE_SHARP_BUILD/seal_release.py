"""Bind both global acceptance modes and their tangible files to the final TeX."""
from hashlib import sha256
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import base64,json
ROOT=Path(__file__).resolve().parent

def sh(b):return sha256(b).hexdigest()
def main():
    checks=ROOT/'checks';tex=(ROOT/'levine-proof.tex').read_bytes();pdf=(ROOT/'levine-proof.pdf').read_bytes()
    meta=json.loads((ROOT/'BUILD.json').read_bytes());visual=json.loads((checks/'visual-qa.json').read_bytes())
    assert sh(tex)==meta['tex_sha256']==visual['source_sha256'] and sh(pdf)==meta['pdf_sha256']==visual['pdf_sha256']
    payload=base64.b64decode(b''.join(x[7:] for x in tex.splitlines() if x.startswith(b'%B64PY ')))
    assert sh(payload)==meta['payload_sha256'] and sh(payload).encode() in next(x for x in tex.splitlines() if x.startswith(b'%RUNPY: '))
    z=ZipFile(BytesIO(payload));index=json.loads(z.read('payload-index.json'))
    assert all(sh(z.read(n))==digest for n,digest in index['files'].items())
    reports={}
    for label,mode in [('final-stored','stored'),('final-fresh','full')]:
        log=checks/(label+'.log');p=checks/(label+'.json');out=json.loads(p.read_bytes())
        assert out['mode']==mode and out['native_inputs_regenerated']==(mode=='full')
        assert out['pin']==index['pin'] and out['raw_classes']==121 and out['post_exclusion']==112 and out['excluded']==9
        assert out['families']=={'triangle':102,'K5':3,'book':6,'seven':1}
        assert out['win']=='7/20' and out['correlation']=='2/5' and out['sharp_L']=='16/5' and out['cycle_joint']==[400,224]
        assert out['supplement_index_sha256']==sh(z.read('payload-index.json'))
        text=log.read_text()
        assert '169 positive spaces, 1288 orientations' in text
        assert json.loads(text.splitlines()[-1].removeprefix('Completed '))==out
        if mode=='full':
            assert 'Verified full at 16/5' in text or all('Verified '+k+' at 16/5' in text for k in ('quotients','low','rank6','rank7','physical'))
        reports[mode]=dict(receipt=p.name,receipt_sha256=sh(p.read_bytes()),log=log.name,log_sha256=sh(log.read_bytes()))
    result=dict(upper='7/20',lower='7/20',correlation='2/5',pin=index['pin'],offline=True,
                tex_sha256=sh(tex),pdf_sha256=sh(pdf),payload_sha256=sh(payload),index_sha256=sh(z.read('payload-index.json')),
                archive_files=index['files'],mathematical_sources=meta['tex_sections'],acceptance=reports,visual=visual)
    dest=ROOT/'RELEASE.json';tmp=dest.with_suffix('.tmp')
    tmp.write_text(json.dumps(result,sort_keys=True,indent=2)+'\n');tmp.replace(dest)
    print('Sealed',dest,sh(dest.read_bytes()))
if __name__=='__main__':main()
