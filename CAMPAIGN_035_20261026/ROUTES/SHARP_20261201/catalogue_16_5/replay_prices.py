"""Replay the archived integer high-rank gradient prices on every native residual."""
import argparse
import gzip
import hashlib
import json
from pathlib import Path
import subprocess
import rank6_post
from quotients import put

def sha(data):return hashlib.sha256(data).hexdigest()
def run(root,work):
    rank6_post.build(work)
    checker=work/"rank6_confirm"
    src=sha((work/"rank6_confirm.cpp").read_bytes())
    totals={6:[0,0],7:[0,0]};receipts=[]
    for k in (6,7):
        end=0
        for f in sorted((root/"shards").glob(f"r{k}-*/"+("rank6-receipt.json" if k==6 else "receipt.json"))):
            d=json.loads(f.read_text())
            assert d["first"]==end and d["last"]>=end
            end=d["last"]+1
            folder=f.parent
            stored=(folder/"gradient.data").read_bytes().splitlines()
            rows=stored[:-1]
            tests=(folder/"exterior-check.data").read_bytes()
            cert=(folder/"exterior-mixtures.txt.gz").read_bytes()
            refs=json.loads((folder/"exterior-receipt.json").read_text())
            assert refs["checker_sha"]==src and refs["proof_sha"]==sha(cert) and refs["verification_sha"]==sha(tests) and d["files"]["gradient.data"]==sha((folder/"gradient.data").read_bytes())
            tmp=work/"prices.txt"
            tmp.write_bytes(gzip.decompress(cert))
            gram=b"".join(v+b"\n" for v in rows)
            results=subprocess.run([str(checker),str(tmp)],input=gram,capture_output=True,check=True).stdout
            assert results==tests
            lines=results.splitlines()
            assert len(lines)==len(rows)
            remain=[]
            for row,checked in zip(rows,lines):
                _,i,n,*basis=row.split()
                q,s,left=map(int,checked.split())
                assert q==int(i) and int(n)==s and 0<=left<=s
                if left:remain.append(row)
            pending=(folder/"exterior-pending.data").read_bytes()
            assert pending==b"".join(v+b"\n" for v in remain)
            covered=(folder/"pending-covers.data").read_bytes()
            assert len(covered.splitlines())==len(remain) and d["files"]["pending-covers.data"]==sha(covered)
            totals[k][0]+=len(rows);totals[k][1]+=len(remain)
            receipts.append((folder.name,refs["input_sha"],sha(tests),sha(covered)))
        assert end=={6:648,7:37}[k]
    assert totals=={6:[24029,537],7:[3599,0]}
    report={"pin":rank6_post.native.PIN,"target":"16/5","checker":src,"totals":totals,"shard_roots_sha256":sha(json.dumps(receipts,separators=(",",":")).encode())}
    put(root/"high-price-replay.json",(json.dumps(report,sort_keys=True)+"\n").encode())
    print(report)
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--work",type=Path,default=Path("/private/tmp/levine-sharp-fresh-price-replay"))
    run(rank6_post.HERE,p.parse_args().work.resolve())
