"""Rebuild the proof from Lean source files and compact chart inputs."""
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse, gzip, hashlib, json, os, platform, re, shutil, subprocess, sys, time

HERE=Path(__file__).resolve().parent
TOOLS=HERE/'rebuild'
ROOT=Path.cwd()
sys.path[:0]=[str(TOOLS),str(HERE)]
CHART='Levine.ChartWalshData.'
PRICE='Levine.ChartWalshPrice.'
MODULE=re.compile(r'(?:Levine|GraphJoin)(?:\.[A-Za-z0-9_]+)+')
IMPORT=re.compile(r'(?m)^import\s+([\w.]+)')
STANDARD={'propext','Classical.choice','Quot.sound'}
BAD=re.compile(r'\b(?:sorry|sorryAx|admit|native_decide|ofReduceBool)\b|error:')
VERSION=1

def require(ok,why):
    if not ok:raise ValueError(why)

def encoded(data):
    return json.dumps(data,sort_keys=True,separators=(',',':')).encode()

def seal(data):return hashlib.sha256(encoded(data)).hexdigest()

def digest(path):
    with path.open('rb') as stream:return hashlib.file_digest(stream,'sha256').hexdigest()

def rel(m):
    require(MODULE.fullmatch(m),'Invalid module '+m)
    return Path(*m.split('.')).with_suffix('.lean')

def chart(key):return CHART+'StarBatch'+key.replace('/','_')

def read_catalog():
    cfg=json.loads((TOOLS/'catalog.json').read_bytes())
    require(len(cfg['charts'])==778 and len(cfg['rank3'])==466,'Wrong inventory sizes')
    for file,h in cfg['config'].items():
        require(digest(Path(file))==h,'Unexpected project input '+file)
    return cfg

def verify_input(item):
    path=Path(item['path'])
    require(not path.is_absolute() and '..' not in path.parts and path.is_file() and
            path.stat().st_size==item['size'],'Absent or wrong size '+str(path))
    sha=hashlib.sha256()
    oid=hashlib.sha1(b'blob '+str(item['size']).encode()+b'\0')
    with path.open('rb') as f:
        while chunk:=f.read(1<<20):sha.update(chunk);oid.update(chunk)
    if 'blob' in item:require(oid.hexdigest()==item['blob'],'Git source mismatch '+str(path))
    if 'sha256' in item:require(sha.hexdigest()==item['sha256'],'Source mismatch '+str(path))
    return path

def put(root,m,text):
    p=root/rel(m)
    p.parent.mkdir(exist_ok=True,parents=True)
    with p.open('x',encoding='utf-8') as f:f.write(text)
    return p

def grid(key,entry,folder):
    paths=[verify_input(it) for it in entry['inputs']]
    if len(paths)==1 and paths[0].suffix=='.gz':src=paths[0].resolve()
    else:
        src=folder/'chart.lean.gz'
        with src.open('xb') as out:
            for f in paths:
                with f.open('rb') as inp:shutil.copyfileobj(inp,out,1<<20)
    mode=entry['mode']
    options=[]
    if mode=='fixrowgrid':
        script=TOOLS/'fixrow/fixed_grid.py'
        arg=key
    elif mode in ('ordinarygrid','recoverygrid'):
        script=TOOLS/('mixed/recovery_grid.py' if mode=='recoverygrid' else 'ordinary_grid.py')
        arg=key
    else:
        arg=key.split('/')[1]
        script=HERE/'rank6_grid.py'
        if mode=='pressure':
            script=TOOLS/'pressure'/('rank6_repage.py' if entry.get('repage') else 'rank6_grid.py')
            if entry.get('packet_order'):script=TOOLS/'pressure/rank6_packet_order.py'
            options=['--low-memory','--pages','4','--packet-bytes','1200000']
            if entry.get('narrow'):options.append('--narrow')
    env={**os.environ,'PYTHONPATH':str(HERE),'OPENBLAS_NUM_THREADS':'1','OMP_NUM_THREADS':'1'}
    subprocess.run([sys.executable,'-B',str(script),arg,'--source',str(src),
                    '--output',str(folder),*options],check=True,env=env)
    if 'grid_manifest' in entry:
        require(digest(folder/'manifest.json')==entry['grid_manifest'],'Changed recovery manifest for '+key)
    plan=json.loads((folder/'manifest.json').read_text())
    jobs=plan['jobs']
    require(plan['root']==chart(key) and list(jobs)==(folder/'plan').read_text().splitlines(),
            'Changed grid '+key)
    seen=set()
    for m,v in jobs.items():
        src=folder/'src'/rel(m)
        require(digest(src)==v['sha256'] and IMPORT.findall(src.read_text())==v['imports'],
                'Invalid generated source '+m)
        require(all(d in seen for d in v['imports'] if d in jobs),'Bad dependency order '+m)
        seen.add(m)
        yield m,src

def rank5(key,entry,folder):
    import rank5_parallel as split
    record=entry['split']
    k=record['key']
    require(key=='5/'+str(k),'Incorrect rank-five record')
    inputs=[verify_input(it) for it in entry['inputs']]
    def load(path,h):
        with gzip.open(path,'rb') as stream:data=stream.read()
        require(hashlib.sha256(data).hexdigest()==h,'Uncompressed digest mismatch '+str(path))
        return data
    if 'support' in record:
        fixed=json.loads(load(inputs[1],record['support']))
        require(len(fixed)==record['fixed'] and f'Levine.FixedSpaces.Chart5_{k}Relabel' in fixed,
                'Incomplete fixed-space input')
        for m,text in fixed.items():
            require(re.fullmatch(rf'Levine\.FixedSpaces\.(?:Row|Chart)5_{k}(?!\d)\w*',m),
                    'Unexpected fixed-space input '+m)
            yield m,put(folder,m,text)
    raw=load(inputs[0],record['source'])
    if k==62:generated=json.loads(raw).items()
    else:
        suffix=f'\n#print axioms {PRICE}StarBatch5_{k}.index\n'
        require(raw.endswith(suffix.encode()),'Wrong chart suffix')
        generated=split.modules(k,raw.decode()[:-len(suffix)])
    h=hashlib.sha256();n=0
    for m,text in split.validate(k,generated):
        h.update(m.encode()+b'\0'+text.encode()+b'\0')
        n+=1
        yield m,put(folder,m,text)
    require(n==record['modules'] and h.hexdigest()==record['graph'],'Rank-five graph mismatch '+key)

def audit(text,report,m):
    require(not BAD.search(report),'Unexpected Lean diagnostics in '+m)
    reports=' '.join(report.split())
    for name in re.findall(r'(?m)^#print axioms ([\w.]+)$',text):
        local=re.fullmatch(r'checked(\d+)Local',name)
        if local:
            k=local[1]
            ns='Levine.RankThreeLowCharts'+('' if k in ('1193','1208') else '.Chart'+k)
            name=ns+'.'+name
        elif not name.startswith(('Levine.','GraphJoin.')):
            before=text.split('#print axioms '+name,1)[0]
            namespaces=re.findall(r'(?m)^namespace (Levine(?:\.\w+)*)$',before)
            if namespaces:name=namespaces[-1]+'.'+name
        hits=re.findall(rf"'{re.escape(name)}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",reports)
        require(len(hits)==1,'Unexpected axiom report for '+name)
        used={s.strip() for s in hits[0].split(',') if s.strip()}
        require(used<=STANDARD,'Nonstandard axioms in '+name)
        if name in ('Levine.CI.graphs','Levine.CI.upper','Levine.CI.value',
                    'Levine.BookPair.Verified.all_current_seats','Levine.BookPair.Verified.all_current_diagrams') or name.endswith(('.checked','.complete','.index')):
            require(used==STANDARD,'Unexpected axiom set for '+name)

class Recheck:
    def __init__(self,args,cfg):
        self.args=args;self.cfg=cfg
        self.work=args.work.resolve()
        self.lib=self.work/'lib'
        self.active=set();self.done={};self.bytes=0;self.reused=0;self.count=0
        self.dry=args.command=='sources'
        if self.dry:
            self.work.mkdir(parents=True,exist_ok=True)
            return
        require('LEAN_PATH' in os.environ,'Start the build with lake env')
        version=subprocess.check_output(['lean','--version'],text=True).strip()
        require('version 4.24.0' in version,'Wrong Lean toolchain '+version)
        self.fingerprint=seal([VERSION,version,platform.system(),platform.machine(),cfg['config'],digest(Path(__file__))])
        marker=self.work/'session'
        if self.work.exists() and any(self.work.iterdir()):
            require(args.resume and marker.is_file() and marker.read_text()==self.fingerprint,
                    'Use a new work directory or resume the matching local build')
        self.lib.mkdir(exist_ok=True,parents=True)
        marker.write_text(self.fingerprint)
        # Select only dependency packages. No pre-existing project object is an input.
        others=[str(Path(p).resolve()) for p in os.environ['LEAN_PATH'].split(os.pathsep)
                if p and not any((Path(p)/name).exists() for name in ('Levine','GraphJoin'))
                and Path(p).resolve()!=ROOT/'.lake/build/lib/lean']
        self.env={**os.environ,'LEAN_NUM_THREADS':'1','LEAN_PATH':os.pathsep.join([str(self.lib),*others])}
        print(version,'work',self.work,flush=True)

    def original(self,m):
        if m in self.done:return
        need=self.cfg['support']
        require(m in need,'No reviewed source for '+m)
        f=rel(m)
        if (HERE.parent/f).is_file():f=HERE.parent/f
        require(digest(f)==need[m],'Changed support source '+m)
        self.add(m,f)

    def add(self,m,src):
        require(m not in self.active and m not in self.done,'Cyclic or duplicate declaration '+m)
        self.active.add(m)
        src=src.resolve()
        root=src.parents[len(rel(m).parts)-1]
        require(root/rel(m)==src,'Unexpected source layout '+str(src))
        raw=src.read_bytes()
        text=raw.decode()
        deps=[]
        for d in IMPORT.findall(text):
            if d.startswith(('Levine.','GraphJoin.')):
                self.original(d)
                deps.append((d,self.done[d]))
        source_hash=hashlib.sha256(raw).hexdigest()
        self.active.remove(m)
        self.count+=1
        self.bytes+=len(raw)
        if self.dry:
            self.done[m]=source_hash
            return
        target=self.lib/rel(m).with_suffix('.olean')
        receipt=target.with_suffix('.json')
        stamp=seal([self.fingerprint,m,source_hash,deps])
        if self.args.resume and target.is_file() and receipt.is_file():
            data=json.loads(receipt.read_text())
            if data['stamp']==stamp and data['object']==digest(target):
                self.reused+=1
                self.done[m]=data['object']
                return
        target.parent.mkdir(parents=True,exist_ok=True)
        if receipt.exists():receipt.unlink()
        if target.exists():target.unlink()
        budget=self.args.memory
        if m=='GraphJoin.CIJoin':
            budget=self.args.final_memory
            self.capacity()
        cmd=['lean','-j1','-s131072',f'-M{budget}','-R',str(root),'-o',str(target),str(src)]
        if m.startswith(('Levine.Book','Levine.ResidualTransfers.','Levine.RegularBookProgress')):
            cmd.insert(2,'-DElab.async=false')
        print(f'[{self.count}] {m}',flush=True)
        started=time.monotonic()
        log=self.work/'last.log'
        with log.open('w') as stream:
            with subprocess.Popen(cmd,env=self.env,stdout=stream,stderr=subprocess.STDOUT) as proc:
                try:
                    while proc.poll() is None:
                        try:proc.wait(timeout=60)
                        except subprocess.TimeoutExpired:
                            print(m,round(time.monotonic()-started),'seconds elapsed',flush=True)
                except BaseException:
                    proc.kill()
                    raise
        report=log.read_text(errors='replace')
        require(proc.returncode==0 and target.is_file() and target.stat().st_size,
                f'Lean exit {proc.returncode} in {m}\n'+report[-2000:])
        if '#print axioms' in text or BAD.search(report):audit(text,report,m)
        require(digest(src)==source_hash,'Source changed while checking '+m)
        result=digest(target)
        if m=='GraphJoin.CIJoin':(self.work/'conclusion.log').write_text(report)
        if m=='GraphJoin.BookAudit':
            (self.work/'book.log').write_text(report)
            print(report,flush=True)
        receipt.write_bytes(encoded(dict(stamp=stamp,object=result)))
        self.done[m]=result

    def capacity(self):
        cap=Path('/proc/sys/vm/max_map_count')
        print('Before final import:',len(self.done),'objects and',shutil.disk_usage(self.work).free//2**30,'GiB free',flush=True)
        if cap.exists() and int(cap.read_text())<=len(self.done)+4000:
            print('Warning: the Linux mapping limit may be below the import count.',flush=True)

    def generated(self,files,pins=None):
        with TemporaryDirectory(dir=self.work) as folder:
            for m,text in files.items():
                if pins is not None:
                    require(hashlib.sha256(text.encode()).hexdigest()==pins[m],'Unexpected generated source '+m)
                self.add(m,put(Path(folder),m,text))

    def book(self):
        self.generated({'GraphJoin.BookAudit':"""import Levine.BookPairProgress.CurrentSeatingProof
import Levine.BookPairProgress.CurrentDiagramProof

#print axioms Levine.BookPair.Verified.all_current_seats
#print axioms Levine.BookPair.Verified.all_current_diagrams
"""})

    def main(self):
        import mainpack
        modules,labels=mainpack.graph()
        seen=set()
        for name in sorted(modules):
            _,names,files,_,_=mainpack.chart(name)
            require(not seen.intersection(names),'Duplicate chart proof')
            seen.update(names)
            self.generated(files)
        require(seen==labels,'Incorrect GraphBatch input set')
        self.original('Levine.GraphBatch')

    def older(self):
        import oldpack
        for group in oldpack.CASES:
            _,files=oldpack.render(group)
            self.generated(files,self.cfg['literal'])

    def rank3(self):
        import oldpack
        members=set((TOOLS/'rank3.txt').read_text().splitlines())
        _,files=oldpack.render('rank3',members)
        require(files.keys()==self.cfg['rank3'].keys(),'Wrong rank-three coverage')
        self.generated(files,self.cfg['rank3'])

    def history(self):
        import history_pack as hp
        import history_segments as split
        hp.ROOT=ROOT
        self.generated({split.HELPER:(TOOLS/'QuickPrefix.lean').read_text()})
        names=(TOOLS/'ci_history.txt').read_text().splitlines()
        require(len(set(names))==len(names)==1307,'Wrong historical inventory')
        # The newer per-chart layouts coexist with the original, independently checked packed inputs.
        data=gzip.decompress((TOOLS/'history.json.gz').read_bytes())
        require(hashlib.sha256(data).hexdigest()=='3b571f10d3abebab5f483e34f353a6223c19ac11a5f4424a6dbdf54cd4541b7e',
                'Changed historical proof sources')
        packed=json.loads(data)
        require(len(packed)==18 and packed.keys()<=set(names),'Wrong historical proof set')
        for name in names:
            r,k,m,t=hp.case(name)
            if name.startswith('Unsigned4_') and k in split.UNSIGNED:
                self.generated(split.generate(k)[0])
            elif name in packed:
                self.generated({m:packed[name]})
            else:
                raw,_=hp.expand(name)
                self.generated({m:raw+f'\nopen Levine Levine.SpaceCensus\nexample : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := {t}\n#print axioms {t}\n'})

    def new(self,key):
        rec=self.cfg['charts'][key]
        mode=rec['mode']
        r,k=map(int,key.split('/'))
        root=chart(key)
        with TemporaryDirectory(dir=self.work) as temp:
            folder=Path(temp)
            if mode=='direct':
                self.add(root,verify_input(rec['inputs'][0]))
            else:
                generate=rank5 if mode=='five' else grid
                for m,src in generate(key,rec,folder):self.add(m,src)
        require(root in self.done,'Missing generated root '+root)
        proof=PRICE+f'SignedPivot{r}_{k}.checked'
        index=PRICE+f'StarBatch{r}_{k}.index'
        name=f'GraphJoin.Audit{r}_{k}'
        self.generated({name:f"""import {root}
open Levine Levine.SpaceCensus
set_option maxHeartbeats 0
set_option maxRecDepth 65536
example : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := {proof}
example : {index}.bits = {1<<k:#x} := by decide +kernel
#print axioms {proof}
#print axioms {index}
"""})

    def run(self):
        choices=self.args.only
        if not choices:
            choices=['main','history','older','rank3',*self.cfg['charts'],'final']
        else:
            require('final' not in choices,'The final theorem always checks the complete proof closure')
        for key in choices:
            if key=='final':self.original('GraphJoin.CIJoin')
            elif key in ('main','history','older','rank3','book'):getattr(self,key)()
            else:
                require(key in self.cfg['charts'],'Unknown selection '+key)
                self.new(key)
            print('Prepared' if self.dry else 'Verified',key,'total modules',len(self.done),flush=True)
        print('Source bytes',self.bytes,'modules',self.count,'reused',self.reused,flush=True)
        if self.dry:print('Source checks only. No Lean proof has been certified.')
        elif not self.args.only:
            require('GraphJoin.CIJoin' in self.done,'Missing final theorem')
            print((self.work/'conclusion.log').read_text())

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('command',choices=['list','dependencies','sources','build'])
    p.add_argument('--only',nargs='+',help='main, history, older, rank3, book or individual IDs such as 6/51')
    p.add_argument('--work',type=Path,default=Path('.proof-rebuild'))
    p.add_argument('--resume',action='store_true')
    p.add_argument('--memory',type=int,default=10800)
    p.add_argument('--final-memory',type=int,default=14000)
    args=p.parse_args()
    cfg=read_catalog()
    if args.command=='list':
        for k,r in cfg['charts'].items():print(k,r['mode'])
        return
    if args.command=='dependencies':
        subprocess.run(['lake','exe','cache','get',*cfg['external']],check=True)
        return
    if args.command=='build' and not os.environ.get('LEAN_PATH'):
        os.execvp('lake',['lake','env',sys.executable,'-B',*sys.argv])
    sys.setrecursionlimit(16000)
    Recheck(args,cfg).run()

if __name__=='__main__':main()
