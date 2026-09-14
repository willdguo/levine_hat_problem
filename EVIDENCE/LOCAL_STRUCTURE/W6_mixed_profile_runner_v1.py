import hashlib
import json
from pathlib import Path
import subprocess
import time

folder = Path(__file__).resolve().parent
source = folder / 'W6_mixed_profile_search_v1.cpp'
plan = folder / 'W6_mixed_profile_plan_v1.md'
binary = folder / 'W6_mixed_profile_search_v1.bin'
witnesses = folder / 'W6_mixed_profile_witnesses_v1.jsonl'
summary = folder / 'W6_mixed_profile_summary_v1.json'
log = folder / 'W6_mixed_profile_run_v1.log'
certificate = folder / 'W6_mixed_profile_certificate_v1.json'
verified = folder / 'W6_mixed_profile_rechecks_v1.json'
catalogue = folder / 'W5_complete_local_orbit_members_v1.jsonl'

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def canon(t):
    names = {}
    return tuple(names.setdefault(x, len(names)) for x in t)

def score(t, frequencies):
    t = canon(t)
    C = max(t)+1
    numerator = 0
    for bits in range(1 << C):
        numerator += max(sum(((bits >> t[2*i+b]) & 1) * (((a & x).bit_count() & 1) ^ b)
                             for i, a in enumerate(frequencies) for b in (0, 1)) for x in range(16))
    return numerator, 1 << C

for p in (binary,witnesses,summary,log,certificate,verified):
    if p.exists():
        raise SystemExit(f'Refusing to overwrite {p}')
assert digest(catalogue) == '58afa559539bd12474763ed55289f9ae37c42b7daf0fbba6dde0b25e63a84fde'
record = {'status':'started','source_sha256':digest(source),'plan_sha256':digest(plan),
          'runner_sha256':digest(Path(__file__)),'catalogue_sha256':digest(catalogue),
          'compile_timeout':120,'mathematical_timeout':240,'literal_recheck_timeout':120}
compiler='/Library/Developer/CommandLineTools/usr/bin/clang++'
record['compile_command']=[compiler,'-isysroot','/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk','-std=c++17','-O3','-Wall','-Wextra',str(source),'-o',str(binary)]
record['run_command']=[str(binary),str(witnesses),str(summary)]
start=time.monotonic()
try:
    with log.open('w') as handle:
        subprocess.run(record['compile_command'],check=True,timeout=120,stdout=handle,stderr=subprocess.STDOUT)
        compiled=time.monotonic()
        subprocess.run(record['run_command'],check=True,timeout=240,stdout=handle,stderr=subprocess.STDOUT)
        record['execution_seconds']=time.monotonic()-compiled
    result=json.loads(summary.read_text())
    assert result['status']=='complete' and result['cap_orientations']==32768
    assert result['search_proposals']==100000
    assert sum(result['cap_total_histogram'].values())==32768
    lookup={tuple(r['tokens']):(r['orbit'],r['score']) for r in map(json.loads,catalogue.read_text().splitlines())}
    rows=[]
    recheck_started=time.monotonic()
    for r in map(json.loads,witnesses.read_text().splitlines()):
        p=r['tokens']
        assert len(p)==30 and all(p[2*a]!=p[2*a+1] for a in range(15))
        locals=[]
        for z in range(1,16):
            F=[a for a in range(1,16) if not ((a&z).bit_count()&1)]
            basis=[];span={0}
            for a in F:
                if a not in span:
                    basis.append(a);span |= {x^a for x in list(span)}
            assert len(basis)==3
            ordered=[basis[0]*(bool(a&1)) ^ basis[1]*(bool(a&2)) ^ basis[2]*(bool(a&4)) for a in range(1,8)]
            t=canon([p[2*(a-1)+b] for a in ordered for b in (0,1)])
            n,d=score(t,ordered)
            assert n*1024==r['local_units_1024'][z-1]*d
            assert n*16!=81*d
            item={'z':z,'frequencies_in_local_order':ordered,'tokens':t,'numerator':n,'denominator':d}
            if n>5*d:
                assert t in lookup
                item['W5_orbit'],item['W5_score']=lookup[t]
                assert lookup[t][1] in ('161/32','321/64')
            locals.append(item)
            assert time.monotonic()-recheck_started<120
        assert sum(r['local_units_1024'])==r['total_units_1024']
        rows.append({'kind':r['kind'],'label':r['label'],'global_tokens':canon(p),'locals':locals,'total_units_1024':r['total_units_1024']})
    assert len(rows)==6
    verified.write_text(json.dumps(rows,indent=2)+'\n')
    record['status']='complete'
    for name,p in [('binary',binary),('witnesses',witnesses),('summary',summary),('rechecks',verified)]:
        record[name+'_sha256']=digest(p)
except Exception as exc:
    record['status']='failed';record['error']=repr(exc)
finally:
    record['total_seconds']=time.monotonic()-start
    if log.exists():record['log_sha256']=digest(log)
    certificate.write_text(json.dumps(record,indent=2,sort_keys=True)+'\n')
print(json.dumps(record,sort_keys=True))
if record['status']!='complete':raise SystemExit(1)
