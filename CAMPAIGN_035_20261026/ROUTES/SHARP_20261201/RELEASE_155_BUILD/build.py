"""Build the portable proof from versioned mathematical components."""
from fractions import Fraction as F
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
from decimal import Decimal,getcontext
from io import BytesIO
import base64
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import textwrap

DIR=Path(__file__).resolve().parent
BASE=DIR.parent/'deficit/catalogue_twolevel'
def tex(f):
    v=F(f)
    return r'\ensuremath{\frac{'+str(v.numerator)+'}{'+str(v.denominator)+'}}'
def generate(boundary=False,output_dir=DIR,product=True,entropy=False):
    cert=json.loads((BASE/'verified.json').read_bytes())
    if boundary:
        case=DIR.parent/'boundary_155'
        cert={'cutoff':'155/48','upper':'241483/688128','pooled_book':'69451/21504'}
    if product:
        assert boundary
        cert={'cutoff':'155/48','upper':'68993/196608','pooled_book':'19841/6144'}
    if entropy:
        assert product
        cert={'cutoff':'155/48','upper':'539/1536','pooled_book':'155/48'}
    ell=F(cert['cutoff']);L=F(1447,448);upper=F(cert['upper']);E=F(cert['pooled_book'])
    assert boundary or (ell,upper)==(F(108511,33600),F(12074491,34406400))
    inp={'ELL':tex(ell),'UPPER':tex(upper),'SCORE':tex(E),'GAP':tex(upper-F(7,20)),
         'DECIMAL':format(Decimal(upper.numerator)/Decimal(upper.denominator),'f')[:12],
         'DROP':tex(L-ell),'TOTAL':tex(15*ell/8),'DIST':tex(F(31,2)-15*ell/4),'DOUBLE':tex(2*ell),
         'CYCLEEND':r'For \(4\le c<19/4\), use \(d_0-x-E-15K/4>x/16=xF(4)\). For \(c\ge19/4\) the average is at most \(\ell+xF(19/4)/2=\ell+5x/256<L\).',
         'CENSUS':(DIR/'census.tex').read_text(),'BOOK':(DIR/'pooled.tex').read_text()}
    source=(DIR/'paper.template.tex').read_text()
    if boundary:
        prefix,_,_=inp['BOOK'].partition(r'\paragraph{Simultaneous prices.}')
        prefix=prefix.replace(r'\max\{L,\ell+(C-\ell)/32\}',r'\ell+(C-\ell)/32')
        inp['BOOK']=prefix+(DIR/'matching.tex').read_text()
        inp['CENSUS']=inp['CENSUS'].replace('13,606,811','13,606,971').replace('leaving 767 records','leaving 769 records. Two additional rows have direct integer-price ceilings \(239/76\) and \(205/64\), so they are excluded. The other 767 records lie').replace('7,216,971','7,247,797')
        inp['CYCLEEND']=r'For \(4\le c<9/2\) use \(d_0-x-E-7K/2>x/16=xF(4)\). For \(c\ge9/2\) the average is at most \(\ell+xF(9/2)/2=\ell+3x/128\).'
        source=source.replace(r'and cycle estimates this gives',r'and cycle estimates this gives').replace(r'bound is \(\E B\le L\)',r'bound is \(\E B\le\ell+3x/128<\ell+(C-\ell)/32\)')
        source=source.replace(r'\E B\le\ell+x/128<L',r'\E B\le\ell+x/128<\ell+(C-\ell)/32')
        source=source.replace('combines four sampling tests for','uses simultaneous frequency tests and a weighted bipartite matching for')
        source=source.replace('two charts that disagree in different exterior slots must have compensating deficits.','incompatible charts have compensating deficits and all compatible changes can be paid by fields with fixed physical leaves.')
        source=source.replace('Python 3, Git','Python 3 with NumPy, Git')
        source=source.replace('the graph catalogue, its prices and the rational endpoint','the graph catalogue, its prices, the joint book configurations and the rational endpoint')
    if product:
        inp['BOOK']=(DIR/'product.tex').read_text()
        start=source.index(r'\paragraph{Five-cycle.}')
        end=source.index('@@BOOK@@',start)
        source=source[:start]+(DIR/'cycle_orbit.tex').read_text()+'\n'+source[end:]
        source=source.replace(r'\E B\le\ell+x/128<\ell+(C-\ell)/32',r'\E B\le\ell+x/128')
        source=source.replace('uses simultaneous frequency tests and a weighted bipartite matching for the nine-vertex book graph. Near the critical score, incompatible charts have compensating deficits and all compatible changes can be paid by fields with fixed physical leaves.','uses the physical losses of two book charts to bound their product exterior. Its deficit compensates the excess of the original exteriors. An independent orbit calculation controls the five-cycle, leaving the repeated triangle as the limiting case.')
        source=source.replace('the joint book configurations and the rational endpoint','the cycle orbit and book product comparisons, and the rational endpoint')
    if entropy:
        source=source[:source.index(r'\paragraph{Triangle.}')]+(DIR/'triangle_entropy.tex').read_text()+'\n'+source[source.index(r'\paragraph{Five-cycle.}'):]
        source=source.replace(r'M=13/4,\quad C=727/224,\quad L=C-1/64=1447/448,\quad'+
                              '\n'+r' \ell=@@ELL@@,\qquad H=L-\ell=@@DROP@@ .',
                              r'M=13/4,\qquad C=727/224,\qquad \ell=@@ELL@@.')
        source=source.replace('An independent orbit calculation controls the five-cycle, leaving the repeated triangle as the limiting case.', 'For repeated triangles, selecting physical hats by weight gives an equal-sign event at least as probable as the whole upper tail. A five-bin orbit calculation settles the remaining cycles.')
        source=source.replace('the cycle orbit and book product comparisons','the triangle probability comparison, cycle orbit and book product estimates')
    source=source.replace('enumerate covers of all positions by distinct vertex-star instances with multiplicity two at each position; test the generated cut space and the signed orientations.', 'enumerate physical vertex stars whose multiset covers each position twice, then test the generated cut space and the signed orientations.')
    for k,v in inp.items():source=source.replace('@@'+k+'@@',v)
    assert '@@' not in source
    files={k:(BASE/k).read_bytes() for k in ('constants.py','replay.py','lower.py')}
    files['expected.json']=(BASE/'verified.json').read_bytes()
    files['run_bundle.py']=(DIR/'run_bundle.py').read_bytes()
    if boundary:
        files={k:(case/k).read_bytes() for k in ('scan.py','extra_prices.json')}
        receipt=case/'verified.json'
        if not receipt.exists():receipt=case/'receipt.json'
        files['expected.json']=receipt.read_bytes()
        for k in ('book_triples.py','book_overlap_exhaust.py'):
            files[k]=(BASE.parent/k).read_bytes()
        files['book_expected.json']=(BASE.parent/'book_overlap_exhaust.json').read_bytes()
        files['constants.py']=(BASE/'constants.py').read_bytes()
        files['run_bundle.py']=(DIR/'run_155.py').read_bytes()
    if product:
        files={p.name:p.read_bytes() for p in (DIR/'physical_helpers').iterdir() if p.is_file()}
        files['run_bundle.py']=(DIR/('run_entropy.py' if entropy else 'run_products.py')).read_bytes()
    out=BytesIO()
    with ZipFile(out,'w') as z:
        for name,data in sorted(files.items()):
            i=ZipInfo(name,(2026,12,1,0,0,0));i.compress_type=ZIP_DEFLATED;z.writestr(i,data)
    blob=out.getvalue();hashval=hashlib.sha256(blob).hexdigest()
    launch=("import sys,pathlib,base64,io,zipfile,hashlib,tempfile,subprocess;"
            "p=pathlib.Path(sys.argv[1]);b=base64.b64decode(''.join(x[7:] for x in p.read_text().splitlines() if x.startswith('%B64PY ')));"
            f"assert hashlib.sha256(b).hexdigest()=='{hashval}';"
            "t=tempfile.TemporaryDirectory();z=zipfile.ZipFile(io.BytesIO(b));"
            "assert all(pathlib.Path(n).name==n for n in z.namelist());z.extractall(t.name);"
            "subprocess.run([sys.executable,'-B','-u',str(pathlib.Path(t.name)/'run_bundle.py'),*sys.argv[2:]],check=True)")
    source+='%RUNPY: '+launch+'\n'+''.join('%B64PY '+x+'\n' for x in textwrap.wrap(base64.b64encode(blob).decode(),76))
    dest=output_dir/'levine-bound.tex';dest.write_text(source)
    return dest

def compile_tex(dest):
    with tempfile.TemporaryDirectory(prefix='levine-release-build-') as folder:
        tmp=Path(folder);shutil.copy(dest,tmp/dest.name)
        for i in range(2):
            subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error',dest.name],cwd=tmp,stdout=subprocess.DEVNULL,check=True)
        log=(tmp/'levine-bound.log').read_text();print('\n'.join(x for x in log.splitlines() if 'Overfull' in x or 'Warning' in x))
        shutil.copyfile(tmp/'levine-bound.pdf',dest.with_suffix('.pdf'))

if __name__=='__main__':compile_tex(generate(True,product='--matching-fallback' not in sys.argv,entropy=('--entropy' in sys.argv or (DIR/'ENTROPY').exists()) and '--prior-triangle' not in sys.argv and '--matching-fallback' not in sys.argv))
