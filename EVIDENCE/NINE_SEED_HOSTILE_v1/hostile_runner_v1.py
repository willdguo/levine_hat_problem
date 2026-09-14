"""New hostile check/replay runner. Requires root advance registration. No stdin."""
import hashlib
import json
import math
from pathlib import Path
import subprocess
import time
import traceback

BASE=Path(__file__).resolve().parent
ROOT=BASE.parent.parent
RUN=BASE/'run_v1'
SOURCE=BASE/'hostile_check_v1.cpp'
EXPECTED={
 'STATEMENT.md':'e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020',
 'CANDIDATES/NINE_SEED_EXTENSION_v1/CANDIDATE_PROOF_v1.md':'0a9dcdf1415d17d8ec2c263279bb16c0d0ecdd98ed8c4539cc7885b6870cafff',
 'CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md':'e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c',
 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_extension_v1.cpp':'5cb3905dec6f8e00df0e4debd82eaf93f4be28600c5859acb063351c23a3d6d8',
 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_runner_v1.py':'f435876ee66d3e920f9c680c13c00bb45ffa8730b298485593396e9d2b087dbc',
 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/output.jsonl':'277f58bca69ce57d02ed61ce4828d31f437df366ff070241e26e1761460ed4f9',
 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/summary.json':'a6f4da1007ab3fdfdf61eec352105a2e79bca923b452b943b9e4e726e03907a7',
 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/certificate.json':'215a6a454150cbfa24b5f05d1789eea8ac9011161170c7704bdfc3bac4375806',
 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/compile.log':'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1/math.log':'e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855',
 'AUDIT_CHECKLIST.md':'00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200',
 'AUDITS/NINE_SEED_EXTENSION_v1/HOSTILE_ASSIGNMENT_v1.md':'bce2dbc7b721fa51fbe394d9bee4ae39e51e448142e66cdcef119a019c504db0',
}
LITERAL={
 'M1':[0,1,0,1,0,2,0,3,0,4,3,1,4,1],
 'M2':[0,1,0,1,0,2,0,3,1,3,4,3,2,3],
 'M3':[0,1,0,1,0,2,0,3,3,1,4,1,0,4],
 'M4':[0,1,0,1,2,3,0,2,1,2,1,3,4,2],
 'M5':[0,1,0,2,0,3,0,4,1,2,2,4,3,4],
 'M6':[0,1,0,2,1,2,0,3,1,3,2,4,0,4],
 'N3':[0,1,0,2,0,3,0,4,1,4,2,4,3,5],
 'N7':[0,1,0,2,3,5,0,4,1,4,2,4,0,3],
 'U':[0,1,0,2,1,2,0,3,1,4,1,5,0,6],
}

def require(condition,label):
    if not condition: raise RuntimeError(label)

def digest(path): return hashlib.sha256(path.read_bytes()).hexdigest()

def check_hashes():
    actual={name:digest(ROOT/name) for name in EXPECTED}
    require(actual==EXPECTED,'frozen_input_hash_change')
    return actual

def counts_by_graph_polynomial(r,m):
    # Expand (q)_r * (q^2-q)^m into the falling-factorial basis.
    # q*(q)_k = (q)_(k+1)+k*(q)_k, with arbitrary-precision coefficients.
    v=[0]*24;v[r]=1
    def multiply_q(v):
        out=[0]*24
        for k,n in enumerate(v):
            out[k]+=k*n
            if k<23:out[k+1]+=n
        return out
    for _ in range(m):
        qv=multiply_q(v);qqv=multiply_q(qv)
        v=[a-b for a,b in zip(qqv,qv)]
    return v

def counts_by_surjections(r,m):
    v=[]
    for c in range(24):
        n=sum((-1)**(c-q)*math.comb(c,q)*
            (math.prod(range(q-r+1,q+1)) if q>=r else 0)*(q*(q-1))**m
            for q in range(c+1))
        require(n>=0 and n%math.factorial(c)==0,'surjection_integrality')
        v.append(n//math.factorial(c))
    return v

def parse_full(path):
    records=[json.loads(line) for line in path.read_text().splitlines()]
    require(records[-1]['event']=='end','last_record')
    allowed={'geometry','seed','progress','result','residual','end'}
    require(all(x['event'] in allowed for x in records),'unexpected_record')
    groups={k:[x for x in records if x['event']==k] for k in allowed}
    require(len(groups['end'])==len(groups['geometry'])==1,'end_geometry_unique')
    end=groups['end'][0]
    require(end['mode']=='full' and end['completed_seeds']==9 and end['errors']==0,'complete_end')
    for kind in ['seed','result','residual']:
        require(sorted(x['name'] for x in groups[kind])==sorted(LITERAL),'named_record_bijection')
    indexed={k:{x['name']:x for x in groups[k]} for k in ['seed','result','residual']}
    require(groups['geometry'][0]=={'event':'geometry','patterns':14348907,'row_cases':229582512,'pair_sum':59704376},'geometry_output')
    for name,literal in LITERAL.items():
        seed=indexed['seed'][name];result=indexed['result'][name];residual=indexed['residual'][name]
        r=len(set(literal));renaming=[-1]*7;next_class=0
        for old in literal:
            if renaming[old]<0:renaming[old]=next_class;next_class+=1
        require(seed['literal']==literal and seed['renaming']==renaming,'literal_endpoint_binding')
        require(seed['r']==result['r']==r,'class_count')
        require((seed['score_sum'],seed['loss_sum'])==({5:(161,7),6:(322,14),7:(642,30)}[r]),'seed_score')
        expected=counts_by_graph_polynomial(r,8)
        require(expected==counts_by_surjections(r,8),'independent_count_agreement')
        for key in ['safe','total']:require(list(map(int,result[key]))==expected,'exact_final_class_vector_'+key)
        for key in ['unsafe','pending']:require(list(map(int,result[key]))==[0]*24,'zero_'+key)
        require(result['status']=='complete' and result['min_final_classes']==0,'full_unrestricted_completion')
        require(residual=={'event':'residual','name':name,'scope':'no_residual_terminal'},'residual_marker')
        require(result['nodes']==sum(result['depth_nodes'])==sum(result['class_nodes']),'node_total')
        require(result['depth_nodes'][8]==result['depth_safe'][8],'all_terminal_safe')
        require(all(0<=e<=s<=n for e,s,n in zip(result['depth_equal'],result['depth_safe'],result['depth_nodes'])),'threshold_telemetry')
        require(result['nodes']<=1000000000 and result['lookups']<=2000000000000 and result['updates']<=8000000000000,'source_work_caps')
    return groups,indexed

def reconcile():
    original=ROOT/'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1'
    old_groups,old=parse_full(original/'output.jsonl')
    new_groups,new=parse_full(RUN/'replay.jsonl')
    require(old==new,'full_replay_seed_result_residual_exact_equality')
    summary=json.loads((original/'summary.json').read_text())
    require(summary['verdict']=='NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE' and summary['completed_seeds']==9,'original_summary_verdict')
    require({x['name']:x for x in summary['results']}==old['result'],'summary_result_binding')
    for key in ['safe','unsafe','pending','total']:
        aggregate=[sum(int(old['result'][n][key][c]) for n in LITERAL) for c in range(24)]
        require(list(map(int,summary['aggregate'][key]))==aggregate,'summary_aggregate_'+key)
    for r in [5,6,7]:
        raw=summary['raw_costs'][str(r)]
        vectors=[counts_by_graph_polynomial(r,m) for m in range(9)]
        require(all(v==counts_by_surjections(r,m) for m,v in enumerate(vectors)),'all_prefix_count_agreement')
        require(list(map(int,raw['raw_nodes_by_depth']))==list(map(sum,vectors)),'raw_depth_counts')
        require(list(map(int,raw['totals_by_final_class']))==vectors[8],'raw_class_counts')
        require(int(raw['raw_leaves'])==sum(vectors[8]),'raw_leaf_count')
    cert=json.loads((original/'certificate.json').read_text())
    require(cert['math_returncode']==cert['compile_returncode']==0 and cert['math_stdin']=='DEVNULL','old_execution_metadata')
    require(cert['status']==summary['verdict'] and cert['mode']=='full','old_certificate_status')
    for short in ['W3_nine_seed_extension_v1.cpp','W3_nine_seed_runner_v1.py']:
        require(cert['inputs'][short]==EXPECTED['EVIDENCE/PREFIX_EXTENSION/'+short],'old_input_binding')
    for short in ['output.jsonl','summary.json','compile.log','math.log']:
        require(cert['outputs'][short]==digest(original/short),'old_output_binding')
    checks=[json.loads(line) for line in (RUN/'checks.jsonl').read_text().splitlines()]
    require(checks[-1]['event']=='hostile_checks_end' and checks[-1]['status']=='PASS','new_independent_checks_complete')
    require(not any(x['event']=='hostile_failure' for x in checks),'new_check_failure')
    return {'verdict':'HOSTILE_CHECKS_AND_FULL_REPLAY_PASS','geometry_exhaustive':14348907,
        'independent_checks':checks[-1],'replayed_seeds':list(LITERAL),
        'original_and_replay_results_exactly_equal':True,
        'all_final_class_vectors_checked':True,'frozen_input_hashes_after':check_hashes(),
        'scope':'Proof-aware hostile audit evidence; not proof-blind reconstruction or cross-family review.',
        'provenance_limit':'Original executable and original plan are outside allowlist; their certificate hashes are recorded claims, not independently verified file hashes.'}

def main():
    RUN.mkdir(exist_ok=False)
    cert={'status':'STARTED','stdin':'DEVNULL','started_unix':time.time(),
          'inputs':check_hashes(),'new_sources':{p.name:digest(p) for p in [SOURCE,Path(__file__),BASE/'hostile_plan_v1.md']},
          'compile_timeout_seconds':120,'checks_timeout_seconds':300,'replay_timeout_seconds':1560}
    try:
        binary=RUN/'hostile_check'
        command=['/usr/bin/xcrun','--sdk','macosx','clang++','-std=c++17','-O3','-pthread',str(SOURCE),'-o',str(binary)]
        cert['compile_command']=command
        with (RUN/'compile.log').open('wb') as log:
            result=subprocess.run(command,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT,timeout=120)
        require(result.returncode==0,'hostile_compile_failed')
        cert['compile_returncode']=result.returncode;cert['binary_sha256']=digest(binary)
        for mode,timeout in [('checks',300),('replay',1560)]:
            command=[str(binary),mode];start=time.monotonic()
            with (RUN/(mode+'.jsonl')).open('wb') as out,(RUN/(mode+'.log')).open('wb') as log:
                result=subprocess.run(command,stdin=subprocess.DEVNULL,stdout=out,stderr=log,timeout=timeout)
            cert[mode]={'command':command,'returncode':result.returncode,'elapsed_seconds':time.monotonic()-start}
            require(result.returncode==0,'hostile_'+mode+'_failed')
        start=time.monotonic();report=reconcile();cert['reconciliation_elapsed_seconds']=time.monotonic()-start
        (RUN/'report.json').write_text(json.dumps(report,indent=2)+'\n');cert['status']=report['verdict']
    except BaseException as exc:
        cert['status']='FAIL_OR_INCONCLUSIVE';cert['exception']=repr(exc)
        (RUN/'runner_error.log').write_text(traceback.format_exc())
    finally:
        cert['finished_unix']=time.time()
        cert['outputs']={p.name:digest(p) for p in RUN.iterdir() if p.is_file() and p.name!='certificate.json'}
        (RUN/'certificate.json').write_text(json.dumps(cert,indent=2)+'\n')
        print(json.dumps({'status':cert['status'],'directory':str(RUN)}),flush=True)
    return 0 if cert['status']=='HOSTILE_CHECKS_AND_FULL_REPLAY_PASS' else 1

if __name__=='__main__':raise SystemExit(main())
