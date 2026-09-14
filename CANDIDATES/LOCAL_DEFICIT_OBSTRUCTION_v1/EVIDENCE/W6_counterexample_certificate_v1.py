"""Literal finite certificate for one six-class global partition; no search."""
import hashlib
import json
from pathlib import Path
import time

folder=Path(__file__).resolve().parent
plan=folder/'W6_counterexample_plan_v1.md'
output=folder/'W6_counterexample_payload_v1.json'
table=folder/'W6_counterexample_table_v1.md'
log=folder/'W6_counterexample_run_v1.log'
certificate=folder/'W6_counterexample_execution_v1.json'
for path in (output,table,log,certificate):
    if path.exists():raise SystemExit(f'Refusing to overwrite {path}')
start=time.monotonic()
def digest(path):return hashlib.sha256(path.read_bytes()).hexdigest()
record={'status':'started','source_sha256':digest(Path(__file__)),'plan_sha256':digest(plan),'hard_deadline_seconds':60}
try:
    # Literal ordered endpoint classes, not a search output parsed or transformed.
    pairs=((0,5),(4,2),(1,2),(1,5),(1,0),(1,5),(4,5),(0,4),(0,1),(0,2),(5,3),(4,3),(1,3),(2,3),(0,5))
    expected=(320,316,322,322,322,320,322,316,320,316,322,320,320,322,320)
    assert all(u!=v for u,v in pairs)
    planes=[[a for a in range(1,16) if (a&z).bit_count()%2==0] for z in range(1,16)]
    assert all(len(H)==7 for H in planes)
    profiles=[];matrix=[]
    for H in planes+[list(range(1,16))]:
        maxima=[];ranges=[];hist=[0]*9
        for mask in range(64):
            e=[(mask>>c)&1 for c in range(6)]
            rows=[]
            for x in range(16):
                value=0
                for a in H:
                    u,v=pairs[a-1]
                    linear=(a&x).bit_count()%2
                    value+=e[u]*linear+e[v]*(1-linear)
                rows.append(value)
            maxima.append(max(rows));ranges.append(max(rows)-min(rows));hist[ranges[-1]]+=1
            assert time.monotonic()-start<60
        assert sum(maxima)*2==len(H)*64+sum(ranges)
        profiles.append({'frequencies':H,'maxima_for_masks_0_to_63':maxima,'ranges_for_masks_0_to_63':ranges,'range_histogram_0_to_8':hist,'maxima_sum':sum(maxima),'denominator':64})
    assert tuple(p['maxima_sum'] for p in profiles[:15])==expected
    assert all(p['maxima_sum']!=324 for p in profiles[:15])
    assert sum(expected)==4800
    assert sum(expected)*32>2397*64
    # Save the entire common-mask table, so identical classes are visibly shared.
    for mask in range(64):
        matrix.append([p['maxima_for_masks_0_to_63'][mask] for p in profiles])
    payload={'status':'complete','global_pairs':pairs,'global_class_count':6,'locals':profiles[:15],'global':profiles[15],
             'sum_local_numerator':4800,'sum_local_denominator':64,'all_separated':True,'all_nonsharp':True,'common_mask_maxima_matrix':matrix}
    output.write_text(json.dumps(payload,indent=2)+'\n')
    lines=['# W6 counterexample literal score table','',
           'Each row uses the one shared six-bit global class assignment; columns z=1,...,15 are local maxima over all sixteen rows. The last column is the global maximum. Every sum has denominator64.','',
           '| Mask | '+ ' | '.join([str(z) for z in range(1,16)])+' | Global |',
           '|---:'+'|---:'*16+'|']
    for mask,row in enumerate(matrix):lines.append('| '+str(mask)+' | '+' | '.join(map(str,row))+' |')
    lines.append('| Sum | '+' | '.join(str(p['maxima_sum']) for p in profiles)+' |')
    lines+=['','Local sums total4800/64=75. Every local numerator differs from324, the sharp value81/16 on denominator64.','',
            '## Range histograms','', '| z | count0 | count1 | count2 | count3 | count4 | A3 numerator /64 |','|---:|---:|---:|---:|---:|---:|---:|']
    for z,p in enumerate(profiles[:15],1):
        lines.append('| '+str(z)+' | '+' | '.join(map(str,p['range_histogram_0_to_8'][:5]))+' | '+str(p['maxima_sum'])+' |')
    table.write_text('\n'.join(lines)+'\n')
    record.update({'status':'complete','literal_local_assignments':960,'literal_global_assignments':64,'row_evaluations':16384,'output_sha256':digest(output),'table_sha256':digest(table),'global_numerator':profiles[15]['maxima_sum'],'global_denominator':64})
    log.write_text('Complete literal verification: 15 local planes and one global graph, all64 shared assignments and all16 rows. Local total4800/64.\n')
except Exception as exc:
    record.update({'status':'failed','error':repr(exc)})
finally:
    record['elapsed_seconds']=time.monotonic()-start
    if log.exists():record['log_sha256']=digest(log)
    certificate.write_text(json.dumps(record,indent=2,sort_keys=True)+'\n')
print(json.dumps(record,sort_keys=True))
if record['status']!='complete':raise SystemExit(1)
