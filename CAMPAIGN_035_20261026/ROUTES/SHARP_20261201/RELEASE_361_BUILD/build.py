"""Typeset the final 361/112 proof and embed its complete finite replay."""
import base64,hashlib,io,json,re,subprocess,tempfile,textwrap
from pathlib import Path
from fractions import Fraction as F
from decimal import Decimal
from zipfile import ZIP_DEFLATED,ZipFile,ZipInfo

HERE=Path(__file__).resolve().parent
def tex(value):
    f=F(value)
    return r'\ensuremath{\frac{'+str(f.numerator)+'}{'+str(f.denominator)+'}}'
def bundle():
    out=io.BytesIO()
    with ZipFile(out,'w') as z:
        for path in sorted((HERE/'physical_helpers').iterdir()):
            if path.is_file():
                spec=ZipInfo(path.name,(2026,12,1,0,0,0));spec.compress_type=ZIP_DEFLATED
                z.writestr(spec,path.read_bytes())
    data=out.getvalue();sha=hashlib.sha256(data).hexdigest()
    launcher=("import sys,pathlib,base64,io,zipfile,hashlib,tempfile,subprocess;"
              "p=pathlib.Path(sys.argv[1]);b=base64.b64decode(''.join(x[7:] for x in p.read_text().splitlines() if x.startswith('%B64PY ')));"
              f"assert hashlib.sha256(b).hexdigest()=='{sha}';"
              "t=tempfile.TemporaryDirectory();z=zipfile.ZipFile(io.BytesIO(b));"
              "assert all(pathlib.Path(n).name==n for n in z.namelist());z.extractall(t.name);"
              "subprocess.run([sys.executable,'-B','-u',str(pathlib.Path(t.name)/'run_bundle.py'),*sys.argv[2:]],check=True)")
    return '%RUNPY: '+launcher+'\n'+''.join('%B64PY '+x+'\n' for x in textwrap.wrap(base64.b64encode(data).decode(),76))

def main():
    ell=F(361,112);upper=F(1,4)+ell/32;gap=upper-F(7,20)
    assert upper==F(1257,3584) and gap==F(13,17920)
    inputs=dict(ELL=tex(ell),UPPER=tex(upper),GAP=tex(gap),SCORE=tex(ell),DECIMAL=format(Decimal(upper.numerator)/Decimal(upper.denominator),'f')[:12],
                TOTAL=tex(15*ell/8),DIST=tex(F(31,2)-15*ell/4),DOUBLE=tex(2*ell),
                CENSUS=(HERE/'census.tex').read_text(),TRIANGLE=(HERE/'triangle_entropy.tex').read_text(),
                CYCLE=(HERE/'cycle_orbit.tex').read_text(),BOOK=(HERE/'product.tex').read_text())
    text=(HERE/'paper.template.tex').read_text()
    for key,s in inputs.items(): text=text.replace('@@'+key+'@@',s)
    for token,name in [('LOWCOUNTS','low_counts.tex'),('HIGHCOUNTS','high_counts.tex'),('QUOTIENTS','quotients.tex')]:
        text=text.replace('@@'+token+'@@',(HERE/name).read_text().strip())
    assert '@@' not in text
    source=HERE/'levine-bound.tex';source.write_text(text+bundle())
    with tempfile.TemporaryDirectory(prefix='levine-final-pdf-') as folder:
        tmp=Path(folder);(tmp/source.name).write_bytes(source.read_bytes())
        for _ in (1,2):
            subprocess.run(['pdflatex','-halt-on-error','-interaction=nonstopmode',source.name],cwd=tmp,stdout=subprocess.DEVNULL,check=True)
        log=(tmp/'levine-bound.log').read_text()
        issues=[line for line in log.splitlines() if 'Overfull' in line or 'Warning' in line]
        if issues:print('\n'.join(issues))
        (HERE/'levine-bound.pdf').write_bytes((tmp/'levine-bound.pdf').read_bytes())
if __name__=='__main__': main()
