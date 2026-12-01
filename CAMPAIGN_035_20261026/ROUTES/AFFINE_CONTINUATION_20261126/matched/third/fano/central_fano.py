"""Optional maximizing-line Fano cut banks and branchwise exact replay for the central chart."""
import argparse
from fractions import Fraction as F
import gzip
import hashlib
import importlib
import json
from math import ceil, floor
import os
from pathlib import Path
import pickle
import sys

HERE=Path(__file__).resolve().parent
MATCHED=HERE.parents[1]
ROUTE=MATCHED.parent
PILOT=ROUTE/'dual_search'/'fano'
TARGET=F(201,320)
PINS={
    HERE/'graph_adapter.py':'456debf147dea953320a5353055cc3f89c7bf0ffe3e3d54c2e29c6b498c0c690',
    MATCHED/'stronger'/'run_slab.py':'cd9a06a93caa7f82c95ddf699cb52a8736650178fc82881658a43409bd53f859',
    HERE.parent/'check.py':'f161ff8f34613caef6c4b2c55e8ea59b90beeac8dab405b8ca95037045390b15',
    PILOT/'pilot.py':'133fbcc1a89b07ec245938c86fdbdb2b483c518c0882769811e3da29d3a2f522',
    PILOT/'graph_rows.py':'f9633cbb3cfdfa5ca46e7226d580b77acb0a1c316d1ba645a5e09e74d43ea251',
    PILOT/'projection.py':'a5a7775b04063e591c2631f3aebfdc0400cad9b61d734054a165b9770e9e73e2',
    PILOT/'oracle.py':'b432dfc7163910d0a9d318ceda3b3185790c9439c44cf9f459fd160cf3684c79',
    PILOT/'PROJECTION.md':'f75ae0d65638dd464a436299391422ed2043a490c56749b07ce75ffc262f7a87',
}
ARC='r31_signed_middle_upper'


def sha(data):
    return hashlib.sha256(data).hexdigest()


def encode(x):
    return (json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()


def compressed(x):
    return gzip.compress(encode(x),mtime=0)


def save(path, data):
    path.parent.mkdir(parents=True,exist_ok=True)
    temp=path.with_name(f'.{path.name}.{os.getpid()}.tmp')
    with temp.open('wb') as stream:
        stream.write(data);stream.flush();os.fsync(stream.fileno())
    os.replace(temp,path)


def bands(lo,hi,count):
    """Closed bands covering all real scaled values, including a singleton."""
    if count<1 or lo>hi:raise ValueError('Invalid subdivision')
    edges=sorted({lo+i*(hi-lo)//count for i in range(count+1)})
    return list(zip(edges,edges[1:])) if lo<hi else [(lo,lo)]


def branch_plan(M,N,w,v,target,D,W,parts,u_parts,maximum_deficit):
    if not (3*D<=4*M<=4*N<=4*D and 2*M*M>=D*D and W//4<=w<=v<=W//2 and target>=F(5,8)):
        raise ValueError('The marked type-17/high-only parameter conditions must hold')
    top=maximum_deficit(M,N,v,target)
    plan=[]
    if top<0:return top,plan
    assert top<=D
    for a,b in bands(0,top,parts):
        high=max(F(0),F(a,D)-1-F(N,2*D)+2*target) if 2*b<=3*M-2*D else F(0)
        bottom=floor(2*high*D)
        subdivisions=[] if bottom>b else bands(bottom,b,u_parts)
        plan.append((a,b,high,bottom,subdivisions))
    return top,plan


def packed_rows(cuts):
    return [[[[i,str(value)] for i,value in enumerate(row) if value],str(rhs)]
            for row,rhs in sorted(set(cuts))]


def decoded_rows(table):
    result=[]
    for entries,rhs in table:
        row=[F(0)]*20
        for i,v in entries:
            assert 0<=i<20 and row[i]==0 and F(v)!=0
            row[i]=F(v)
        result.append((tuple(row),F(rhs)))
    return result


def make_bank(source,box,target,parts,u_parts,weights):
    """Build every branch from the same fixed-line source used by the pinned pilot."""
    import projection,oracle
    import r29_flat_fixed_difference as fixed
    import r29_maximum_line_hyperplanes as line
    import r27_dense_sparse_transfer as transfer
    from r29_rooted_fano_deficits import rooted_rows
    l,r,p,q=box;m,n=F(l,10000),F(r,10000);D,W=fixed.D,fixed.W
    M,N=floor(m*D),ceil(n*D)
    w,v=floor(p*W/2),ceil(q*W/2)
    assert F(M,D)<=m<=n<=F(N,D) and F(2*w,W)<=p<=q<=F(2*v,W)
    assert transfer.joint.previous.high_only_available(F(M,D),target)
    top,plan=branch_plan(M,N,w,v,target,D,W,parts,u_parts,line.maximum_deficit)
    result=dict(D=D,W=W,outer_grid=[M,N,w,v],maximum_scaled_A=top,A_bands=[],branches={})
    old=source.source.old
    fan=old.fano(M,N) if plan else None
    for a,b,high,bottom,subboxes in plan:
        result['A_bands'].append(dict(A=[a,b],high_floor=str(high),U_bottom=bottom,
                                      excluded=bottom>b,U_bands=subboxes))
        if not subboxes:continue
        rows,rhs=transfer.comparisons(M,N,a,b,w,v,fan,old.exterior(M,N,a,b),
                                      high_only=True,target=target)
        if high:
            rows.append([0]*5+[-1]*4+[0]*14);rhs.append(-7*F(w,W)*high)
        rooted_rows(rows,rhs,p,q,F(a,D))
        for ul,ur in subboxes:
            label=f'A-{a}-{b}-U-{ul}-{ur}'
            params=dict(density=(p,q),coefficient=(m,n),high_pair_floor=F(ul,D),retain_overlap=True)
            archive=[projection.archived_row(row,upper,**params) for row,upper in zip(rows,rhs)]
            support=dict(source.bounds(M,N,a,b,ul,ur))
            simple=source.source.bounds(M,N,a,b,ul,ur)[17]
            support.update({(j,F(1),price):value for (j,price),value in simple.items()})
            projected=projection.cancel_opposite_overlaps([*archive,*projection.support_rows(support,**params)])
            cuts=[*projected,*projection.pair_rows(F(a,D))]
            selected=weights.get(label,[])
            if selected:
                auxiliary=oracle.inputs(rows,rhs,support,p,q,m,n,F(a,D),F(ul,D),F(ur,D))
                for payer in selected:
                    if any(type(i)!=int or type(z)!=int or not 0<=i<len(auxiliary) or z<0
                           for i,z in payer):
                        raise ValueError('Malformed nonnegative Farkas combination')
                    cuts.append(oracle.exact(auxiliary,payer,p,q,m,n,F(ul,D)))
            result['branches'][label]=dict(A=[a,b],U=[ul,ur],weights=selected,global_rows=packed_rows(cuts))
    if set(weights)-result['branches'].keys():raise ValueError('Weights name a nonexistent line branch')
    return result


def run(arg):
    if not __debug__:raise RuntimeError('The pinned checker requires assertions')
    sys.dont_write_bytecode=True
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name]='1'
    for file,pin in PINS.items():
        if sha(file.read_bytes())!=pin:raise RuntimeError(f'Source changed: {file}')
    sys.path[:0]=[str(HERE.parent),str(MATCHED/'stronger')]
    import check as third
    import run_slab as proof
    assert Path(third.__file__).resolve()==HERE.parent/'check.py'
    experiments=proof.verified_experiments(arg.work)
    sys.path[:0]=[str(experiments),str(PILOT),str(MATCHED),str(ROUTE/'dual_search')]
    paths=dict(matched_rows=MATCHED/'matched_rows.py',kernel_count_rows=MATCHED/'kernel_count_rows.py',
               lex_counts=ROUTE/'dual_search/lex_counts.py',raw_rooted=MATCHED/'raw_rooted.py')
    mods={}
    for name,path in paths.items():
        assert sha(path.read_bytes())==third.ROWS[name][1]
        mods[name]=importlib.import_module(name)
        assert Path(mods[name].__file__).resolve()==path
    import graph_adapter,projection
    import r26_refined_dense as native
    import r26_conditional_verify as base
    import r26_high_moments as geo
    import r29_flat_fixed_difference as fixed
    import r27_sparse_marked_line as marked
    archive=(experiments/(ARC+'.json.gz')).read_bytes()
    assert sha(archive)==proof.ARCHIVES[ARC]
    records=json.loads(gzip.decompress(archive))
    if arg.key not in records:raise ValueError('Unknown central archive key')
    (mode,width),_=records[arg.key]
    if mode not in (40,41):raise ValueError('Expected archived central level 40 or 41')
    l,r,p,q=geo.rectangle(arg.key)
    if arg.m_bounds:
        left,right=arg.m_bounds
        if not l<=left<right<=r:raise ValueError('M is outside its source key')
        l,r=left,right
    if arg.p_bounds:
        lo,hi=arg.p_bounds
        if not p<=lo<hi<=q:raise ValueError('Density is outside its source key')
        p,q=lo,hi
    if not (8500<=l<r<=8650 and F(1,2)<=p<q<=1 and F(5,8)<=arg.target<=1):
        raise ValueError('Expected a dense central rectangle and signed target at least 5/8')
    box=(l,r,p,q);m,n=F(l,10000),F(r,10000)
    params=dict(source=proof.PIN,archive=ARC,archive_sha=proof.ARCHIVES[ARC],profile_sha=proof.PROFILES,
        key=arg.key,box=[l,r,str(p),str(q)],target=str(arg.target),detail=mode,width=str(width),
        A_parts=arg.parts,U_parts=arg.u_parts,helpers={str(k.relative_to(ROUTE)):v for k,v in PINS.items()},
        augmented_rows={key:third.ROWS[key][1] for key in mods},producer_sha=sha(Path(__file__).read_bytes()))
    folder=arg.output or HERE/'banks'/sha(encode(params))[:24]
    file=folder/'bank.json.gz'
    if arg.stage=='bank':
        weights=json.loads(arg.weights.read_bytes()) if arg.weights else {}
        previous=None
        if file.exists():raise FileExistsError(f'Choose a fresh output directory to preserve {file}')
    else:
        previous=json.loads(gzip.decompress(file.read_bytes()))
        if previous['inputs']!=params:raise ValueError('Bank inputs differ from the requested rectangle')
        weights={k:b['weights'] for k,b in previous['bank']['branches'].items() if b['weights']}
    # Proof replay always reconstructs the full marked/fixed tables from source.
    fixed_source=fixed.Profiles(source=marked.Profiles())
    bank=make_bank(fixed_source,box,arg.target,arg.parts,arg.u_parts,weights)
    payload=dict(inputs=params,bank=bank)
    if previous is not None and encode(previous)!=encode(payload):
        raise ArithmeticError('Stored branch cuts or coverage differ from fixed-line reconstruction')
    if arg.stage=='bank':
        save(file,compressed(payload))
        print('Saved reconstructed fixed-line branch bank',file,'branches',len(bank['branches']))
        return
    bank_hash=sha(file.read_bytes())
    profile_bytes=(arg.work/'profiles.pkl').read_bytes()
    assert sha(profile_bytes)==proof.PROFILES
    profiles=pickle.loads(profile_bytes)
    context=native.prepare(*profiles,m,n,F(width),mode)
    intervals=context[3]
    graph_adapter.layout(mode,intervals)
    selected=native.rows_at(context,profiles[2],m,n,p,q,arg.target)
    system=native.matrix(selected,m,n,p,q,arg.target)
    system=mods['matched_rows'].augment_native(system,mode,m,n,p,q,arg.target)
    system=mods['kernel_count_rows'].augment_native(system,p,q,m)
    system=mods['lex_counts'].augment(system,m,n,p,q)
    system=mods['raw_rooted'].augment(system,mode,m,n,p,q)
    native_donor=records[arg.key][1][1]
    bounds={}
    group_system=None; prior_a=None
    # Reconstruct the operational A,U ordering (JSON sort order is lexicographic).
    for branch in bank['A_bands']:
        for ul,ur in branch['U_bands']:
            a,b=branch['A'];label=f'A-{a}-{b}-U-{ul}-{ur}'
            rec=bank['branches'][label]
            if prior_a!=a:
                group_system=graph_adapter.augment(system,F(a,bank['D']),m,mode,intervals)
                prior_a=a
            complete=projection.append_global(group_system,decoded_rows(rec['global_rows']))
            proof_file=folder/(label+'.certificate.json.gz')
            if arg.stage=='solve':
                # Any candidate must pass exact pricing. An inadmissible layout
                # of the original donor simply starts discovery from scratch.
                try:upper=base.certify(complete,native_donor)
                except (AssertionError,IndexError):upper=None
                cert=native_donor
                if upper is None or upper>arg.target:cert=base.discover(complete)
                upper=base.certify(complete,cert)
                data=dict(bank_sha=bank_hash,branch=label,upper=str(upper),dual=cert)
                save(proof_file,compressed(data))
            stored=json.loads(gzip.decompress(proof_file.read_bytes()))
            assert stored['bank_sha']==bank_hash and stored['branch']==label
            upper=base.certify(complete,stored['dual'])
            assert upper==F(stored['upper'])
            bounds[label]=dict(upper=str(upper),sha256=sha(proof_file.read_bytes()))
    assert bounds.keys()==bank['branches'].keys()
    passed=all(F(h['upper'])<=arg.target for h in bounds.values())
    worst=max((F(h['upper']) for h in bounds.values()),default=None)
    summary=dict(bank_sha=bank_hash,verified_branches=bounds,all_branches_at_target=passed,
                 worst_conditional=None if worst is None else str(worst),
                 signed_rectangle_bound=str(max(arg.target,worst) if worst is not None else arg.target))
    save(folder/(arg.stage+'-summary.json'),encode(summary))
    print('Repriced branches',len(bounds),'complete target cover:',passed)
    if arg.require_cover and not passed:raise ValueError('At least one conditional branch remains above target')


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('stage',choices=('bank','solve','replay'));ap.add_argument('--work',type=Path,required=True)
    ap.add_argument('--key',required=True);ap.add_argument('--target',type=F,default=TARGET)
    ap.add_argument('--m-bounds',type=int,nargs=2);ap.add_argument('--p-bounds',type=F,nargs=2)
    ap.add_argument('--parts',type=int,default=4);ap.add_argument('--u-parts',type=int,default=2)
    ap.add_argument('--weights',type=Path);ap.add_argument('--output',type=Path)
    ap.add_argument('--require-cover',action='store_true')
    arg=ap.parse_args()
    if min(arg.parts,arg.u_parts)<1 or arg.weights and arg.stage!='bank' or arg.require_cover and arg.stage=='bank':
        ap.error('Invalid subdivision, weight input or coverage check for this stage')
    run(arg)
