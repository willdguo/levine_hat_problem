"""Delegation, models and exact accepted geometry."""
from fractions import Fraction as F
from collections import defaultdict
import importlib.util
from pathlib import Path
import gzip,hashlib,json,os,sys
sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
CONT=HERE.parents[1]
WINGS=CONT/'wings'/'third'
sys.path.insert(0,str(WINGS))
import model as m
DELEGATION='a0912676fbfa5af75441e343979a7804a0e377b961d9e5e13f73a9c5ff0b2e1e'

DOMAINS=[(8675,8725,F(9,16),F(5,8)),(8650,8700,F(27,32),F(7,8))]

def initialize(work):
    global ids,identity,baseline,shared,hp,joint
    data=(HERE/'ASSIGNMENT.json').read_bytes()
    assert m.admin.sha(data)==DELEGATION and (WINGS/'delegated-central-new.json').read_bytes()==data
    st=json.loads(data);ids=st['indices'];assert len(ids)==len(set(ids))==9
    assert st['domains']==[[8675,8725,'9/16','5/8'],[8650,8700,'27/32','7/8']] and F(st['target'])==m.T
    assert m.admin.sha((WINGS/'model.py').read_bytes())=='7463cf9df3bc41190f9c514031107fe9c5801b5085b560e2741a8d9c6a5e6e91'
    m.initialize(work)
    identity=m.admin.sha(m.admin.jsonbytes(m.ident));assert identity==st['source_inputs']
    whole=[m.rect(m.leaves[i]) for i in ids]
    for L,R,P,Q in DOMAINS:assert not m.missing(L,R,P,Q,whole)
    assert all(any(L<=l<r<=R and P<=p<q<=Q for L,R,P,Q in DOMAINS) for l,r,p,q in whole)
    import strengthen as shared
    shared.init()
    import high_precision as hp
    jf=CONT/'far/middle_third/oriented_rows.py'
    assert m.admin.sha(jf.read_bytes())=='b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57'
    spec=importlib.util.spec_from_file_location('joint_oriented_caps_201',jf)
    joint=importlib.util.module_from_spec(spec);spec.loader.exec_module(joint)
    pin=dict(assignment=DELEGATION,target=str(m.T),ident=m.ident,threshold_hash=m.admin.sha((WINGS/'high_precision.py').read_bytes()),
             extended=shared.hashes,pair=shared.pair_hash,orientation=shared.orientation_hashes,
             strengthen=m.admin.sha((WINGS/'strengthen.py').read_bytes()))
    dest=HERE/'inputs.json'
    if dest.exists():assert json.loads(dest.read_bytes())==pin
    else:m.admin.atomic(dest,m.admin.jsonbytes(pin))
    basefile=HERE/'inherited.json'
    if basefile.exists():baseline=json.loads(basefile.read_bytes())
    else:
        baseline=[]
        for kind in ('scan','accepted'):
            for fp in sorted((WINGS/kind).glob('*.json')):
                h=json.loads(fp.read_bytes())
                if h.get('index') not in ids or not h.get('accepted'):continue
                assert h['identity']==identity and F(h['upper'])<=m.T
                baseline.append(dict(source=kind,file=fp.name,sha=m.admin.sha(fp.read_bytes()),row=h))
        m.admin.atomic(basefile,m.admin.jsonbytes(baseline))
    for z in baseline:
        assert m.admin.sha((WINGS/z['source']/z['file']).read_bytes())==z['sha']

def matrix(i,l,r,p,q,kind,mode,width,parents=None):
    if kind in ('joint-oriented','pd-joint','matched-cut','raw-signed','common-window'):
        mat=shared.make(i,l,r,p,q,mode,width,'oriented')
        if parents is not None:parents['oriented']=mat
        a,b=F(l,10000),F(r,10000)
        mat=joint.augment(mat,mode,a,b,p,q,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows,shared.tail)
        if parents is not None:parents['joint-oriented']=mat
        if kind in ('pd-joint','matched-cut','raw-signed','common-window'):
            import pd_kernel
            mat=pd_kernel.augment(mat,a,b,p,q,m.previous.count_rows)
            if parents is not None:parents['pd-joint']=mat
        if kind in ('matched-cut','raw-signed','common-window'):
            import matched_cut_rows
            mat=matched_cut_rows.augment(mat,mode,a,b,joint)
            if parents is not None:parents['matched-cut']=mat
        if kind in ('raw-signed','common-window'):
            import raw_signed_cut
            mat=raw_signed_cut.augment(mat,mode,a,b,joint)
            if parents is not None:parents['raw-signed']=mat
        if kind=='common-window':
            import common_score
            f=CONT/'matched/third/experimental/common_local.py'
            spec=importlib.util.spec_from_file_location('upper_third_shelled_common_local',f)
            loc=importlib.util.module_from_spec(spec);spec.loader.exec_module(loc)
            mat=common_score.augment(mat,a,b,m.T,F(1,10**8),loc)
        return mat
    if kind in ('extended','pair','oriented'):return shared.make(i,l,r,p,q,mode,width,kind)
    return m.system(i,l,r,p,q,kind,mode,width)

def coordinates(h):return h['l'],h['r'],F(h['p']),F(h['q'])

def records():
    a=[(z['source'],z['row']) for z in baseline]
    for fp in (HERE/'receipts').glob('*.json'):
        h=json.loads(fp.read_bytes());assert h['identity']==identity and h['index'] in ids
        a.append(('local',h))
    return a

def missing(rows):
    cells=[coordinates(h) for source,h in rows]
    return [box for domain in DOMAINS for box in m.missing(*domain,cells)]

def snap(rows):
    holes=missing(rows);rects=[coordinates(h) for src,h in rows]
    open_ids=[i for i in ids if m.missing(*m.rect(m.leaves[i]),rects)]
    area=sum(F(r-l,10000)*(q-p) for l,r,p,q in holes)
    result=dict(target=str(m.T),indices=len(ids),covered=len(ids)-len(open_ids),local_count=sum(src=='local' for src,h in rows),
                open_indices=open_ids,gaps=[[l,r,str(p),str(q)] for l,r,p,q in holes],uncovered_fraction=str(area/F(3,6400)))
    m.admin.atomic(HERE/'progress.json',m.admin.jsonbytes(result))
    return result

def publish(rows,i,l,r,p,q,kind,mode,width,ub,cert=None,den=2**22):
    assert i in ids and ub<=m.T
    payload=dict(index=i,key=m.leaves[i]['key'],l=l,r=r,p=str(p),q=str(q),method=kind,mode=mode,width=str(width),
                 upper=str(ub),denominator=den,target=str(m.T),identity=identity,accepted=True)
    if kind in ('extended','pair','oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window'):payload['extra_shas']=shared.hashes
    if kind in ('pair','oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window'):payload['pair_sha']=shared.pair_hash
    if kind in ('oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window'):payload['orientation_shas']=shared.orientation_hashes
    if kind in ('joint-oriented','pd-joint','matched-cut','raw-signed','common-window'):payload['joint_orientation_sha']=m.admin.sha(Path(joint.__file__).read_bytes())
    if kind in ('pd-joint','matched-cut','raw-signed','common-window'):payload['pd_kernel_sha']=m.admin.sha((HERE/'pd_kernel.py').read_bytes())
    if kind in ('matched-cut','raw-signed','common-window'):payload['matched_cut_sha']=m.admin.sha((HERE/'matched_cut_rows.py').read_bytes())
    if kind in ('raw-signed','common-window'):payload['raw_signed_cut_sha']=m.admin.sha((HERE/'raw_signed_cut.py').read_bytes())
    if kind=='common-window':
        payload.update(score_window=str(F(1,10**8)),shell_sha=m.admin.sha((HERE/'common_score.py').read_bytes()),
                       localizer_sha=m.admin.sha((CONT/'matched/third/experimental/common_local.py').read_bytes()))
    if cert is not None:
        bits=gzip.compress(m.admin.jsonbytes(cert),mtime=0);sha=m.admin.sha(bits)
        dual=HERE/'duals'/(sha+'.json.gz')
        if dual.exists():assert m.admin.sha(dual.read_bytes())==sha
        else:m.admin.atomic(dual,bits)
        payload.update(dual=str(dual.relative_to(HERE)),dual_sha=sha)
    sig=m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q),kind,mode,str(width)]))[:24]
    m.admin.atomic(HERE/'receipts'/(sig+'.json'),m.admin.jsonbytes(payload));rows.append(('local',payload))
