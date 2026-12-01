"""Single-worker exact-price pilot for native and projected Fano comparisons at S=201/320."""
import argparse
import gzip
import hashlib
import json
import pickle
import sys
from fractions import Fraction as F
from math import floor
from pathlib import Path

import numpy as np

import projection


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("experiments",type=Path)
    ap.add_argument("native_cache",type=Path,nargs="?")
    ap.add_argument("--fixed-cache",type=Path)
    ap.add_argument("--parts",type=int,default=4)
    ap.add_argument("--oracle",type=int,default=0)
    ap.add_argument("--u-parts",type=int,default=1)
    ap.add_argument("--target",type=F,default=F(201,320))
    ap.add_argument("--graph-mode",type=int,choices=(28,29,30,31))
    ap.add_argument("--planted",action="store_true")
    ap.add_argument("--key",default="8659/8662/33/64/133/256")
    ap.add_argument("--replay",action="store_true")
    ap.add_argument("--require-cover",action="store_true")
    args=ap.parse_args()
    assert args.parts>0 and args.u_parts>0 and args.oracle>=0
    root=Path(__file__).resolve().parent
    sys.path[:0] = [str(args.experiments),str(root.parent),str(root.parent.parent/"matched")]
    import r26_refined_dense as native
    import r26_conditional_verify as base
    import r26_high_moments as geom
    import r27_dense_sparse_transfer as transfer
    import r27_sparse_marked_line as marked
    import r29_flat_fixed_difference as fixed
    import r29_maximum_line_hyperplanes as line
    import kernel_count_rows as kernel
    import lex_counts

    if args.native_cache:
        cache=args.native_cache.read_bytes()
        assert hashlib.sha256(cache).hexdigest()=="912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"
        profiles=pickle.loads(cache)
    else:
        raw,marks=base.global_lp.setup()
        profiles=(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),
                  native.asymmetric.profiles())
    if args.fixed_cache and not args.replay:
        fixed_source=pickle.loads(args.fixed_cache.read_bytes())
    else:
        fixed_source=fixed.Profiles(source=marked.Profiles())
    target=args.target
    assert target>=F(5,8)
    key=args.key
    archive=(args.experiments/"r31_signed_upper_wing.json.gz").read_bytes()
    assert hashlib.sha256(archive).hexdigest()=="65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0"
    (detail,width),_=json.loads(gzip.decompress(archive))[key]
    if args.graph_mode:
        detail=args.graph_mode
    l,r,p,q=geom.rectangle(key)
    m,n=F(l,10000),F(r,10000)
    ctx=native.prepare(*profiles,m,n,F(width),detail)
    sel=native.rows_at(ctx,profiles[2],m,n,p,q,target)
    src=native.matrix(sel,m,n,p,q,target)
    paid=base.local_row([(k,min(k*x+(4-k)*(1-x)/2-F(5,2) for x in (m,n))) for k in range(5)]
                        +[(15+k,-1) for k in range(5)])
    blocks=[np.vstack((block,np.pad(paid,(0,block.shape[1]-20)))) for block in src[2]]
    system=kernel.augment_native((src[0],src[1],blocks,*src[3:]),p,q,m)
    system=lex_counts.augment(system,m,n,p,q)
    suffix=f"-u{args.u_parts}-oracle{args.oracle}" if args.oracle or args.u_parts!=1 else ""
    if args.graph_mode:
        suffix+=f"-graph{args.graph_mode}"
    if args.planted:
        suffix+="-planted"
    if key!="8659/8662/33/64/133/256":
        suffix+="-"+key.replace("/","_")
    folder=root/("pilot-"+str(target).replace("/","_")+"-"+str(args.parts)+suffix)
    folder.mkdir(exist_ok=True)
    seen=[]
    def test(label,cuts,src=None,proposal=None):
        cuts=sorted(set(cuts))
        src=system if src is None else src
        augmented=projection.append_global(src,cuts)
        file=folder/(label+".dual.json.gz")
        if args.replay:
            cert=json.loads(gzip.decompress(file.read_bytes()))
        else:
            cert=proposal if proposal is not None else base.discover(augmented)
            file.write_bytes(gzip.compress(json.dumps(cert,separators=(",",":")).encode(),mtime=0))
        bound=base.certify(augmented,cert)
        result=dict(label=label,rows=len(cuts),bound=str(bound),dual_sha256=hashlib.sha256(file.read_bytes()).hexdigest(),
                    new_global_multipliers=sum(i>=len(src[0]) for i,w in cert[0]))
        print(result,flush=True)
        seen.append(result)
    test("native",[])
    M,N=int(m*fixed.D),int(n*fixed.D)
    assert F(M,fixed.D)==m and F(N,fixed.D)==n
    wl,v=int(p*fixed.W/2),int(q*fixed.W/2)
    assert F(2*wl,fixed.W)==p and F(2*v,fixed.W)==q
    top=line.maximum_deficit(M,N,v,target)
    assert 0<=top<fixed.D
    old=fixed_source.source.old
    fan=old.fano(M,N)
    edges=[(k*top)//args.parts for k in range(args.parts+1)]
    assert edges[0]==0 and edges[-1]==top
    for a,b in zip(edges,edges[1:]):
        branch_system=system
        if args.graph_mode:
            import graph_rows
            branch_system=graph_rows.augment(system,F(a,fixed.D),m,args.graph_mode)
        high_floor=(max(F(0),F(a,fixed.D)-1-n/2+2*target)
                    if 2*b<=3*M-2*fixed.D else F(0))
        bottom=floor(2*high_floor*fixed.D)
        assert bottom<=b
        outside=old.exterior(M,N,a,b)
        frow,frhs=transfer.comparisons(M,N,a,b,wl,v,fan,outside,high_only=True,target=target)
        if high_floor:
            frow.append([0]*5+[-1]*4+[0]*14)
            frhs.append(-7*F(wl,fixed.W)*high_floor)
        if args.oracle:
            from r29_rooted_fano_deficits import rooted_rows
            rooted_rows(frow,frhs,p,q,F(a,fixed.D))
        u_edges=[bottom+k*(b-bottom)//args.u_parts for k in range(args.u_parts+1)]
        for ul,ur in zip(u_edges,u_edges[1:]):
            params=dict(density=(p,q),coefficient=(m,n),high_pair_floor=F(ul,fixed.D),retain_overlap=True)
            cut7=[projection.archived_row(row,rhs,**params) for row,rhs in zip(frow,frhs)]
            bank=dict(fixed_source.bounds(M,N,a,b,ul,ur))
            simple=fixed_source.source.bounds(M,N,a,b,ul,ur)[17]
            bank.update({(j,F(1),pr):v for (j,pr),v in simple.items()})
            if args.planted:
                import planted
                from r25_flat_trade_verify import TILTS
                bank=planted.unplanted_bank(fan,TILTS,bank,F(b,fixed.D),F(ul,fixed.D))
                cut7.extend(planted.rows(fan,TILTS,p,q,F(b,fixed.D),F(ul,fixed.D)))
            fixed_rows=list(projection.support_rows(bank,**params))
            cuts=list(projection.cancel_opposite_overlaps([*cut7,*fixed_rows]))
            cuts.extend(projection.pair_rows(F(a,fixed.D)))
            label=f"A-{a}-{b}" if not suffix else f"A-{a}-{b}-U-{ul}-{ur}"
            proposal=None
            if args.oracle:
                import oracle
                rows=oracle.inputs(frow,frhs,bank,p,q,m,n,F(a,fixed.D),F(ul,fixed.D),F(ur,fixed.D))
                witness_file=folder/(label+".cuts.json")
                finding=[]
                if args.replay:
                    for weights in json.loads(witness_file.read_text()):
                        cuts.append(oracle.exact(rows,weights,p,q,m,n,F(ul,fixed.D)))
                else:
                    for _ in range(args.oracle):
                        augmented=projection.append_global(branch_system,cuts)
                        point,cert=oracle.native_point(augmented)
                        proposal=cert
                        if base.certify(augmented,cert)<=target:
                            break
                        weights,gap=oracle.separate(rows,point)
                        print(label,"separation",gap,flush=True)
                        if not weights:
                            break
                        cut=oracle.exact(rows,weights,p,q,m,n,F(ul,fixed.D))
                        if cut in cuts:
                            break
                        cuts.append(cut)
                        finding.append(weights)
                        proposal=None
                    witness_file.write_text(json.dumps(finding)+"\n")
            test(label,cuts,branch_system,proposal)
    result=dict(key=key,target=str(target),A_edges=edges,denominator=fixed.D,cases=seen)
    path=folder/"results.json"
    if args.replay:
        assert json.loads(path.read_text())==result
    else:
        path.write_text(json.dumps(result,indent=2)+"\n")
    if args.require_cover:
        assert len(seen)==1+args.parts*args.u_parts
        assert all(F(case["bound"])<=target for case in seen[1:])


if __name__=="__main__":
    main()
