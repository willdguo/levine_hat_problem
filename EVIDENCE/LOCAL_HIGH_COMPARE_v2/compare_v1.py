from pathlib import Path
from fractions import Fraction
from collections import Counter
import csv
import hashlib
import json

base = Path(__file__).resolve().parent
root = base.parent.parent
author = root / 'EVIDENCE/LOCAL_STRUCTURE'
recon = root / 'EVIDENCE/LOCAL_HIGH_RECON_v2'
idmap = {1:'S1',2:'S0',3:'S2',4:'S3',5:'S4',6:'M1',7:'M2',8:'M3',9:'M4',10:'M5',11:'N3',12:'M6',13:'N7',14:'U'}

def check(ok, text):
    if not ok:
        raise ValueError(text)

def canonical(p):
    names = {}
    return tuple(names.setdefault(c, len(names)) for c in p)

def validate(p):
    check(len(p)==14 and all(type(c) is int and 0<=c<14 for c in p), 'tuple domain')
    check(canonical(p)==p, 'tuple not canonical')
    check(all(p[2*i]!=p[2*i+1] for i in range(7)), 'separation')
    return max(p)+1

def reverse(p,q):
    return tuple(p[2*i+(b^((q>>i)&1))] for i in range(7) for b in range(2))

def span(gens):
    values={0}
    for g in gens:
        values |= {a^g for a in tuple(values)}
    return values

def parameters(p):
    C=max(p)+1
    check(set(p)==set(range(C)), 'noncontiguous graph names')
    parent=list(range(C))
    def find(v):
        while parent[v]!=v:
            v=parent[v]
        return v
    for a in range(7):
        parent[find(p[2*a])]=find(p[2*a+1])
    roots={find(v) for v in range(C)}
    components=[]
    for r in roots:
        components.append(sum(1<<i for i in range(7) if find(p[2*i])==r))
    k=len(roots)
    return C,k,7-C+k,span([85,102,120]+components)

def overlaps(p):
    return [{'frequencies':[a,b,a^b], 'classes':[p[2*(f-1)+z] for f in (a,b,a^b) for z in range(2)]}
            for a in range(1,8) for b in range(a+1,8) if (a^b)>b]

def csv_catalogue(path):
    result={}
    with path.open() as f:
        for row in csv.DictReader(f):
            p=tuple(map(int,row['tuple'].split(',')))
            C=validate(p)
            check(C==int(row['classes']), 'catalogue classes')
            check(''.join('0123456789abcd'[c] for c in p)==row['key'], 'catalogue key')
            score=Fraction(int(row['score_num']),int(row['score_den']))
            check(p not in result, 'duplicate catalogue tuple')
            result[p]=(score,row['orbit_id'])
    return result

replayed=[]
for stem, original in [('high','W4_high_cycle'),('low','W5_low_cycle')]:
    version='v2' if stem=='high' else 'v1'
    for kind, extension in [('witnesses','jsonl'),('summary','json')]:
        a=author/f'{original}_{kind}_{version}.{extension}'
        b=base/f'{stem}_{kind}_v1.{extension}'
        check(a.read_bytes()==b.read_bytes(), 'classifier replay byte mismatch '+stem+' '+kind)
        replayed.append({'original':str(a.relative_to(root)), 'replay':b.name, 'sha256':hashlib.sha256(b.read_bytes()).hexdigest()})

for original, new in [('orbit_certificate_v3.csv','replayed_orbit_certificate_v1.csv'),('catalogue_v3.csv','replayed_catalogue_v1.csv'),('verification_summary_v3.txt','replayed_verification_summary_v1.txt')]:
    check((recon/original).read_bytes()==(base/new).read_bytes(), 'reconstruction replay byte mismatch '+original)
    replayed.append({'original':str((recon/original).relative_to(root)), 'replay':new, 'sha256':hashlib.sha256((base/new).read_bytes()).hexdigest()})

reconstruction=csv_catalogue(recon/'catalogue_v3.csv')
check(reconstruction==csv_catalogue(base/'replayed_catalogue_v1.csv'), 'replay dictionary mismatch')
candidate={}
by_orbit={i:set() for i in idmap}
with (author/'W5_complete_local_orbit_members_v1.jsonl').open() as f:
    for line in f:
        row=json.loads(line)
        p=tuple(row['tokens']); validate(p)
        check(p not in candidate, 'duplicate author tuple')
        check(row['orbit'] in idmap,'unknown author orbit')
        candidate[p]=(Fraction(row['score']),idmap[row['orbit']])
        by_orbit[row['orbit']].add(p)
check(candidate==reconstruction, 'full tuple/score/orbit map mismatch')
check(len(candidate)==21392,'catalogue count')

expanded={}
record_ids={}
source_counts={}
for prefix,name in [('W4','W4_high_cycle_witnesses_v2.jsonl'),('W5','W5_low_cycle_witnesses_v1.jsonl')]:
    source_set=set()
    with (author/name).open() as f:
        for index,line in enumerate(f,1):
            row=json.loads(line); p=tuple(row['tokens'])
            C,k,beta,actual_group=parameters(p)
            check(row['record']==index,'record index')
            check((C,k,beta)==(row['C'],row['k'],row['beta']),'record graph fields')
            check(beta>=3 if prefix=='W4' else beta<=2,'record branch')
            check(span(row['group_basis'])==actual_group,'actual component group')
            check(row['denominator']==1<<C,'original denominator')
            edges=row['unordered_edges']; q=row['q']
            check(all(0<=u<v<C for u,v in edges),'unordered edges')
            check(tuple(edges[i][b^((q>>i)&1)] for i in range(7) for b in range(2))==p,'orientation tokens')
            check(row['line_overlaps']==overlaps(p),'actual overlap tokens')
            value=Fraction(row['numerator'],row['denominator'])
            check(value>5,'record threshold')
            rp=canonical(p)
            check(candidate[rp][0]==value,'record exact score')
            record_ids[prefix+':'+str(index)]=candidate[rp][1]
            for mask in actual_group:
                image=canonical(reverse(p,mask))
                check(candidate[image][0]==value,'expanded exact score and tuple')
                if image in expanded:
                    check(expanded[image]==value,'expanded score collision')
                expanded[image]=value
                source_set.add(image)
    source_counts[prefix]=len(source_set)
check({p:v[0] for p,v in candidate.items()}==expanded,'full witness expansion equality')
summary=json.loads((author/'W5_complete_local_orbit_summary_v1.json').read_text())
check(summary['members_sha256']==hashlib.sha256((author/'W5_complete_local_orbit_members_v1.jsonl').read_bytes()).hexdigest(),'summary member hash')
check(summary['expanded_partitions_by_source']==source_counts,'source expansion counts')
check(len(summary['orbits'])==14,'orbit summary length')
mapped=[]
seen_records=set()
for row in summary['orbits']:
    oid=row['orbit']; p=tuple(row['tokens']); validate(p)
    members=by_orbit[oid]
    check(p==min(members),'author orbit minimum')
    check(row['orbit_size']==len(members),'author orbit size')
    check(all(candidate[t]==(Fraction(row['score']),idmap[oid]) for t in members),'author orbit members')
    check(Fraction(row['numerator'],row['denominator'])==Fraction(row['score']),'summary original fraction')
    C,k,beta,group=parameters(p)
    check((C,k,beta)==(row['C'],row['k'],row['beta']),'summary graph fields')
    check(row['degrees']==[p.count(v) for v in range(C)],'degrees')
    check(row['ordered_edges']==[list(p[2*i:2*i+2]) for i in range(7)],'summary endpoint order')
    check(row['line_overlaps']==overlaps(p),'summary overlaps')
    check(row['inherited_name'] is None or row['inherited_name']==idmap[oid],'summary seed name')
    for rid in row['source_record_ids']:
        check(rid not in seen_records and record_ids[rid]==idmap[oid],'source record orbit')
        seen_records.add(rid)
    mapped.append({'author_orbit':oid,'reconstruction_orbit':idmap[oid],'score':row['score'],'members':len(members),'minimum':list(p)})
check(seen_records==set(record_ids),'all record IDs accounted')
report={'comparison':'PASS','full_tuple_score_orbit_identity':True,'members':len(candidate),
        'witness_records_checked':len(record_ids),'expanded_members_by_source':source_counts,
        'histogram':dict(sorted(Counter(str(v[0]) for v in candidate.values()).items())),
        'orbit_mapping':mapped,'exact_replays':replayed}
with (base/'comparison_result_v1.json').open('x') as f:
    json.dump(report,f,indent=2); f.write('\n')
print(json.dumps(report,sort_keys=True))
