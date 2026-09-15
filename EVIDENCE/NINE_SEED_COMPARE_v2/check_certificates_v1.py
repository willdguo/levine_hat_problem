"""Fresh finite arithmetic/provenance check; no search executable is run."""
from pathlib import Path
import hashlib
import json
import math
import re

ROOT = Path('/Users/williamguo/Documents/codex/Levine Hat Problem')
ASSIGNMENT = 'AUDITS/NINE_SEED_EXTENSION_v1/COMPARISON_ASSIGNMENT_v2.md'
PREFIX = 'EVIDENCE/PREFIX_EXTENSION/'
RECON = 'EVIDENCE/NINE_SEED_RECON_v1/'

def require(ok, message):
    if not ok:
        raise RuntimeError(message)

def main():
    assignment = (ROOT / ASSIGNMENT).read_text()
    listed = re.findall(r'\| `([^`]+)` \| `([0-9a-f]{64})` \|', assignment)
    require(len(listed) == 38, 'assignment count')
    raw = {}
    hashes = {}
    for name, expected in listed:
        require(name not in raw, 'duplicate input')
        raw[name] = (ROOT / name).read_bytes()
        hashes[name] = hashlib.sha256(raw[name]).hexdigest()
        require(hashes[name] == expected, 'hash mismatch: ' + name)
    print('HASH_BINDING_PASS assigned_files=38')
    def txt(name):
        return raw[name].decode()
    contract = txt('CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md')
    seeds = {}
    for name, pairs in re.findall(r'^\| (M[1-6]|N3|N7|U) \| \(([^()]*)\) \|$', contract, re.M):
        require(name not in seeds, 'contract duplicate')
        seeds[name] = tuple(tuple(map(int, pair)) for pair in pairs.split(','))
    names = ('M1', 'M2', 'M3', 'M4', 'M5', 'M6', 'N3', 'N7', 'U')
    require(set(seeds) == set(names), 'contract names')
    require(raw[RECON+'recon_search_v3.cpp'] == raw[RECON+'recon_search_v4.cpp'], 'source copies differ')
    source_seeds = {}
    for line in txt(RECON+'recon_search_v4.cpp').splitlines():
        found = re.match(r'\s*\{"(M[1-6]|N3|N7|U)",(\d+),', line)
        if found:
            name, r = found.groups()
            require(name not in source_seeds, 'source duplicate')
            pairs = tuple(tuple(map(int, p)) for p in re.findall(r'\{(\d+),(\d+)\}', line))
            source_seeds[name] = (int(r), pairs)
    require(set(source_seeds) == set(names), 'source names')
    candidate_source = txt(PREFIX+'W3_nine_seed_extension_v1.cpp')
    seed_block = candidate_source.split('const std::array<std::array<int,14>,9> pairs={{', 1)[1].split('}};', 1)[0]
    candidate_pairs = [tuple(map(int, x.split(','))) for x in re.findall(r'\{\{([0-9,]+)\}\}', seed_block)]
    require(len(candidate_pairs) == 9, 'candidate source seed shape')
    require(re.search(r'const std::array<std::string,9> names=\{([^;]+)\};',candidate_source).group(1).replace('"','').split(',') == list(names), 'candidate source seed order')

    output_name = PREFIX+'W3_nine_seed_full_v1/output.jsonl'
    records = [json.loads(line) for line in txt(output_name).splitlines()]
    require(records[-1]['event'] == 'end', 'candidate not exact EOF end')
    require(sum(x['event']=='end' for x in records) == 1, 'duplicate end')
    require(not any(x['event'] in ('error','fatal') for x in records), 'candidate error')
    groups = {}
    for kind in ('seed','result','residual'):
        group = [x for x in records if x['event'] == kind]
        require(len(group)==9 and {x['name'] for x in group}==set(names), 'candidate group '+kind)
        groups[kind] = {x['name']:x for x in group}
    end = records[-1]
    require(end['mode']=='full' and end['completed_seeds']==9 and end['errors']==0, 'end contents')
    summary = json.loads(txt(PREFIX+'W3_nine_seed_full_v1/summary.json'))
    certificate = json.loads(txt(PREFIX+'W3_nine_seed_full_v1/certificate.json'))
    verdict = 'NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE'
    require(summary['verdict'] == certificate['status'] == verdict, 'candidate verdict')
    require(summary['results']==[groups['result'][n] for n in names], 'summary actual output mismatch')
    require(certificate['compile_returncode']==certificate['math_returncode']==0, 'candidate exit')
    require(certificate['mode']=='full' and certificate['math_command'][-1]=='full', 'candidate mode')
    require(certificate['math_stdin']=='DEVNULL', 'candidate stdin')
    for file, h in certificate['inputs'].items():
        path=PREFIX+file
        if path in hashes:
            require(h==hashes[path], 'candidate certificate input '+file)
    for file,h in certificate['outputs'].items():
        path=PREFIX+'W3_nine_seed_full_v1/'+file
        if path in hashes:
            require(h==hashes[path], 'candidate certificate output '+file)

    def direct_count(r, k):
        # All r old class names fixed, all k temporary new names required.
        n=sum((-1)**j * math.comb(k,j) * ((r+k-j)*(r+k-j-1))**8 for j in range(k+1))
        q, rem=divmod(n, math.factorial(k))
        require(rem==0 and q>0, 'count division')
        return q

    def chromatic_count(r,C):
        # Surjective named colorings of the r-clique and eight outside edges.
        n=sum((-1)**(C-q) * math.comb(C,q) * math.factorial(q)//math.factorial(q-r) * (q*(q-1))**8 for q in range(r,C+1))
        q,rem=divmod(n,math.factorial(C))
        require(rem==0 and q>0, 'chromatic division')
        return q

    checked=0
    for index,name in enumerate(names):
        r,pairs=source_seeds[name]
        require(pairs==seeds[name] and all(len(p)==2 and p[0]!=p[1] for p in pairs), 'literal mismatch '+name)
        flat=tuple(x for p in pairs for x in p)
        require(candidate_pairs[index]==flat, 'candidate source literal mismatch '+name)
        require(set(flat)==set(range(r)), 'class range '+name)
        seed,result,residual=[groups[kind][name] for kind in ('seed','result','residual')]
        require(tuple(seed['literal'])==flat and seed['r']==r, 'candidate output literal '+name)
        renaming=[-1]*7
        next_name=0
        for c in flat:
            if renaming[c]<0:
                renaming[c]=next_name
                next_name+=1
        require(seed['renaming']==renaming, 'renaming '+name)
        require(result['r']==r and result['min_final_classes']==0 and result['status']=='complete', 'scope '+name)
        require(residual['scope']=='no_residual_terminal', 'residual '+name)
        log_name=RECON+('recon_search_v3.M1.log' if name=='M1' else 'recon_search_v4.'+name+'.log')
        lines=txt(log_name).splitlines()
        require(lines[-1]=='STATUS COMPLETE_BOUND', 'recon EOF '+name)
        require([x for x in lines if x.startswith('STATUS ')]==['STATUS COMPLETE_BOUND'], 'recon status '+name)
        require([x for x in lines if x.startswith('SEED ')]==['SEED '+name+' seconds=120'], 'recon seed '+name)
        require(not any(x.startswith('BAD_LEAF') for x in lines), 'bad leaf '+name)
        rows={}
        for line in lines:
            if line.startswith('C '):
                m=re.fullmatch(r'C (\d+) total=(\d+) discharged=(\d+) unresolved=(\d+) bad=(\d+) accounting=PASS',line)
                require(m is not None,'malformed recon row '+name)
                C,total,discharged,unresolved,bad=map(int,m.groups())
                require(C not in rows,'duplicate recon row '+name)
                rows[C]=(total,discharged,unresolved,bad)
        require(set(rows)==set(range(r,r+17)),'recon range '+name)
        vectors={key:list(map(int,result[key])) for key in ('safe','unsafe','pending','total')}
        require(all(len(v)==24 for v in vectors.values()),'candidate vector lengths')
        for C in range(24):
            count=direct_count(r,C-r) if r<=C<=r+16 else 0
            require(vectors['safe'][C]==vectors['total'][C]==count and vectors['unsafe'][C]==vectors['pending'][C]==0,'candidate count '+name+' '+str(C))
            if r<=C<=r+16:
                require(chromatic_count(r,C)==count,'count formula mismatch')
                require(rows[C]==(count,count,0,0),'recon count '+name+' '+str(C))
                checked+=1
        require(direct_count(r,0)==(r*(r-1))**8 and direct_count(r,16)==1,'boundary counts')
        print('PAIR_COVERAGE_PASS',name,'r='+str(r),'final_classes='+str(r)+'..'+str(r+16),'objects='+str(sum(vectors['total'])))

    for version in (3,4):
        lines=txt(RECON+f'recon_search_v{version}.run.log').splitlines()
        require(lines[-1].startswith('END '), 'run log not ended')
        require([x for x in lines if x.startswith('COMPILE_EXIT ')]==['COMPILE_EXIT 0'],'compile exit')
        expected_exits=['SEARCH_EXIT 0'] if version==3 else ['SEARCH_EXIT '+n+' 0' for n in names[1:]]
        require([x for x in lines if x.startswith('SEARCH_EXIT ')]==expected_exits,'search exits')
        for line in lines:
            m=re.fullmatch(r'(?:INPUT|OUTPUT|PACKET) ([0-9a-f]{64}) (.+)',line)
            if m:
                h,p=m.groups()
                try: relative=str(Path(p).relative_to(ROOT))
                except ValueError: continue
                if relative in hashes:
                    require(h==hashes[relative],'recon execution binding '+relative)
        require(not any('TIMEOUT' in x and not x.startswith('CHILD_TIMEOUT_SECONDS') for x in lines),'recorded timeout')
    print('EXECUTION_RECORD_BINDING_PASS exact_allowed_inputs_only=1 historical_binaries_not_read=1')
    require(checked==153,'entry count')
    print('COMPARISON_FINITE_CHECK_PASS seed_domains=9 paired_final_class_entries=153')

if __name__=='__main__':
    main()
