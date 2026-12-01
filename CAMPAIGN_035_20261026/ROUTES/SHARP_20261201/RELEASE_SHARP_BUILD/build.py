"""Concatenate all mathematical sections and embed their complete offline replay."""
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
from io import BytesIO
from hashlib import sha256
import argparse,base64,hashlib,json,os,shutil,subprocess,tempfile,textwrap

ROOT=Path(__file__).resolve().parent
SRC=ROOT/'contributions'
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
HASH=lambda b:sha256(b).hexdigest()
MODULES={'census':('census',('raw-16-5.zip',)),
         'cycles':('cycles',('three-cycle-proof.zip',)),
         'triangles':('triangles',('run.py','balance.py','roster.json','receipt.json')),
         'books':('books',('replay.py','all_books.py','physical_book_check.py','roster.json','receipt.json')),
         'anchors':('root/anchors',('verify.py','certificates.json','certificates.verified.json')),
         'seven':('root/seven',('verify.py','geometry.py','weighted_product.py','models.json','expected.json')),
         'partition':('root/partition',('verify.py','classes.json.gz','receipt.json')),
         'upstream':('root/upstream',('upstream.py','upstream.zip'))}
SECTIONS=['introduction.tex','contributions/census/census.tex','contributions/census/rank8.tex',
          '\\section{Constraints from global maximality}','contributions/root/anchors/section.tex',
          'contributions/triangles/triangles.tex','\\section{The physical five-hat families}',
          'contributions/cycles/cycles.tex','contributions/cycles/third-class.tex',
          '\\section{Paying for high book words by their products}','contributions/books/books.tex',
          '\\section{The remaining seven-hat configuration}','contributions/root/seven/seven.tex',
          '\\section{Separation on the fixed physical interior}','contributions/root/partition/partition.tex',
          'contributions/root/closure.tex','replay.tex','contributions/root/replay_cost.tex','references.tex']

def supplement():
    files={name:(ROOT/name).read_bytes() for name in ('run_sharp.py','census_join.py')};hashes={}
    for key,(sub,names) in MODULES.items():
        for name in names:
            p=SRC/sub/name
            files[key+'/'+name]=p.read_bytes()
    listing=dict(pin=PIN,files={n:HASH(b) for n,b in sorted(files.items())})
    files['payload-index.json']=(json.dumps(listing,separators=(',',':'),sort_keys=True)+'\n').encode()
    data=BytesIO()
    with ZipFile(data,'w') as z:
        for n,b in sorted(files.items()):
            i=ZipInfo(n,(2026,12,1,0,0,0));i.compress_type=ZIP_DEFLATED;z.writestr(i,b)
    blob=data.getvalue();sig=HASH(blob)
    boot=("import sys,pathlib,base64,io,zipfile,hashlib,tempfile,subprocess;"
          "p=pathlib.Path(sys.argv[1]);b=base64.b64decode(''.join(x[7:] for x in p.read_text().splitlines() if x.startswith('%B64PY ')));"
          f"assert hashlib.sha256(b).hexdigest()=='{sig}';"
          "t=tempfile.TemporaryDirectory();z=zipfile.ZipFile(io.BytesIO(b));"
          "assert all(not pathlib.Path(n).is_absolute() and '..' not in pathlib.Path(n).parts for n in z.namelist());z.extractall(t.name);"
          "subprocess.run([sys.executable,'-B','-u',str(pathlib.Path(t.name)/'run_sharp.py'),*sys.argv[2:]],check=True)")
    encoded=base64.b64encode(blob).decode()
    text='%RUNPY: '+boot+'\n'+''.join('%B64PY '+encoded[i:i+76]+'\n' for i in range(0,len(encoded),76))
    return text,blob,listing

def main(out):
    text=(ROOT/'preamble.tex').read_text()
    inventory={}
    for src in SECTIONS:
        if src.startswith('\\'):
            text+='\n'+src+'\n';continue
        path=ROOT/src;text+='\n'+path.read_text()+'\n';inventory[src]=HASH(path.read_bytes())
    suffix,blob,spec=supplement()
    out.mkdir(parents=True,exist_ok=True);tex=out/'levine-proof.tex';tex.write_text(text+suffix)
    with tempfile.TemporaryDirectory(prefix='levine-sharp-typeset-') as temp:
        work=Path(temp);shutil.copyfile(tex,work/tex.name)
        for _ in range(3):
            p=subprocess.run(['pdflatex','-halt-on-error','-interaction=nonstopmode',tex.name],cwd=work,stdout=subprocess.PIPE)
            if p.returncode:raise RuntimeError(p.stdout.decode(errors='replace')[-2300:])
        log=(work/'levine-proof.log').read_text()
        issues=[row for row in log.splitlines() if 'Overfull' in row or 'Warning' in row]
        if issues:print('\n'.join(issues))
        shutil.copyfile(work/'levine-proof.pdf',out/'levine-proof.pdf')
    inv=dict(pin=PIN,payload_sha256=HASH(blob),tex_sections=inventory,payload_modules=spec['files'],
             tex_sha256=HASH(tex.read_bytes()),pdf_sha256=HASH((out/'levine-proof.pdf').read_bytes()))
    (out/'BUILD.json').write_text(json.dumps(inv,indent=2)+'\n')
    print('Typeset',tex,len(blob),'embedded bytes',inv['tex_sha256'])

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--out',type=Path,default=ROOT)
    main(parser.parse_args().out.resolve())
