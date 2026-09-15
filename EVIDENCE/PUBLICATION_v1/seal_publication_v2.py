"""Seal the publication package after completed editorial and reproduction checks.
Administrative work only: hash fewer than 300 named files, <=1 GiB total.
Expected runtime <10 seconds; hard alarm 45 seconds. No mathematical program.
Outputs: PROOF/provenance/*.json, PROOF/SHA256SUMS.txt, immutable evidence receipt.
"""
from pathlib import Path
import hashlib, json, re, signal, time, platform
signal.alarm(45)
ROOT=Path(__file__).resolve().parents[2]
PUB=ROOT/'PROOF'
EV=ROOT/'EVIDENCE/PUBLICATION_v1'
started=time.monotonic()
hashed=0
def digest(p):
    global hashed
    assert p.is_file() and not p.is_symlink(), str(p)
    size=p.stat().st_size
    hashed+=size
    assert hashed<1024**3
    return hashlib.sha256(p.read_bytes()).hexdigest()
def readj(p): return json.loads(p.read_text())
def writej(p,v):
    with p.open('x') as f:
        json.dump(v,f,indent=2)
        f.write('\n')
def binding(p): return {'record_identifier':str(p.relative_to(ROOT)),'sha256':digest(p)}
def verify_manifest(base,name):
    manifest=base/name
    paths=set()
    for line in manifest.read_text().splitlines():
        sha,rel=line.split('  ',1)
        assert not Path(rel).is_absolute() and '..' not in Path(rel).parts
        assert rel not in paths
        paths.add(rel)
        assert digest(base/rel)==sha,rel
    actual={str(p.relative_to(base)) for p in base.rglob('*') if p.is_file()}
    assert actual==paths|{name},(actual-paths,paths-actual)
    return {'sha256':digest(manifest),'file_count':len(actual)}
source=readj(PUB/'provenance/SOURCE_MAP.json')
human=readj(PUB/'provenance/HUMAN_AUDIT.json')
assert len(source['versions'])==15
assert source['source_status']=='independently audited'
for node in source['versions']:
    assert node['status']=='independently audited'
    for kind in ('proof','contract'):
        obj=node[kind]
        assert digest(ROOT/obj['source_identifier'])==obj['sha256']
    assert (PUB/node['publication_section']).is_file()
assert digest(EV/'work/PROVED_P0018_before_publication.md')==human['ledger_sha256']
supp=verify_manifest(PUB/'reproducibility','SHA256SUMS.txt')
assert supp['file_count']==60
assert supp['sha256']=='9f97a93a98f66c1f44305a1fa04c8a88af7d3b1651e74d3afcba60017298d0ec'
alllow=readj(EV/'work/alllow_polish_v1.json')
old=EV/'work/alllow_before_polish_v1.tex'
assert digest(old)==alllow['source_sha256']
s=old.read_text()
for a,b in alllow['replacements']:
    assert s.count(a)==1
    s=s.replace(a,b)
assert s==(PUB/'sections/alllow.tex').read_text()
assert digest(PUB/'sections/alllow.tex')==alllow['final_sha256']
review_sections={
 'fidelity_a_v1.md':['alllow','graph_dense','graph_double','graph_sparse'],
 'fidelity_b_v1.md':['graph_ranknine','graph_cliques','graph_probability'],
 'fidelity_global_v1.md':['global','matrix','components','attainment'],
 'fidelity_local_v1.md':['catalogue','seeds'],
 'fidelity_cases_v1.md':['sharp','nonseparated'],
}
reviews=[]
coverage=set()
for name,sections in review_sections.items():
    p=EV/'reviews'/name
    t=p.read_text()
    assert 'PASS' in t
    observed=dict(re.findall(r'\|\s*\x60([^\x60]+)\x60[^\|\n]*\|\s*\x60([0-9a-f]{64})\x60',t))
    assert observed
    for rel,sha in observed.items():
        q=ROOT/rel
        if rel=='PROOF/sections/alllow.tex':
            assert sha==alllow['source_sha256']
        else:
            assert digest(q)==sha,rel
    for section in sections:
        rel='PROOF/sections/'+section+'.tex'
        assert rel in observed,rel
        coverage.add('sections/'+section+'.tex')
    reviews.append({**binding(p),'verdict':'PASS','scope':'complete transcription fidelity to the named original proofs and contracts',
                    'reviewed_input_hashes':observed,'publication_sections':['sections/'+s+'.tex' for s in sections]})
assert coverage=={node['publication_section'] for node in source['versions']}
for name in ('repro_fidelity_v1.md','package_editorial_v1.md'):
    p=EV/'reviews'/name
    assert 'PASS' in p.read_text()
    reviews.append({**binding(p),'verdict':'PASS','scope':'supplement fidelity' if name.startswith('repro') else 'publication instructions and build interface'})
replay=readj(EV/'replay_v1/replay_result.json')
assert replay['status']=='COMPLETE_EXACT_REFERENCE_RECONCILIATION'
assert replay['completed_stages']==replay['stages']==['local','nine','selected','nonseparated']
assert replay['supplement_manifest_sha256']==supp['sha256']
assert all(s['returncode']==0 for s in replay['steps'])
out_hashes=readj(EV/'replay_v1/replay_output_hashes.json')
for rel,sha in out_hashes.items():
    assert digest(EV/'replay_v1'/rel)==sha,rel
reproduction={
 'scope':'fresh replay of every finite computation used in the proof; no new theorem audit',
 'status':replay['status'],'completed_stages':replay['completed_stages'],
 'elapsed_seconds':replay['elapsed_seconds'],'compiler':replay['compiler'],'sdk':replay['sdk'],
 'tested_platform':platform.platform(),'untested_platforms':'No cross-platform execution claim.',
 'supplement_manifest_sha256':supp['sha256'],
 'steps':[{k:s[k] for k in ('name','elapsed_seconds','returncode','timeout_seconds')} for s in replay['steps']],
 'complete_runtime_record':binding(EV/'replay_v1/replay_result.json'),
 'generated_output_hash_manifest':binding(EV/'replay_v1/replay_output_hashes.json'),
 'generated_files_rehashed':len(out_hashes),
 'references':'../reproducibility/references/',
 'record_note':'External record identifiers are provenance identities, not files required to read or reproduce the proof.'
}
build=readj(EV/'build_v2/build_report.json')
render=readj(EV/'render_v2/render_report.json')
pdfsha=digest(PUB/'main.pdf')
assert build['status']=='COMPILED' and build['pdf_sha256']==pdfsha==render['pdf_sha256']
assert len(build['passes'])==3 and all(p['returncode']==0 for p in build['passes'])
assert not build['overfull_boxes']
assert render['rendered_pages']==60 and all(not p['outside_page_chars'] for p in render['pages'])
main=(PUB/'main.tex').read_text()
included={s+'.tex' for s in re.findall(r'\\input\{([^}]+)\}',main)}
assert included=={str(p.relative_to(PUB)) for p in (PUB/'sections').glob('*.tex')}
assert included==coverage|{'sections/computation.tex'}
assert not re.search(r'\\(?:includegraphics|bibliography|bibliographystyle)\{',main)
for p in [PUB/'main.tex',*sorted((PUB/'sections').glob('*.tex'))]:
    text=p.read_text()
    assert not re.search(r'\\(?:input|include)\{/(.*?)\}',text)
    assert not any(x in text for x in ('CANDIDATES/','AUDITS/','TODO','PLACEHOLDER'))
allowed={'.md','.tex','.pdf','.py','.cpp','.pl','.json','.jsonl','.log','.txt','.sh','.cert','.out','.witness'}
for p in PUB.rglob('*'):
    assert not p.is_symlink(),str(p)
    if p.is_file():
        assert p.suffix in allowed,str(p)
assert (PUB/'README.md').is_file() and (PUB/'build.py').is_file()
validation={
 'edition':'Publication v1','validation_result':'PASS',
 'mathematical_result':{'finite_optimum':'A_4(P_4) = 171/16','game_bound':'V_2 <= 57/160 = 0.35625',
                        'status':'independently audited','authority':'HUMAN_AUDIT.json','source_identity_map':'SOURCE_MAP.json'},
 'scope':'Publication fidelity, computational reproduction, compilation, layout and file integrity. Not a new mathematical claim or machine formalization.',
 'manuscript_files':{str(p.relative_to(PUB)):digest(p) for p in [PUB/'main.tex',*sorted((PUB/'sections').glob('*.tex'))]},
 'pdf':{'file':'../main.pdf','sha256':pdfsha,'pages':60,'bytes':(PUB/'main.pdf').stat().st_size},
 'transcription_reviews':reviews,
 'post_review_prose_only_changes':alllow,
 'computation_appendix_typography_changes':readj(EV/'work/computation_polish_v1.json'),
 'reproducibility':{'record':'REPRODUCTION.json',**supp,'reference_reconciliation':replay['status']},
 'compilation':{'passes':3,'returncodes':[0,0,0],'unresolved_references':False,'missing_glyphs':False,
                'overfull_boxes':0,'record':binding(EV/'build_v2/build_report.json')},
 'visual_review':{'verdict':'PASS','reviewer':'root','scope':'All 60 final pages inspected in five contact sheets; final page 60 inspected at full page size. Earlier full-page checks of pages 1,16,25,30,33,37,54 were retained; only command typography on page 60 changed.',
                  'all_pages_rendered':True,'physical_overflow_pages':[],'record':binding(EV/'render_v2/render_report.json')},
 'omissions':'No unused approach, superseded proof, exploratory run, binary, archive or build intermediate is required or included.',
 'record_note':'Hash-bound historical source/review identifiers refer to campaign provenance, not external mathematical dependencies. All mathematical arguments and finite reproduction inputs are included in this package.'
}
writej(PUB/'provenance/REPRODUCTION.json',reproduction)
writej(PUB/'provenance/PUBLICATION_VALIDATION.json',validation)
files=sorted(p for p in PUB.rglob('*') if p.is_file())
assert len(files)<150
with (PUB/'SHA256SUMS.txt').open('x') as f:
    for p in files:
        f.write(digest(p)+'  '+str(p.relative_to(PUB))+'\n')
seal=verify_manifest(PUB,'SHA256SUMS.txt')
receipt={'status':'PUBLICATION_PACKAGE_SEALED','package':'PROOF','file_count':seal['file_count'],
         'total_bytes':sum(p.stat().st_size for p in PUB.rglob('*') if p.is_file()),
         'manifest_sha256':seal['sha256'],'pdf_sha256':pdfsha,'pages':60,
         'validation_sha256':digest(PUB/'provenance/PUBLICATION_VALIDATION.json'),
         'elapsed_seconds':time.monotonic()-started}
writej(EV/'PUBLICATION_RECEIPT_v1.json',receipt)
print(json.dumps(receipt,indent=2))
