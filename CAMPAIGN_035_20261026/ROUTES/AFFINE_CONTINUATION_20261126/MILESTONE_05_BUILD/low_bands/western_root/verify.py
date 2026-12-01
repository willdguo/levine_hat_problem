"""Proof-only replay on the closed lower-left part of the western dense wing."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import sys
from unittest.mock import patch


HERE = Path(__file__).resolve().parent
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
T = F(201,320)
PACKET = "bfaf35b931fdc8ac7f93f44271e325114391216a1ddaf489a01cdc24b2bce4e4"
SOURCE_ARCHIVE = "65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0"
EXTRAS = ("joint-oriented","pd-joint","matched-cut","raw-signed","common-window")


def checked(path, expected):
    data = path.read_bytes()
    assert sha256(data).hexdigest() == expected, path
    return data


def load_helpers(items):
    result = {}
    for name, digest in items.items():
        assert name.isidentifier()
        path = HERE / "rows" / (name + ".py")
        checked(path,digest)
        spec = importlib.util.spec_from_file_location("western_root_" + name, path)
        module = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        result[name] = module
    return result


def check_geometry(boxes):
    low, high = F(5,8), F(27,32)
    assert all(8650<=l<r<=8700 and low<=p<q<=high for l,r,p,q in boxes)
    knots = sorted({8650,8700} | {x for l,r,p,q in boxes for x in (l,r)})
    for a,b in zip(knots,knots[1:]):
        end = low
        for p,q in sorted((p,q) for l,r,p,q in boxes if l<=a<b<=r):
            assert p<=end, (a,b,end,p)
            end=max(end,q)
        assert end==high, (a,b,end)


def verify(experiments,profiles):
    if not __debug__:
        raise RuntimeError("The proof checker requires assertions.")
    ex=Path(experiments).resolve(strict=True)
    sys.path.insert(0,str(ex));sys.dont_write_bytecode=True
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    assert len(profiles)==5
    for module in (native,base,native.refined,native.cover):
        assert Path(module.__file__).resolve().parent==ex
    archive=json.loads(gzip.decompress(checked(ex/"r31_signed_upper_wing.json.gz",SOURCE_ARCHIVE)))
    book=json.loads(gzip.decompress(checked(HERE/"certificates.json.gz",PACKET)))
    assert book["pin"]==PIN and F(book["target"])==T
    rows=load_helpers(book["helpers"])
    leaves=book["leaves"]
    boxes=[(h["l"],h["r"],F(h["p"]),F(h["q"])) for h in leaves]
    check_geometry(boxes)

    @lru_cache(maxsize=4)
    def context(l,r,mode,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)

    values=[]; counts=Counter()
    for h,(l,r,p,q) in zip(leaves,boxes):
        m,n=F(l,10000),F(r,10000)
        key=h["key"];mode=h["mode"];width=F(h["width"])
        a,b,s,t=native.cover.rectangle(key)
        assert a<=l<r<=b and s<=p<q<=t
        original_mode,original_width=archive[key][0]
        assert (mode,width)==(original_mode,F(original_width)) or (mode,width)==(36,F(1,250))
        typ=h["method"]
        assert typ=="oriented" or typ in EXTRAS
        ctx=context(l,r,mode,width)
        parts=native.refined.rows_at(ctx,profiles[2],m,n,p,q,T)
        system=native.refined.matrix(parts,m,n,p,q,T)
        mat=rows["matched_rows"]; cnt=rows["count_rows"]; lex=rows["lex_rows"]
        density=rows["density_rows"]; tail=rows["tail_rows"]
        system=rows["rich_core"].rich_system(system,mode,m,n,p,q,base,np,mat,cnt,lex,T)
        system=density.augment(system,m,n,p,q,lex)
        system=tail.augment(system,m,n,p,q,lex)
        system=rows["raw_rows"].augment(system,mode,m,n,p,q,lex,density)
        system=rows["budget_rows"].augment(system,ctx[3],m,n,T)
        system=rows["kernel_pair_charge"].augment(system,mode,m,n,p,q)
        with patch.dict(sys.modules,{"matched_rows":mat}):
            system=rows["unsigned_pay"].augment(system,mode,m,n,p,q,T)
        system=rows["oriented_rows"].augment(system,mode,m,n,p,q,cnt,lex,density)
        if typ in EXTRAS:
            system=rows["joint_oriented_rows"].augment(system,mode,m,n,p,q,cnt,lex,density,tail)
        if typ in EXTRAS[1:]:
            system=rows["pd_kernel"].augment(system,m,n,p,q,cnt)
        if typ in EXTRAS[2:]:
            system=rows["matched_cut_rows"].augment(system,mode,m,n,rows["joint_oriented_rows"])
        if typ in EXTRAS[3:]:
            system=rows["raw_signed_cut"].augment(system,mode,m,n,rows["joint_oriented_rows"])
        if typ=="common-window":
            system=rows["common_score"].augment(system,m,n,T,F(1,10**8),rows["common_local"])
        cert=[book["parts"][i] for i in h["parts"]]
        den=h["denominator"]
        assert isinstance(den,int) and den>0
        with patch.object(base,"MULTIPLIER",den):
            upper=base.certify(system,cert)
        assert upper==F(h["upper"])<=T, (key,upper,h["upper"])
        values.append(upper);counts[typ]+=1
    return dict(pin=PIN,target=str(T),closed_domain=["173/200","87/100","5/8","27/32"],
                max_upper=str(max(values)),leaf_count=len(values),counts=dict(counts))
