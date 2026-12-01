"""Proof-only mode-19 replay for the signed bound 157/250 on 19/20 <= M <= 1."""
import argparse
from fractions import Fraction as F
import gzip
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile

DIRECTORY=Path(__file__).resolve().parent
PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT="research_checkpoints/levine_v2/affine_20261119"
MANIFEST_SHA="109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
PACKET_SHA="5c5e082e454b7ff0e18594ca952e33a24c5af333667988ae1ad1396214e8ee2e"
TARGET=F(157,250)
LEFT,RIGHT=9500,9520
M,N=F(LEFT,10000),F(RIGHT,10000)
WIDTH=F(1,250)


def pin(path,h):
    data=Path(path).read_bytes()
    if sha256(data).hexdigest()!=h:raise ValueError(f"Unexpected digest at {path}")
    return data


def build_model(experiments,profiles):
    if not __debug__:raise RuntimeError("Enable Python assertions.")
    experiments=Path(experiments).resolve()
    sys.path.insert(0,str(experiments))
    import numpy as np
    import r26_conditional_verify as base
    import r26_refined_dense as native
    import r27_dense_highwing as wing
    assert len(profiles)==5 and wing.START==M and wing.END==F(239,250)
    assert wing.START<=M<N<=wing.END
    assert wing.verify()==F(63,100)
    # Mode 19 uses the separate endpoint-verified supports and one fixed
    # coordinate bin width. All retained inequalities are rebuilt at TARGET.
    ctx=native.prepare(*profiles,M,N,WIDTH,19)
    def matrix(p,q):
        assert F(1,2)<=p<q<=1
        parts=native.rows_at(ctx,profiles[2],M,N,p,q,TARGET)
        g,b,blocks,*rest=native.matrix(parts,M,N,p,q,TARGET)
        local=[]
        for block in blocks:
            row=np.zeros(block.shape[1],dtype=block.dtype)
            for k in range(5):
                row[k]=base.lower_integer(min(8*(1-z/2)-5+k*(3*z/2-1) for z in (M,N)))
                row[5+k]=base.lower_integer(-F(8,3))
                row[10+k]=base.lower_integer(F(-2))
                row[15+k]=base.lower_integer(F(-1))
            local.append(np.vstack((block,row)))
        return (g,b,local,*rest)
    return base,matrix


def verify(experiments,profiles):
    packet=json.loads(gzip.decompress(pin(DIRECTORY/'certificates.json.gz',PACKET_SHA)))
    assert packet['pin']==PIN and F(packet['target'])==TARGET and packet['mode']==19
    assert packet['grid']==[LEFT,RIGHT,10000] and F(packet['width'])==WIDTH
    base,make=build_model(experiments,profiles)
    cells=sorted(packet['cells'],key=lambda x:(F(x['p']),F(x['q'])))
    cur=F(1,2);worst=F(0)
    for item in cells:
        p,q=F(item['p']),F(item['q'])
        assert p==cur
        ub=base.certify(make(p,q),item['dual'])
        assert ub==F(item['upper'])<=TARGET
        cur=q;worst=max(worst,ub)
    # Ordinary published paid upper for every density at or above cur.
    assert F(17,16)-(M+cur)/4<=TARGET
    assert M>=F(118,125) and F(5,8)+(1-N)/16==TARGET
    return dict(pin=PIN,target=str(TARGET),mode=19,domain=["19/20","1"],
                numerical_coefficients=["19/20","119/125"],numerical_density=["1/2",str(cur)],
                cells=len(cells),largest_numeric=str(worst),support_domain=["19/20","239/250"])


def main():
    ap=argparse.ArgumentParser();ap.add_argument('--repo',type=Path,default=Path.cwd());args=ap.parse_args()
    if not __debug__:raise RuntimeError("Enable Python assertions.")
    for name in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS'):os.environ[name]='1'
    sys.dont_write_bytecode=True
    with tempfile.TemporaryDirectory(prefix='levine-mode19-clean-') as temp:
        with tempfile.TemporaryFile() as stream:
            subprocess.run(['git','-C',str(args.repo),'archive',PIN,CHECKPOINT],stdout=stream,check=True)
            stream.seek(0)
            with tarfile.open(fileobj=stream) as f:f.extractall(temp,filter='data')
        src=Path(temp)/CHECKPOINT
        manifest=json.loads(pin(src/'SHA256SUMS.json',MANIFEST_SHA));assert len(manifest)==357
        for name,h in manifest.items():pin(src/name,h)
        ex=src/'sources_by_packet/Levine_affine_upper_bound_v1/experiments';sys.path.insert(0,str(ex))
        import r26_conditional_verify as base
        import r26_dense_asymmetric as asymmetric
        profiles=(*base.global_lp.setup(),base.outer.profiles(),base.conditional.profiles(extended=True),asymmetric.profiles())
        print(json.dumps(verify(ex,profiles),sort_keys=True),flush=True)
if __name__=='__main__':main()
