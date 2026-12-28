"""Check planned image coverage before dispatch. Lean checks the actual proof."""
from pathlib import Path
import gzip,hashlib,re,sys
from collections import Counter,defaultdict
import ci_grid
from rank6_panels import decode

def check(ok,reason):
    if not ok:
        raise ValueError(reason)

def audit(path,source,rank,key):
    cfg=ci_grid.details(path)
    jobs=cfg['jobs']
    with gzip.open(source,'rt') as stream:
        text=stream.read().removesuffix(f'\n#print axioms Levine.ChartWalshPrice.StarBatch{rank}_{key}.index\n')
    check((cfg['rank'],cfg['key'],cfg['source'])==(rank,key,hashlib.sha256(text.encode()).hexdigest()),
          'Changed chart or original source')
    six=set(map(int,re.findall(r'(?m)^private theorem ok(\d+) :\s+LocalDoubleCut\.Six\.test ',text)))
    images=set(map(int,re.findall(r'(?m)^private theorem resolved(\d+) :',text)))
    check(six<=images and (images or rank==6),'Bad image list')
    accounted=set()
    resolved=set()
    bits=defaultdict(int)
    roles=Counter()
    ext=set()
    pages,split=set(),set()
    expected_pages=set(map(int,re.findall(r'(?m)^private theorem page(\d+) :',text)))
    for n,job in jobs.items():
        role=job['role']
        roles[role]+=1
        ext.update(e for e in job['imports'] if e not in jobs)
        body=(path/'src'/ci_grid.rel(n)).read_text()
        check('theorem shared' not in body and 'Six.test_of_stacked' not in body,'Unsplit '+n)
        checks=body.count('kernel_check_true')
        for name in re.findall(r'(?m)^theorem resolved(\d+) :',body):
            check(int(name) not in resolved,'Repeated resolution')
            resolved.add(int(name))
        for name in re.findall(r'(?m)^theorem sixSame(\d+) :',body):
            check(int(name) not in accounted and 'Steps.checked patterns5 grid5.rotate' in body,
                  'Unlinked proper image')
            accounted.add(int(name))
        if role in ('properLive','properPaid','properRejected'):
            check(0<checks<={'properLive':2,'properPaid':4,'properRejected':5}[role],'Bad group '+n)
        if role=='properLive':
            masks=re.findall(r'(?m)^noncomputable def sixLive(\d+)_\d+ : ℕ := (0x[0-9a-f]+)$',body)
            check(len(masks)==checks and 'Parts.block (Steps.visit' in body,'Missing scan block '+n)
            for pos,encoded in masks:
                p=int(pos)
                x=int(encoded,16)
                check(p in six and x.bit_length()<=32768 and x.bit_count()<=128 and
                      (x & bits[p])==0,'Duplicate live address '+n)
                bits[p]|=x
        for pos in re.findall(r'(?m)^theorem page(\d+) :',body):
            check(int(pos) not in pages and 'Chunks.checked' in body,'Bad page proof')
            pages.add(int(pos))
        for pos in re.findall(r'(?m)^theorem narrowResolved(\d+) :',body):
            check(int(pos) not in split and 'Payments.Pairs.resolved' in body,'Bad low-dimensional resolution')
            split.add(int(pos))
        if role in ('fullpricesAt','fullrejectedAt','fulllive'):
            check(0<checks<=(2 if role=='fulllive' else 4),'Oversized full-page test')
        if role=='direct':
            check(body.count('theorem gridTest')==checks==1,'Grouped direct reduction')
    check(resolved==images and accounted==six==set(bits),'Incomplete image inventory')
    if rank==5:
        check('Levine.ChartWalshProperSix' in ext,'Missing support')
        check(pages==expected_pages,'Missing page')
        if pages:
            check('Levine.ChartWalshFiveMasks' in ext and pages==set(range(16)),'Bad full-page support')
    if rank==6:
        expected=set(map(int,re.findall(r'(?m)^  \| (\d+) => ⟨12, some ⟨scheme\d+, \[\d',text)))
        check(expected==split,'Missed low-dimensional resolution')
    zero=count=0
    for pos,mask in bits.items():
        start=text.index(f'private noncomputable def addr{pos} : ℕ → ℕ := ')
        definition=text[start:].split('\n\n',1)[0].split(' := ',1)[1]
        fn=decode(definition)
        while mask:
            hit=mask&-mask
            i=hit.bit_length()-1
            ptr=fn(i)
            check(0<=ptr<1<<32,'Bad pointer')
            count+=1
            zero+=int(ptr==0)
            mask^=hit
    check(set(ci_grid.split(jobs,1))==set(jobs),'Unmapped job')
    print(f'::notice::{rank}/{key} planned {len(jobs)} modules, {len(six)} Six, {len(pages)} pages, {len(split)} split 12-bit images, '
          f'{count} live visits including {zero} zero pointers. Lean must check them all.',flush=True)
    return dict(rank=rank,key=key,pages=len(pages),split=len(split),source=cfg['source'],manifest=ci_grid.digest(path/'manifest.json'),
                modules=len(jobs),roles=roles,live=count,zero=zero,imports=sorted(ext))

if __name__=='__main__':
    rank,key,source,path=sys.argv[1:]
    try:
        audit(Path(path),Path(source),int(rank),int(key))
    except Exception as exc:
        print(f'::error::{rank}/{key} planner audit failed: {str(exc)[:420]}',flush=True)
        raise
