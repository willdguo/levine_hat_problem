"""Extract the triangle endpoint corollary from the two complete low-census receipts."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import json
from triangle_structure import check

root=Path(__file__).resolve().parent
receipts={
    "through-four":"6b225036729cea72de444ef88cf4ceb9337eb250c710d70e8e9d4472902e4232",
    "rank-five":"9b494909410d484f306980898495c5c9a9472faaf915d45e7c30c82ffdf3e9f5",
}
q=json.loads((root/"quotients/quotient-receipts.json").read_bytes())
intervals={i:[] for i in range(1,6)}
values=[]
for label,h in receipts.items():
    raw=(root/"classes"/label/"verified.json").read_bytes()
    assert sha256(raw).hexdigest()==h
    receipt=json.loads(raw)
    assert receipt["pin"]==q["pin"] and receipt["target"]=="16/5"
    for name,raw_sha in receipt["shards"].items():
        r,first,last=name.split("-")
        rank=int(r[1:])
        t=json.loads((root/"shards"/name/"receipt.json").read_bytes())
        assert t["pin"]==q["pin"] and t["target"]=="16/5" and t["sha256"]==raw_sha
        assert (t["rank"],t["first"],t["last"])==(rank,int(first),int(last))
        assert sha256((root/"shards"/name/"physical.data").read_bytes()).hexdigest()==raw_sha
        intervals[rank].append((int(first),int(last)))
    values.extend(receipt["values"])
for rank,pairs in intervals.items():
    upto=0
    for first,last in sorted(pairs):
        assert first==upto
        upto=last+1
    assert q["ranks"][rank-1]["orbits"]==upto

L=F(4921,1524); M=F(13,4); T=F(155,48)
survivors=[i for i in values if F(i["value"])>L]
assert Counter((i["source"],i["value"]) for i in survivors)=={("pinned","13/4"):13,("pinned","727/224"):1,("boundary","155/48"):48}
assert max(F(i["value"]) for i in values if i not in survivors)==F(361,112)
assert L-F(361,112)==F(247,42672)
triangles=Counter()
for item in survivors:
    verified=check(item["row"])
    if verified is not None:
        assert verified==F(item["value"])
        triangles[verified]+=1
assert triangles=={M:11,T:48}
delta=M-L
e=3*delta/4
k=F(13,32)*delta
assert T-L==F(1,6096) and 3*(T-L)/4==F(1,8128)<F(13,32)*(M-T)
assert 8*(F(1,2)-2*e)==F(476,127)>M and 2*e<F(1,8)
assert F(1,4)-e-23*k==F(29,762)>0
assert F(1,16)-7*k==F(17,6096)>0
assert F(3,8)+F(13,32)/16<L/8 and L+delta/128==T
print("Ranks 1–5: fourteen old classes plus 48 secondary triangles; next maximum 361/112.")
print("Both original mixed-error estimates, anchor separation and triangle compression constants pass.")
