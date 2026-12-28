"""Rebuild failed history shard zero while retaining the original chart and index interfaces."""
from pathlib import Path
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tarfile
import time

from history_segments import check, generate, GROUPS, HELPER, UNSIGNED

HERE=Path(__file__).resolve().parent
MANIFEST=HERE/'ci_historyfix.tsv'
REPLAY=Path('.lake/replay')
LIB=Path('.lake/build/lib/lean')
WORK=Path('.lake/histfix')
os.environ['REPLAY_SHARD']='0'
import ci_history as h
import ci_branches as base
import history_pack
IMPORTS=re.compile(r'(?m)^import ([\w.]+)$')
BAD=re.compile(r'\b(?:sorry|sorryAx|admit|axiom|native_decide|unsafe|ofReduceBool)\b')
CONFIG=['lean-toolchain','lake-manifest.json','lakefile.toml']
ALL=h.selected
check(len(ALL)==109 and ALL[:9]==[f'Unsigned4_{n}' for n in UNSIGNED],'History shard changed')


def digest(data):return hashlib.sha256(data).hexdigest()


def sha(path):
    with path.open('rb') as stream:return hashlib.file_digest(stream,'sha256').hexdigest()


def source(m):return Path(*m.split('.')).with_suffix('.lean')


def obj(m):return LIB/source(m).with_suffix('.olean')


def group_cases(g):
    if g.startswith('u'):return ['Unsigned4_'+g[1:]]
    return ALL[9+int(g[-1])::2]


def groups_for(job):return GROUPS if job=='join' else [job]


def generate_sources(job):
    original={};generated={};terminal={};owners={}
    def add(group,m,text):
        check(m not in generated and not BAD.search(text),'Duplicate module or prohibited command '+m)
        generated[m]=text;owners[m]=group
    if job=='join' or job.startswith('u'):
        add('shared',HELPER,(HERE/'QuickPrefix.lean').read_text())
    for g in groups_for(job):
        for name in group_cases(g):
            r,k,m,thm=history_pack.case(name)
            raw=h.declaration(name)
            original[m]=digest(raw.encode())
            if name.startswith('Unsigned'):
                files,_=generate(k)
                for n,text in files.items():add(g,n,text)
            else:add(g,m,raw)
            check(m in generated and f'#print axioms {thm}' in generated[m], 'Missing target '+m)
            terminal[m]=thm
    return original,generated,terminal,owners


def extra_support(texts,foundation):
    direct={d for text in texts.values() for d in IMPORTS.findall(text) if d not in texts}
    direct.add('Levine.OrderedGraphIndex')
    shared={};external=set();busy=set()
    def visit(m):
        if m in foundation or m in shared:return
        if not m.startswith('Levine.'):
            if m.startswith(('Mathlib.','Batteries.')):external.add(m)
            return
        check(m not in busy and m not in texts,'Unexpected dependency '+m)
        busy.add(m)
        raw=source(m).read_bytes()
        for d in IMPORTS.findall(raw.decode()):visit(d)
        shared[m]=digest(raw)
        busy.remove(m)
    for m in sorted(direct):visit(m)
    seen=set(foundation)|set(shared)
    for m,text in texts.items():
        deps={d for d in IMPORTS.findall(text) if d.startswith('Levine.')}
        check(deps<=seen,f'Missing or unordered imports of {m}: {deps-seen}')
        seen.add(m)
    return shared,external


def checked(job):
    check(job in (*GROUPS,'join'),'Invalid history worker')
    models,_,external,_=base.inventory('base')
    original,texts,terminal,owners=generate_sources(job)
    support,other=extra_support(texts,models)
    actual={'original':original,'support':support}
    for m,text in texts.items():actual.setdefault(owners[m],{})[m]=digest(text.encode())
    expected={}
    for line in MANIFEST.read_text().splitlines():
        group,m,hsh=line.split('\t')
        check(re.fullmatch('[a-f0-9]{64}',hsh),'Invalid digest in manifest')
        if group=='config':
            p=Path(m) if m in CONFIG else HERE/m
            check(sha(p)==hsh,'Changed input '+m)
            continue
        check(group in (*GROUPS,'support','shared','original'),'Unknown source group')
        if group in expected:check(m not in expected[group],'Duplicate row '+m)
        expected.setdefault(group,{})[m]=hsh
    for group,items in actual.items():
        check(all(expected[group].get(m)==v for m,v in items.items()),'Input digest mismatch '+group)
        if group not in ('original','support') or job=='join':check(items==expected[group],'Source set changed '+group)
    for m,text in texts.items():
        file=REPLAY/source(m)
        file.parent.mkdir(parents=True,exist_ok=True)
        if not file.exists():file.write_text(text)
        check(file.read_text()==text,'Changed generated file '+m)
    (REPLAY/'roots').write_text(''.join(m+'\n' for m in support))
    WORK.mkdir(exist_ok=True,parents=True)
    return texts,terminal,owners,support,sorted(set(external)|other)


def audit_one(m,src,root,proof=None):
    dest=obj(m)
    check(not dest.exists() and not dest.is_symlink(),'Unexpected object '+m)
    dest.parent.mkdir(exist_ok=True,parents=True)
    args=['lean','-j1','-s131072','-M8200','-R',str(root),'-o',str(dest),str(src)]
    start=time.monotonic()
    with (WORK/'last.log').open('w') as stream:
        child=subprocess.Popen(args,stdout=stream,stderr=subprocess.STDOUT)
        try:
            while child.poll() is None:
                try:child.wait(timeout=55)
                except subprocess.TimeoutExpired:
                    elapsed=round(time.monotonic()-start)
                    print(f'::notice::{m} still running after {elapsed} seconds.',flush=True)
                    check(elapsed<2250,'Proof time limit exceeded '+m)
        finally:
            if child.poll() is None:child.kill();child.wait()
    report=(WORK/'last.log').read_text(errors='replace')
    if child.returncode or not dest.exists() or not dest.stat().st_size or BAD.search(report) or 'error:' in report:
        print(report[-2800:],flush=True)
        print('::error::'+m+' '+(' '.join(report.split())[:1700]).replace('%','%25'),flush=True)
        raise RuntimeError(f'{m} Lean exit {child.returncode}')
    if proof:h.check(report,[proof])
    if m==HELPER:
        theorem='Levine.GraphCutSpan.Kernel.Table.quickSlot_of_prefixes4'
        check(f"'{theorem}' depends on axioms: [propext, Quot.sound]" in ' '.join(report.split()),
              'Changed split proof axiom report')
    print(f'Accepted {m} in {time.monotonic()-start:.1f}s',flush=True)


def archive(file,paths,limit):
    listing=WORK/'members'
    listing.write_text(''.join(str(p)+'\n' for p in sorted(paths)))
    for level in (8,15,19):
        with subprocess.Popen(['tar','--no-recursion','-cf','-','-T',str(listing)],stdout=subprocess.PIPE) as tar:
            r=subprocess.run(['zstd','-q','-f','-T1',f'-{level}','-o',str(file)],stdin=tar.stdout)
            tar.stdout.close()
            check(tar.wait()==r.returncode==0,'Archiving failed')
        if 0<file.stat().st_size<=limit:
            print(f'::notice::{file.name} {file.stat().st_size} bytes SHA256 {sha(file)}',flush=True)
            return
    raise ValueError('Exceeded the archive limit '+str(file))


def receipt(job):return WORK/(job+'.sha256')


def checkpoint(job):return WORK/(job+'.tar.zst')


def cap(job):return (4200000 if job.startswith('u') else 43000000)


def save(job,owners):
    files=[obj(m) for m in owners if owners[m]==job]
    check(files,'Empty archive')
    receipt(job).write_text(''.join(f'{sha(p)}  {p}\n' for p in files))
    archive(checkpoint(job),[*files,receipt(job)],cap(job))


def restore(job,owners):
    allowed={obj(m) for m in owners if owners[m]==job}
    allowed.add(receipt(job))
    archive_file=checkpoint(job)
    check(0<archive_file.stat().st_size<=cap(job),'Unexpected checkpoint size '+job)
    actual={}
    with subprocess.Popen(['zstd','-qdc',str(archive_file)],stdout=subprocess.PIPE) as dec:
        with tarfile.open(fileobj=dec.stdout,mode='r|',bufsize=128*1024) as tar:
            for entry in tar:
                path=Path(entry.name)
                check(path in allowed and str(path)==entry.name and entry.isfile() and 0<entry.size<200000000,
                      'Unexpected member '+str(path))
                allowed.remove(path)
                path.parent.mkdir(exist_ok=True,parents=True)
                with path.open('xb') as out,tar.extractfile(entry) as data:shutil.copyfileobj(data,out,1024**2)
                if path!=receipt(job):actual[str(path)]=sha(path)
        while dec.stdout.read(1024**2):pass
        check(dec.wait()==0,'Bad compressed data '+job)
    check(not allowed and actual==base.digest_list(receipt(job)),'Missing or changed objects '+job)
    print(f'Validated {job}: {len(actual)} objects, SHA256 {sha(archive_file)}',flush=True)


def verify(job):
    texts,terminal,owners,support,_=checked(job)
    os.environ['LEAN_PATH']=str(LIB.resolve())+os.pathsep+os.environ['LEAN_PATH']
    for m in support:audit_one(m,source(m),Path('.'))
    if HELPER in texts:audit_one(HELPER,REPLAY/source(HELPER),REPLAY)
    if job=='join':
        for g in GROUPS:restore(g,owners)
        for m in texts:
            dest=REPLAY/source(m).with_suffix('.olean')
            dest.parent.mkdir(parents=True,exist_ok=True)
            shutil.copyfile(obj(m),dest)
        h.join()
        checked(job)
        files=[p for p in REPLAY.rglob('*') if p.is_file()]
        archive(Path('.lake/history.tar.zst'),files,125000000)
        print('::notice::The restored history shard passed all 109 chart references and exact index checks.')
        return
    report=0
    for i,m in enumerate(texts):
        if m==HELPER:continue
        if time.monotonic()-report>55:
            print(f'::notice::{job}: {i}/{len(texts)} objects prepared, now {m}.',flush=True)
            report=time.monotonic()
        audit_one(m,REPLAY/source(m),REPLAY,terminal.get(m))
    checked(job)
    save(job,owners)


if __name__=='__main__':
    job=os.environ['HISTORY_JOB']
    try:
        if sys.argv[1:] == ['prepare']:
            modules,_,hashes=base.read_group('base')
            base.restore('base',modules,hashes)
            *_,external=checked(job)
            subprocess.run(['lake','exe','cache','get',*external],check=True)
        elif sys.argv[1:] == ['verify']:verify(job)
        else:raise ValueError('Use prepare or verify')
    except Exception as exc:
        print('::error::'+' '.join(str(exc).split())[:850].replace('%','%25'),flush=True)
        raise
