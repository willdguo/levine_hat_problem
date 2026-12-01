"""Fresh acceptance replay of the dense far-wing cover and all discovered duals."""
import json
from collections import Counter,defaultdict
from datetime import datetime,timezone
from fractions import Fraction as F
from multiprocessing import get_context
from pathlib import Path
import sys
import tempfile

import far_model as model
import repair
import scan


def verify_group(cells):
    methods=Counter()
    bounds=[]
    for cell in cells:
        key,l,r,p,q=cell
        row=scan.read(cell)
        a,b=model.cuts(l,p,q)
        if a>=b:
            assert row["status"] in ("paid","sparse")
            upper=(1-F(l,20000)+F(5,8)+(1-p)/2)/2 if row["status"]=="paid" else model.SPARSE+(q-F(1,2))/4
            assert upper<=model.TARGET
        else:
            if p<a:assert model.SPARSE+(a-F(1,2))/4<=model.TARGET
            if b<q:assert (1-F(l,20000)+F(5,8)+(1-b)/2)/2<=model.TARGET
            if row["status"]=="native":
                lo,hi=F(row["verified_p"]),F(row["verified_q"])
                assert p<=lo<=a<b<=hi<=q
                upper=model.old_bound(key,model.matrix(key,l,r,lo,hi))
                assert upper==F(row["upper"])<=model.TARGET
                bounds.append(upper)
            else:
                assert row["status"]=="pending"
                typed=repair.replay_tree(key,l,r,a,b)
                assert typed and None not in typed
                bounds.extend(F(value) for value in typed)
                methods["repaired_native_leaves"]+=len(typed)
        methods[row["status"]]+=1
    return methods,bounds


def main():
    baseline_data=(model.HERE/"baseline.json").read_bytes()
    baseline=json.loads(baseline_data)
    for name,digest in baseline["receipt_sha256"].items():
        assert model.digest((model.HERE/"receipts"/name).read_bytes())==digest
    repair.run_id=model.digest(model.content(dict(base=model.digest(baseline_data),
                              repair=model.digest(Path(repair.__file__).read_bytes()))))
    with tempfile.TemporaryDirectory(prefix="far-6284-fresh-") as temp:
        model.get_inputs(temp,sys.argv[1] if len(sys.argv)>1 else None)
        cells=model.plan()
        assert len(cells)==len(baseline["receipt_sha256"])
        assert {scan.receipt(cell).name for cell in cells}==set(baseline["receipt_sha256"])
        by_context=defaultdict(list)
        for c in cells:by_context[(c[1],c[2],tuple(model.saved[c[0]][0]))].append(c)
        groups=sorted(by_context.values(),key=lambda batch:-len(batch))
        methods=Counter()
        bounds=[]
        with get_context("fork").Pool(2) as pool:
            for counts,ubs in pool.imap_unordered(verify_group,groups):
                methods.update(counts)
                bounds.extend(ubs)
        assert methods["paid"]+methods["sparse"]+methods["native"]+methods["pending"]==len(cells)
        assert F(5,8)+(1-F(model.RIGHT,10000))/16==model.TARGET
        assert model.SPARSE<model.TARGET and max(bounds)<=model.TARGET
        digests={p.name:model.digest(p.read_bytes()) for p in (model.HERE/"repairs").iterdir() if p.is_file()}
        result=dict(**model.inputs_id(),complete=True,coefficient_range=["114/125","1"],
                    numerical_range=["114/125","591/625"],density_range=["1/2","1"],
                    original_cells=len(model.saved),extension_cells=len(cells)-len(model.saved),
                    paid_rectangles=methods["paid"],sparse_rectangles=methods["sparse"],
                    old_dual_rectangles=methods["native"],repaired_roots=methods["pending"],
                    repaired_leaves=methods["repaired_native_leaves"],largest_native_upper=str(max(bounds)),
                    baseline_sha256=model.digest(baseline_data),repairs_sha256=digests,
                    repair_driver_sha256=model.digest(Path(repair.__file__).read_bytes()),
                    acceptance_driver_sha256=model.digest(Path(__file__).read_bytes()))
        model.write_json(model.HERE/"verified.json",result)
        stamp=datetime.now(timezone.utc).isoformat(timespec="seconds")
        with (model.HERE/"progress.log").open("a") as stream:
            print(f"{stamp} Fresh acceptance complete. {len(bounds)} rational native bounds. "
                  f"Maximum {max(bounds)}; all {len(cells)} rectangles covered.",file=stream)
        print(json.dumps({k:result[k] for k in ("complete","paid_rectangles","old_dual_rectangles",
           "repaired_roots","repaired_leaves","largest_native_upper")}),flush=True)


if __name__=="__main__":main()
