"""Track the recovered quotient-251 physical records and price every canonical class exactly."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import argparse,fcntl,gzip,json,time
import classify,native,rank6_physical_prices as direct
import price_boundary
from quotients import put
HERE=native.HERE;OUT=HERE/'classes'/'rank-six-251'
def encode(d):return (json.dumps(d,sort_keys=True,separators=(',',':'))+'\n').encode()
def run(shard,work):
    OUT.mkdir(exist_ok=True);(OUT/'minimax').mkdir(exist_ok=True);work.mkdir(parents=True,exist_ok=True)
    shapes=classify.canon_module(work);hist={};done={}
    while True:
        sealed=(shard/'recovery.json').exists();f=shard/('recovered.data' if sealed else 'recovered.partial')
        if not f.exists():time.sleep(5);continue
        raw=f.read_bytes()
        if not raw.endswith(b'\n'):raw=raw[:raw.rfind(b'\n')+1]
        rows=raw.decode().splitlines();direct.run(shard,partial=not sealed)
        for z in rows:
            if z in done:continue
            key=classify.key(shapes,z);done[z]=key;hist[key]=hist.get(key,0)+1
            cert=OUT/'minimax'/(key+'.json.gz')
            if cert.exists():continue
            print('Pricing class',key,time.strftime('%X'),flush=True)
            batch=price_boundary.price(z);result=classify.verify_boundary.check(batch);assert result[0]==result[1]==F(batch['value'])
            put(cert,gzip.compress(encode(batch),mtime=0));print('Class',key,batch['value'],flush=True)
        if sealed:
            rec=json.loads((shard/'recovery.json').read_bytes());assert sha256(raw).hexdigest()==rec['sha256'] and len(rows)==rec['count']==1288;break
        time.sleep(8)
    summary=[]
    for key,n in Counter(done[z] for z in rows).items():
        cert=OUT/'minimax'/(key+'.json.gz');data=cert.read_bytes();h=json.loads(gzip.decompress(data));assert classify.key(shapes,h['record'])==key
        low,hi=classify.verify_boundary.check(h);assert low==hi==F(h['value'])
        summary.append(dict(key=key,representative=h['record'],value=h['value'],multiplicity=n,certificate_sha=sha256(data).hexdigest()))
    obj=dict(pin=native.PIN,strict_threshold='16/5',domain='physical rank-six quotient 251',source_sha=rec['sha256'],physical=1288,classes=len(summary),exact_classes=summary,above=sum(F(h['value'])>F(16,5) for h in summary))
    file=OUT/'verified.json';put(file,encode(obj));print('DONE',len(summary),obj['above'],sha256(file.read_bytes()).hexdigest(),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('shard',type=Path);p.add_argument('--work',type=Path,default=Path('/private/tmp/levine-r6-price251'));a=p.parse_args()
    OUT.mkdir(exist_ok=True);lock=(OUT/'worker.lock').open('a');fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a.shard,a.work)
