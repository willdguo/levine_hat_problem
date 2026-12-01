"""Recompute candidate upper fields at the new premise and publish only after exact acceptance."""
from fractions import Fraction as F
from hashlib import sha256
import gzip,json,os,pickle,sys
from pathlib import Path
from datetime import datetime,timezone
import geometry
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE/"far_bands"))
import verify as proof

OLD_SOURCE_SHA="18c660694d364b43ac751d729a9cf8f2965c5cedc042b2aa811ff734797cc577"
PROFILE_SHA="912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"


def log(msg):
    line=f"{datetime.now(timezone.utc).isoformat(timespec='seconds')} {msg}";print(line,flush=True)
    with (HERE/"build.log").open("a") as stream:print(line,file=stream)


def main():
    for key in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","VECLIB_MAXIMUM_THREADS"):os.environ[key]="1"
    source=HERE.parent/"MILESTONE_02_DRAFT/replay/far_bands/certificates.json"
    old=json.loads(proof.pin(source,OLD_SOURCE_SHA));assert F(old["target"])==geometry.OLD
    work=Path(sys.argv[1]).resolve();ex=work/"tree"/proof.CHECKPOINT/"sources_by_packet/Levine_affine_upper_bound_v1/experiments"
    sys.path.insert(0,str(ex));profiles=pickle.loads(proof.pin(work/"profiles.pkl",PROFILE_SHA))
    packet=dict(pin=proof.PIN,target=str(geometry.TARGET),duals=old["duals"],
                bands={k:geometry.adjusted(k,v) for k,v in old["bands"].items()})
    failures=[]; last=None;count=0
    for band,row,upper in proof.comparisons(ex,profiles,packet):
        if last!=band:log(f"Starting {band}");last=band
        row["upper"]=str(upper)
        if upper>proof.TARGET:
            failures.append(dict(band=band,**row));log(f"Exceeded {band}: {row['l']},{row['r']} {row['p']},{row['q']} {row['kind']}: {upper}")
        count+=1
        if count%100==0:log(f"Repriced {count} rows, failure count {len(failures)}")
    review=dict(target=str(proof.TARGET),source_packet=OLD_SOURCE_SHA,profiles=PROFILE_SHA,
                counts={b:len(rows) for b,rows in packet['bands'].items()},failures=failures)
    text=(json.dumps(review,sort_keys=True,indent=2)+'\n');(HERE/"repricing.json").write_text(text)
    if failures:
        log(f"Baseline incomplete; exact failures {len(failures)}");return
    data=(json.dumps(packet,sort_keys=True,separators=(',',':'))+'\n').encode()
    raw=gzip.compress(data,mtime=0);dest=HERE/'far_bands/certificates.json.gz'
    dest.write_bytes(raw)
    log(f"Baseline passed all {count} rows. Payload SHA {sha256(raw).hexdigest()}, bytes {len(raw)}")


if __name__=="__main__":main()
