"""Far-wing input, geometry and native matrix builder for S = 201/320."""
from fractions import Fraction as F
import gzip
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
PREV=HERE.parent/"stronger"
sys.path.insert(0,str(PREV))
import far_model as native

TARGET=F(201,320)
LEFT,CUT,RIGHT=9120,9440,9500
native.TARGET=TARGET
HELPER_SHA="353aaafce2c07786331989e5d43db3d9f024f39d99e567e94ab506672269a97b"
PREVIOUS_SHA="5c9fb8672cee3457c193798da7a55abdc94e32f4905af53c1f33718336fdb2db"
extras={}


def identity():
    return dict(pin=native.PIN,manifest=native.MANIFEST,archive=native.ARCHIVE,
                profiles=native.PROFILE,target=str(TARGET),helper=HELPER_SHA,
                previous_summary=PREVIOUS_SHA,model=native.digest(Path(__file__).read_bytes()))


def setup(tmp,cache):
    assert native.digest(Path(native.__file__).read_bytes())==HELPER_SHA
    prior=(PREV/"verified.json").read_bytes()
    assert native.digest(prior)==PREVIOUS_SHA
    inventory=json.loads(prior)["repairs_sha256"]
    for name,checksum in inventory.items():
        path=PREV/"repairs"/name
        assert native.digest(path.read_bytes())==checksum
        if not name.endswith(".dual.json.gz"):continue
        owner=json.loads(path.with_name(name.replace(".dual.json.gz",".json")).read_bytes())
        assert owner["dual"]==name and owner["dual_sha256"]==checksum
        extras.setdefault(owner["source"],{})[name]=json.loads(gzip.decompress(path.read_bytes()))
    native.get_inputs(tmp,cache)


def candidates(key):
    return {"main":native.saved[key][1][1],**extras.get(key,{})}


def geometry():
    rows=[]
    for key in native.saved:
        l,r,p,q=native.geometry.rectangle(key)
        rows.append((key,l,r,p,q))
        if r==CUT:
            for a,b in ((9440,9456),(9456,9478),(9478,9500)):
                rows.append((key,a,b,p,q))
    native.geometry.check_cover([cell[1:] for cell in rows],TARGET,LEFT,RIGHT)
    assert len(rows)==312
    return rows


def cuts(l,r,p,q):
    m,n=F(l,10000),F(r,10000)
    # The second cutoff integrates the quarter-refund inequality. It may only
    # be used where its verified physical local coefficient range contains
    # both endpoints, including every coefficient between them.
    high=F(17,4)-m-4*TARGET
    if n<=F(139,150) or m>=F(118,125):
        high=min(high,F(27,4)-m-8*TARGET)
    return max(p,F(1,2)+4*(TARGET-native.SPARSE)),min(q,high)


def matrix(key,l,r,p,q):
    return native.matrix(key,l,r,p,q)


def receipt(c):
    key,l,r,p,q=c
    label=[key,l,r,str(p),str(q)]
    return HERE/"receipts"/(native.digest(native.content(label))[:25]+".json")
