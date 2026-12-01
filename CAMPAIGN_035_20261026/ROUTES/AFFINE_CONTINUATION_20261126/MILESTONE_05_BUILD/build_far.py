"""Extract only the two completed 201/320 far-region proof selections."""
from collections import Counter
from fractions import Fraction as F
import gzip
from hashlib import sha256
import json
from pathlib import Path

ROOT=Path(__file__).resolve().parent
ROUTE=ROOT.parent
OUT=ROOT/"far_bands"
MIDDLE=ROUTE/"far/middle_third";FAR=ROUTE/"far/third"
PREV_M=MIDDLE.parent/"middle_stronger";PREV_F=FAR.parent/"stronger"
T=F(201,320)
RECORDS={"middle":"994a187185e72447239be86349eb8d98bb0e6f43f31a92418ed038f4eb3b9d79",
         "far":"30b36b630d31d87d88c8ecb33b7f3fb4919ce73795e9cc5863c6d1d885c9b8f5"}
ARCH={"middle":("r29_signed_middle_wing","d811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d"),
      "far":("r28_signed_dense_wing","41a68f130c13673ac488775e3afd2867871bbdea47b3f72309facddcce576386")}
SOURCES={
    "matched_rows":"matched/matched_rows.py",
    **{name:"wings/stronger/rich/"+name+".py" for name in ("count_rows","lex_rows","density_rows","tail_rows","raw_rows","budget_rows")},
    "kernel_covariance":"far/third/kernel_covariance.py","oriented_rows":"far/middle_third/oriented_rows.py",
}


def digest(x):return sha256(x).hexdigest()


def pinned(path,expected):
    x=path.read_bytes();assert digest(x)==expected,path
    return x


def loads_pinned(path,expected):
    return json.loads(pinned(path,expected))


def upper(l,r,p,q):
    m,n=F(l,10000),F(r,10000)
    opts={"thin":F(313,500)+(q-F(1,2))/4,"paid":F(17,16)-(m+p)/4}
    if n<=F(139,150) or m>=F(118,125):opts["refund"]=F(27,32)-(m+p)/8
    typ=min(opts,key=opts.get)
    return typ,max(F(5,8),opts[typ])


def main():
    assert __debug__
    parts=[];duals=[];part_ids={};dual_ids={}
    def intern(blob):
        mat=json.loads(gzip.decompress(blob))
        ids=[]
        for row in mat:
            k=tuple((i,z) for i,z in row)
            if k not in part_ids:part_ids[k]=len(parts);parts.append(row)
            ids.append(part_ids[k])
        k=tuple(ids)
        if k not in dual_ids:dual_ids[k]=len(duals);duals.append(ids)
        return dual_ids[k]
    middle=loads_pinned(MIDDLE/"verified.json",RECORDS["middle"])
    far=loads_pinned(FAR/"verified.json",RECORDS["far"])
    assert middle["complete"] and far["complete"] and F(middle["identity"]["target"])==F(far["target"])==T
    previous_m=loads_pinned(PREV_M/"verified-complete.json",middle["identity"]["previous"])["leaves"]
    previous_f=loads_pinned(PREV_F/"verified.json",far["previous_summary"])
    extras=previous_f["repairs_sha256"]
    old_cert=lambda name:pinned(PREV_F/"repairs"/name,extras[name])
    records={"middle":[],"far":[]}
    def add(band,k,l,r,p,q,kind,ub,blob=None,mode=None,width=None):
        assert type(l) is int and type(r) is int and l<r and F(1,2)<=F(p)<F(q)<=1 and F(ub)<=T
        row={"key":k,"box":[l,r,str(F(p)),str(F(q))],"method":kind,"upper":str(F(ub))}
        if mode is not None:row.update(mode=mode,width=str(F(width)))
        if blob is not None:row["dual"]=intern(blob)
        records[band].append(row)
    for h in middle["leaves"]:
        raw=loads_pinned(MIDDLE/"receipts"/h["receipt"],h["receipt_sha256"])
        assert all(h[k]==v for k,v in raw.items())
        l,r,p,q=h["l"],h["r"],h["p"],h["q"];k=h["key"];ub=h["upper"];method=h["method"]
        mode=width=blob=None
        if method=="previous":
            w=previous_m[h["source_index"]]
            assert (w["key"],w["l"],w["r"],F(w["p"]),F(w["q"]))==(k,l,r,F(p),F(q))
            if w["kind"] in ("thin","paid"):kind=w["kind"]
            elif w["kind"]=="native":kind="archive"
            else:
                kind="paid-dual" if w["kind"]=="fresh" else {"thin-paid":"thin-paid","matched-optimized":"matched"}[w.get("model","thin-paid")]
                blob=pinned(PREV_M/("fine" if w["fine"] else "")/w["dual"],w["sha256"])
            assert h["previous_kind"]=={"archive":"native","paid-dual":"paid"}.get(kind,kind)
        elif method=="custom":
            kind=h["model"];mode=h["mode"];width=h["width"]
            blob=pinned(MIDDLE/"duals"/h["dual"],h["dual_sha256"])
        else:assert method in ("thin","paid");kind=method
        add("middle",k,l,r,p,q,kind,ub,blob,mode,width)

    baseline=loads_pinned(FAR/"baseline.json",far["baseline_sha"])
    assert baseline["counts"]=={"analytic":212,"native":46,"pending":54} and len(baseline['receipt_digests'])==312
    def far_analytic(k,l,r,p,q):
        kind,val=upper(l,r,p,q);assert val<=T
        add("far",k,l,r,p,q,kind,val)
    for file,sha in sorted(baseline["receipt_digests"].items()):
        row=loads_pinned(FAR/"receipts"/file,sha)
        k=row["source"];l,r=row["l"],row["r"];p,q,a,b=map(F,(row["p"],row["q"],row["a"],row["b"]))
        if a>=b:
            assert row["status"]=="analytic";far_analytic(k,l,r,p,q);continue
        assert p<=a<b<=q
        if p<a:far_analytic(k,l,r,p,a)
        if b<q:far_analytic(k,l,r,b,q)
        if row["status"]=="native":
            lo,hi=F(row["lo"]),F(row["hi"]);assert p<=lo<=a<b<=hi<=q
            kind,blob=("archive",None) if row["dual"]=="main" else ("native",old_cert(row["dual"]))
            add("far",k,l,r,lo,hi,kind,row["upper"],blob)
        else:assert row["status"]=="pending"
    assert len(set(far["repaired_ids"]))==len(far["repaired_ids"])==74
    for tag in far["repaired_ids"]:
        row=json.loads((FAR/"lex_search"/(tag+".json")).read_bytes())
        assert row["state"]=="accepted" and row["inputs"]==far["search_id"]
        k,l,r,p,q=row["key"],row["l"],row["r"],row["p"],row["q"]
        check=digest((json.dumps([k,l,r,str(F(p)),str(F(q))],sort_keys=True,separators=(",",":"))+"\n").encode())
        assert check[:24]==tag
        kind={"native":"native","augmented":"far-lex"}[row["system"]]
        if "bank" in row:
            if row["bank"]=="main":
                blob=None
                assert kind=="native"
                kind="archive"
            else:blob=old_cert(row["bank"])
        else:
            h=row['candidate_digest'];blob=pinned(FAR/"duals"/(h+".json.gz"),h)
        add("far",k,l,r,p,q,kind,row["upper"],blob)
    assert len(records["middle"])==396 and len(records["far"])==370
    assert max(F(h["upper"]) for h in records["middle"])==F(middle["max_upper"])
    assert max(F(h["upper"]) for h in records["far"] if h["method"] not in ("paid","thin","refund"))==F(far["max_numeric"])
    source_shas={**middle["identity"]["additions"],**json.loads((MIDDLE/"extended-inputs.json").read_bytes()),
                 "oriented_rows":"b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57"}
    assert set(source_shas)==set(SOURCES)
    (OUT/"rows").mkdir(exist_ok=True,parents=True)
    for name,rel in SOURCES.items():
        (OUT/"rows"/(name+".py")).write_bytes(pinned(ROUTE/rel,source_shas[name]))
    counts={band:dict(Counter(x["method"] for x in leaves)) for band,leaves in records.items()}
    packet={"version":1,"pin":middle["identity"]["pin"],"target":str(T),"archives":ARCH,"rows":source_shas,
            "upstream":RECORDS,"leaves":records,"duals":duals,"parts":parts,"counts":counts}
    data=gzip.compress(json.dumps(packet,sort_keys=True,separators=(",",":")).encode(),compresslevel=9,mtime=0)
    (OUT/"certificates.json.gz").write_bytes(data)
    bounds={band:[str(max(F(h["upper"]) for h in cells)),
                  str(max(F(h["upper"]) for h in cells if h["method"] not in ("thin","paid","refund")))]
            for band,cells in records.items()}
    outputs={f.relative_to(OUT).as_posix():{"bytes":f.stat().st_size,"sha256":digest(f.read_bytes())}
             for f in sorted(OUT.rglob("*")) if f.is_file() and f.suffix in (".py",".gz")}
    manifest=dict(component="far_bands",public_entry="verify(experiments, profiles)",source_commit=packet["pin"],
                  target=packet["target"],middle_domain=["89/100","114/125"],far_numeric_domain=["114/125","19/20"],
                  analytic_tail=["19/20","1"],source_verification_sha256=RECORDS,source_native_archives=ARCH,
                  counts=counts,bounds=bounds,files=outputs)
    (OUT/"MANIFEST.json").write_text(json.dumps(manifest,indent=2,sort_keys=True)+"\n")
    print("bytes",len(data),"SHA",digest(data),"duals",len(duals),"parts",len(parts),"counts",counts)


if __name__=="__main__":main()
