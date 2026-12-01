"""Proof-only exact far-band replay for signed Levine score 201/320."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import sys

DIRECTORY = Path(__file__).resolve().parent
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
TARGET = F(201,320)
CERTIFICATE_SHA256 = "4a3ddd766b35607994fc4ecf8e677b2ee46e27bd8192a14d7f5ae3b9d44766ad"
ARCHIVES = {
    "middle": ("r29_signed_middle_wing","d811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d",182),
    "far": ("r28_signed_dense_wing","41a68f130c13673ac488775e3afd2867871bbdea47b3f72309facddcce576386",276),
}
COUNTS = {
    "middle": {"extended":159,"paid":84,"thin":10,"enhanced":72,"matched":2,"oriented":54,
               "thin-paid":3,"archive":10,"paid-dual":2},
    "far": {"paid":213,"archive":42,"refund":18,"thin":19,"native":6,"far-lex":72},
}
ANALYTIC = {"thin","paid","refund"}


def pinned(path, expected):
    data = path.read_bytes()
    if sha256(data).hexdigest() != expected:
        raise ValueError(f"SHA-256 mismatch in {path.name}")
    return data


def helpers(hashes):
    modules = {}
    names = {"matched_rows","count_rows","lex_rows","density_rows","tail_rows","raw_rows","budget_rows",
             "kernel_covariance","oriented_rows"}
    assert set(hashes) == names
    for name,digest in hashes.items():
        filename = DIRECTORY/"rows"/(name+".py")
        pinned(filename,digest)
        spec = importlib.util.spec_from_file_location("packed_far_"+name,filename)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        modules[name] = module
    return modules


def analytic(kind,l,r,p,q):
    m,n = F(l,10000),F(r,10000)
    if kind == "thin":
        cap = F(313,500)+(q-F(1,2))/4
    elif kind == "paid":
        cap = F(17,16)-(m+p)/4
    else:
        assert kind == "refund" and (F(114,125) <= m <= n <= F(139,150) or F(118,125) <= m <= n <= 1)
        cap = F(27,32)-(m+p)/8
    return max(F(5,8),cap)


def _shape(system):
    g,_,blocks,_,(cross,limits),_ = system
    assert len(cross)==len(blocks)
    return len(g), tuple(map(len,blocks)), len(limits)


def _used(cert,lo,hi):
    def priced(rows,start,stop):
        return any(start<=index<stop and weight>0 for index,weight in rows)
    return (priced(cert[0],lo[0],hi[0]) or priced(cert[-1],lo[2],hi[2]) or
            any(priced(c,a,b) for c,a,b in zip(cert[2:-1],lo[1],hi[1])))


def verify(experiments, profiles, *, progress=None):
    if not __debug__:
        raise RuntimeError("The exact verifier requires assertions enabled.")
    if len(profiles) != 5:raise ValueError("Pass the five reconstructed native profiles.")
    exp=Path(experiments).resolve()
    sys.path.insert(0,str(exp))
    try:
        import r26_adaptive_dense as native
        import r26_conditional_verify as base
        import numpy as np
        assert base.MULTIPLIER==2**22 and base.COEFFICIENT==2**25
        for mod in (native,base):
            assert Path(mod.__file__).read_bytes()==(exp/(mod.__name__+".py")).read_bytes()
        doc=json.loads(gzip.decompress(pinned(DIRECTORY/"certificates.json.gz",CERTIFICATE_SHA256)))
        assert doc["version"]==1 and doc["pin"]==PIN and F(doc["target"])==TARGET
        mods=helpers(doc["rows"])
        arcs={}
        for band,(name,h,count) in ARCHIVES.items():
            assert doc["archives"][band]==[name,h]
            arcs[band]=json.loads(gzip.decompress(pinned(exp/(name+".json.gz"),h)))
            assert len(arcs[band])==count
        parts,duals=doc["parts"],doc["duals"]
        assert len(parts)==27747 and len(duals)==370
        assert all(type(j) is int and j>=0 and type(w) is int for part in parts for j,w in part)
        assert all(type(j) is int and 0<=j<len(parts) for d in duals for j in d)
        assert {j for d in duals for j in d}==set(range(len(parts)))
        @lru_cache(maxsize=3)
        def cached(l,r,mode,width):
            return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),mode)
        def numerical(band,h,box,mode,width,cert):
            l,r,p,q=box;m,n=F(l,10000),F(r,10000)
            ctx=cached(l,r,mode,width)
            sel=native.refined.rows_at(ctx,profiles[2],m,n,p,q,TARGET)
            mat=native.refined.matrix(sel,m,n,p,q,TARGET)
            kind=h["method"]
            used=set();shape=_shape(mat)
            def add(family,aug,*args):
                nonlocal mat,shape
                new=aug(mat,*args);dims=_shape(new)
                assert len(shape[1])==len(dims[1])
                if _used(cert,shape,dims):used.add(family)
                mat,shape=new,dims
            def paid_row(sys):
                glob,rhs,blocks,*rest=sys
                load=[(k,min(k*x+(4-k)*(1-x)/2-F(5,2) for x in (m,n))) for k in range(5)]
                load.extend((15+k,F(-1)) for k in range(5))
                line=base.local_row(load)
                return glob,rhs,[np.vstack((b,np.pad(line,(0,b.shape[1]-len(line))))) for b in blocks],*rest
            def thin_row(sys):
                g,b,*rest=sys
                row=np.zeros(g.shape[1],dtype=g.dtype)
                row[20]=base.COEFFICIENT
                for k in range(5):row[k]=base.lower_integer(-F(k,16))
                return np.vstack((g,row)),np.r_[b,base.upper_integer(F(501,1000))],*rest
            if kind not in ("archive","native"):
                if band=="far":
                    assert kind=="far-lex"
                    if mode==25:add("conditional_paid",paid_row)
                    else:add("matched",mods["matched_rows"].augment_native,mode,m,n,p,q,TARGET)
                    add("lex",mods["lex_rows"].augment,m,n,p,q)
                else:
                    assert kind in ("paid-dual","thin-paid","matched","enhanced","extended","oriented")
                    add("conditional_paid",paid_row)
                    if kind!="paid-dual":add("linear_thinning",thin_row)
                    if kind=="matched" or kind in ("enhanced","extended","oriented") and mode==36:
                        add("matched",mods["matched_rows"].augment_native,mode,m,n,p,q,TARGET)
                    if kind in ("enhanced","extended","oriented"):
                        add("kernel_count",mods["count_rows"].augment_native,p,q,m)
                        add("lex",mods["lex_rows"].augment,m,n,p,q)
                        add("density_moments",mods["density_rows"].augment,m,n,p,q,mods["lex_rows"])
                    if kind in ("extended","oriented"):
                        add("marked_tail",mods["tail_rows"].augment,m,n,p,q,mods["lex_rows"])
                        add("raw_marks",mods["raw_rows"].augment,mode,m,n,p,q,mods["lex_rows"],mods["density_rows"])
                        add("common_budget",mods["budget_rows"].augment,ctx[3],m,n,TARGET)
                        add("kernel_covariance",mods["kernel_covariance"].augment,ctx[3],m,n,p,q,TARGET)
                    if kind=="oriented":
                        add("oriented_joint",mods["oriented_rows"].augment,mode,m,n,p,q,mods["count_rows"],
                            mods["lex_rows"],mods["density_rows"],mods["tail_rows"])
            return base.certify(mat,cert),used

        result={};all_ids=set()
        for band,(L,R) in (("middle",(8900,9120)),("far",(9120,9500))):
            leaves=doc["leaves"][band]
            methods=Counter(h["method"] for h in leaves)
            assert methods==COUNTS[band] and methods==doc["counts"][band]
            work=[]
            for h in leaves:
                kind=h["method"];k=h["key"];l,r,p,q=h["box"]
                p,q=F(p),F(q)
                assert L<=l<r<=R and type(l) is int and type(r) is int and F(1,2)<=p<q<=1
                a,b,pl,pr=native.cover.rectangle(k);assert k in arcs[band] and pl<=p<q<=pr
                if band=="far" and l>=9440:
                    assert b==9440 and 9440<=l<r<=9500
                else:assert a<=l<r<=b
                (om,ow),node=arcs[band][k];mode=h.get("mode",om);width=F(h.get("width",ow))
                assert node[0]=="dual" and mode in (25,36)
                assert mode==om and width==F(ow) or band=="middle" and mode==36 and width==F(1,250)
                if kind in ANALYTIC or kind=="archive":assert "dual" not in h
                else:
                    idx=h["dual"];assert type(idx) is int and 0<=idx<len(duals);all_ids.add(idx)
                assert F(h["upper"])<=TARGET
                work.append((h,(l,r,p,q),mode,width))
            native.cover.check_cover([item[1] for item in work],TARGET,L,R,allow_overlaps=True)
            worst=None;worst_numeric=None;usage=Counter()
            for i,(h,box,mode,width) in enumerate(sorted(work,key=lambda s:(s[0]["method"] not in ANALYTIC,
                                                   s[1][:2],s[2],s[3],s[1][2:])),1):
                kind=h["method"]
                if kind in ANALYTIC:
                    upper=analytic(kind,*box)
                else:
                    cert=(arcs[band][h["key"]][1][1] if kind=="archive" else [parts[j] for j in duals[h["dual"]]])
                    upper,used=numerical(band,h,box,mode,width,cert)
                    usage.update(used)
                    worst_numeric=upper if worst_numeric is None else max(worst_numeric,upper)
                assert upper==F(h["upper"])<=TARGET,(band,h["key"],box,kind,upper,h["upper"])
                worst=upper if worst is None else max(worst,upper)
                if progress and (i%25==0 or i==len(work)):progress(band,i,len(work))
            result[band]=dict(rows=len(work),numeric=sum(n for k,n in methods.items() if k not in ANALYTIC),
                              largest_numeric=str(worst_numeric),largest_local=str(worst),method_counts=dict(methods),
                              leaves_using_nonzero_added_price=dict(usage))
        assert all_ids==set(range(len(duals)))
        assert F(5,8)+(1-F(19,20))/16==TARGET
        return dict(pin=PIN,target=str(TARGET),domain=["89/100","1"],analytic_tail="19/20",bands=result)
    finally:
        sys.path.remove(str(exp))
