"""Pinned inputs and exact native moment systems for the 1571/2500 far wing."""
from fractions import Fraction as F
from functools import lru_cache
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import pickle
import subprocess
import sys
import tempfile

HERE = Path(__file__).resolve().parent
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
SOURCE = "research_checkpoints/levine_v2/affine_20261119"
MANIFEST = "109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
ARCHIVE = "41a68f130c13673ac488775e3afd2867871bbdea47b3f72309facddcce576386"
PROFILE = "912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"
TARGET = F(1571,2500)
SPARSE = F(313,500)
LEFT, PREVIOUS_END, RIGHT = 9120,9440,9456


def digest(data):
    return sha256(data).hexdigest()


def content(obj):
    return json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()+b"\n"


def write_json(path, obj):
    path.parent.mkdir(exist_ok=True)
    with tempfile.NamedTemporaryFile(dir=path.parent, delete=False) as f:
        f.write(content(obj))
        f.flush()
        os.fsync(f.fileno())
    os.replace(f.name,path)


def get_inputs(directory, cache=None):
    global refined, base, geometry, profile, saved
    assert __debug__
    repo = subprocess.check_output(["git","rev-parse","--show-toplevel"],cwd=HERE,text=True).strip()
    with tempfile.TemporaryFile() as tar:
        subprocess.run(["git","archive",PIN,SOURCE],cwd=repo,stdout=tar,check=True)
        tar.seek(0)
        subprocess.run(["tar","-xf","-","-C",directory],stdin=tar,check=True)
    root=Path(directory)/SOURCE
    manifest=(root/"SHA256SUMS.json").read_bytes()
    assert digest(manifest)==MANIFEST
    for name,expected in json.loads(manifest).items():
        assert digest((root/name).read_bytes())==expected,name
    ex=root/"sources_by_packet/Levine_affine_upper_bound_v1/experiments"
    sys.path.insert(0,str(ex))
    sys.dont_write_bytecode=True
    for key in ("OPENBLAS_NUM_THREADS","VECLIB_MAXIMUM_THREADS","OMP_NUM_THREADS"):
        os.environ[key]="1"
    import r26_refined_dense as refined
    import r26_conditional_verify as base
    import r26_high_moments as geometry
    raw=(ex/"r28_signed_dense_wing.json.gz").read_bytes()
    assert digest(raw)==ARCHIVE
    saved=json.loads(gzip.decompress(raw))
    assert len(saved)==276
    if cache is not None and Path(cache).exists():
        data=Path(cache).read_bytes()
        assert digest(data)==PROFILE
        profile=pickle.loads(data)
    else:
        raw,marks=base.global_lp.setup()
        profile=(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),refined.asymmetric.profiles())


def rect_key(l,r,p,q):
    return "/".join(map(str,(l,r,p,q)))


def plan():
    old={key:geometry.rectangle(key) for key in saved}
    geometry.check_cover(list(old.values()),TARGET,LEFT,PREVIOUS_END)
    rows=[(key,*params) for key,params in old.items()]
    for key,(l,r,p,q) in old.items():
        if r==PREVIOUS_END:
            rows.append((key,PREVIOUS_END,RIGHT,p,q))
    geometry.check_cover([(l,r,p,q) for _,l,r,p,q in rows],TARGET,LEFT,RIGHT)
    return sorted(rows,key=lambda item:item[1:])


def cuts(l,p,q):
    lower=F(1,2)+4*(TARGET-SPARSE)
    upper=F(17,4)-F(l,10000)-4*TARGET
    return max(lower,p),min(upper,q)


@lru_cache(maxsize=3)
def context(l,r,mode,width):
    m,n=F(l,10000),F(r,10000)
    return refined.prepare(*profile,m,n,width,mode)


def matrix(source,l,r,p,q):
    (mode,width),node=saved[source]
    assert node[0]=="dual" and mode in (25,36)
    m,n=F(l,10000),F(r,10000)
    ctx=context(l,r,mode,F(width))
    return refined.matrix(refined.rows_at(ctx,profile[2],m,n,p,q,TARGET),m,n,p,q,TARGET)


def old_bound(source,mat):
    return base.certify(mat,saved[source][1][1])


def inputs_id():
    return dict(pin=PIN,manifest=MANIFEST,archive=ARCHIVE,profiles=PROFILE,target=str(TARGET),
                model_sha256=digest(Path(__file__).read_bytes()))
