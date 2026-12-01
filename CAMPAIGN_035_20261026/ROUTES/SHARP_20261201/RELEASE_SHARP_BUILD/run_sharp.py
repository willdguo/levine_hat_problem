"""Offline integer replay of Levine's two-player equality proof.

Default: regenerate all native catalogue stages, reprice their archived budgets,
then verify and join every physical integration module. --stored skips native
generation only. Both modes recompute the family proofs.
"""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction as F
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
from zipfile import ZipFile

HERE=Path(__file__).resolve().parent
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
LIMIT=F(16,5)
PYTHON=[sys.executable,'-B','-u']

def digest(p):return sha256(Path(p).read_bytes()).hexdigest()
def rd(path):return json.loads(Path(path).read_bytes())
def run(args, *, cwd=None):
    subprocess.run([str(x) for x in args],cwd=cwd,check=True)
def load(name,path):
    spec=importlib.util.spec_from_file_location(name,path)
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    return m
def extract(path,output):
    with ZipFile(path) as z:
        assert all(not Path(n).is_absolute() and '..' not in Path(n).parts for n in z.namelist())
        z.extractall(output)
def check_module_manifest():
    book=rd(HERE/'payload-index.json')
    assert book['pin']==PIN
    for n,s in book['files'].items():assert digest(HERE/n)==s,(n,s)
    return book

def catalogue(repo,work,mode,jobs):
    raw=work/'raw';extract(HERE/'census/raw-16-5.zip',raw)
    def stage(name,stash):
        print('Catalogue stage',name,flush=True)
        run([*PYTHON,raw/'replay.py','--repo',repo,'--work',work/stash,name],cwd=raw)
    if mode=='full' and jobs>1:
        stage('quotients','regenerated-quotients')
        stages=['low','rank6','rank7','physical']
        with ThreadPoolExecutor(max_workers=jobs) as pool:
            results=[pool.submit(stage,t,'regenerated-'+t) for t in stages]
            for job in results:job.result()
        stage('stored','integer-prices')
    else:stage(mode,'census-work')
    census=raw/'catalogue_16_5'
    from census_join import check as check_recovery
    check_recovery(census)
    outcome=rd(census/'complete.json')
    assert outcome['surviving_classes']==121 and outcome['classified_minimax_classes']==477
    rows=[]
    for label in ('through-four','rank-five','rank-six-251'):
        book=rd(census/'classes'/label/'verified.json')
        for x in book.get('values',book.get('exact_classes',[])):
            if F(x['value'])>LIMIT:
                rows.append([x['key'],x['value'],x.get('row',x.get('representative'))])
    assert len(rows)==len({row[0] for row in rows})==121
    return rows,outcome

def canonicalizer(repo,work):
    path='research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments/catalogue_reference/verify_shapes.py'
    src=work/'canonical_shapes.py'
    src.write_bytes(subprocess.check_output(['git','-C',str(repo),'show',PIN+':'+path]))
    lib=load('sharp_physical_shapes',src)
    def key(record):
        stars,mask=lib.canonical(record)
        return '-'.join(map(str,[*stars,mask]))
    return key,lib.decode

def sectors(rows,repo,work):
    print('Joining the physical records and verifying all nine exclusions',flush=True)
    rost=work/'actual-121.json';rost.write_text(json.dumps(sorted(rows)))
    lookup={k:(v,r) for k,v,r in rows};canonical,decode=canonicalizer(repo,work)
    anchors=HERE/'anchors'
    run([*PYTHON,anchors/'verify.py'],cwd=anchors)
    a=rd(anchors/'certificates.json');actual=rd(anchors/'certificates.verified.json')
    assert actual['record_count']==9
    exclusions={i['key']:i['upper'] for i in a['rows']}
    assert actual['verified']==exclusions
    for h in a['rows']:
        assert canonical(h['record'])==h['key'] and F(h['unanchored_value'])==F(lookup[h['key']][0])
        assert F(h['upper'])<=LIMIT
    run([*PYTHON,HERE/'partition/verify.py','--seven-models',HERE/'seven/models.json','--roster',rost],cwd=HERE/'partition')
    seven=rd(HERE/'seven/models.json')
    assert seven['point_exclusions']==exclusions
    remaining={k:(r,v,f) for k,(r,v,f) in seven['catalogue'].items() if k not in exclusions}
    assert all(lookup[k]==(v,r) for k,(r,v,f) in remaining.items())
    assert Counter(f for r,v,f in remaining.values())==dict(triangle=102,K5=3,book=6,seven=1)
    print('Verifying all repeated-triangle data and the continuum certificate',flush=True)
    triangle=HERE/'triangles'
    run([*PYTHON,triangle/'run.py'],cwd=triangle)
    tr=rd(triangle/'roster.json')
    assert {v['key'] for v in tr}=={k for k,x in remaining.items() if x[2]=='triangle'}
    for item in tr:
        assert canonical(item['record'])==item['key'] and F(item['value'])==F(lookup[item['key']][0])

    print('Verifying the three five-hat classes, including 624 joint comparisons',flush=True)
    cyc=work/'cycles';extract(HERE/'cycles/three-cycle-proof.zip',cyc)
    run([*PYTHON,cyc/'run.py'],cwd=cyc)
    cj=rd(cyc/'k5_103/chart.json')
    extra_key=canonical(cj['record']);assert remaining[extra_key][2]=='K5' and F(cj['value'])==F(103,32)
    orig=rd(cyc/'verified-complete.json')
    nex=rd(cyc/'k5_103/verified.json')
    assert orig['joint_cases']==400 and nex['joint_cases']==224 and nex['aligned']==36 and nex['excluded']==188
    assert sorted(F(v) for _,v,f in remaining.values() if f=='K5')==[F(103,32),F(13,4),F(13,4)]
    # The original two directed cycle models themselves are the ones verified
    # against the preceding checkout's two representatives in verify_cycles.py.
    path='research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments/catalogue_reference/oriented_shapes.json'
    pinned=json.loads(subprocess.check_output(['git','-C',str(repo),'show',PIN+':'+path]))['representatives']
    assert {canonical(h['record']) for h in pinned[11:13]}|{extra_key}=={k for k,x in remaining.items() if x[2]=='K5'}
    chart_source='research_checkpoints/levine_v2/exterior_refinements_20261128/sources_by_packet/Levine_exterior_bound_v1/experiments/cycle_loss.py'
    carrier=(cyc/'pinned-cycle-chart.py').read_bytes()
    assert carrier==subprocess.check_output(['git','-C',str(repo),'show',PIN+':'+chart_source])
    definitions={};exec(compile(carrier,'pinned-cycle-chart.py','exec'),definitions)
    for j in (0,1):assert tuple(decode(pinned[11+j]['record'])[1])==tuple(definitions['CHARTS'][j][-1])

    print('Verifying all ordered two-hub placements and the seven-hat product checks',flush=True)
    books=HERE/'books'
    regular=rd(books/'roster.json')
    assert {a['key'] for a in regular}=={k for k,x in remaining.items() if x[2]!='triangle'}
    for a in regular:
        assert (F(a['value']),a['row'])==(F(lookup[a['key']][0]),lookup[a['key']][1])
        assert (a['name'] is not None)==(remaining[a['key']][2]=='book')
    run([*PYTHON,books/'replay.py'],cwd=books)
    run([*PYTHON,HERE/'seven/verify.py'],cwd=HERE/'seven')
    return dict(raw_classes=len(rows),excluded=len(exclusions),post_exclusion=len(remaining),
                families=dict(Counter(x[2] for x in remaining.values())),cycle_joint=[400,224],
                sharp_L=str(LIMIT),correlation='2/5',win='7/20')

def main():
    if not __debug__:raise RuntimeError('Run with Python assertions enabled.')
    cli=argparse.ArgumentParser(description=__doc__);cli.add_argument('--stored',action='store_true')
    cli.add_argument('--repo',type=Path,help='Optional existing Git source. By default reconstruct pinned objects offline.')
    cli.add_argument('--jobs',type=int,choices=range(1,5),default=1,help='Independent native stages to run concurrently in full mode.')
    cli.add_argument('--receipt',type=Path,help='Optional JSON path for the terminal report.')
    a=cli.parse_args()
    spec=check_module_manifest();mode='stored' if a.stored else 'full'
    os.environ.update(OPENBLAS_NUM_THREADS='1',OMP_NUM_THREADS='1',VECLIB_MAXIMUM_THREADS='1')
    if sys.version_info<(3,10):raise RuntimeError('Python 3.10 or newer is required')
    with tempfile.TemporaryDirectory(prefix='levine-sharp-release-') as folder:
        work=Path(folder)
        # Some pinned programs spawn python3 or c++ by name. Keep the
        # caller's current Python interpreter and the macOS SDK compiler.
        toolbin=work/'toolbin';toolbin.mkdir()
        (toolbin/'python3').symlink_to(Path(sys.executable).resolve())
        if sys.platform=='darwin' and Path('/usr/bin/c++').is_file():
            (toolbin/'c++').symlink_to('/usr/bin/c++')
        os.environ['PATH']=str(toolbin)+os.pathsep+os.environ.get('PATH','')
        repo=a.repo.resolve() if a.repo else load('sharp_upstream',HERE/'upstream/upstream.py').materialize(work)
        run(['git','-C',repo,'cat-file','-e',PIN+'^{commit}'])
        print('Replay mode:',mode,'; raw inputs regenerated:',mode=='full',flush=True)
        raw,census=catalogue(repo,work,mode,a.jobs)
        verdict=sectors(raw,repo,work)
        verdict.update(pin=PIN,mode=mode,native_inputs_regenerated=mode=='full',raw_certificate=census,
                       supplement_index_sha256=digest(HERE/'payload-index.json'))
        if a.receipt:a.receipt.write_text(json.dumps(verdict,sort_keys=True,indent=2)+'\n')
        print('Completed',json.dumps(verdict,sort_keys=True),flush=True)
if __name__=='__main__':main()
