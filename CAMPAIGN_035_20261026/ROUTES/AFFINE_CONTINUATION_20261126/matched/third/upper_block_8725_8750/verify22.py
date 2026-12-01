"""Run canonical fresh proof pricing and try a standard-grid alternate for finer duals."""
import argparse,gzip,json,os,runpy,sys
from pathlib import Path
from unittest.mock import patch
import run as block

HERE=Path(__file__).resolve().parent


def main():
    ap=argparse.ArgumentParser(add_help=False);ap.add_argument('--work',type=Path,required=True)
    opt,_=ap.parse_known_args()
    assert sys.argv[1]=='verify'
    for key in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):os.environ[key]='1'
    ex=block.state.proof.verified_experiments(opt.work)
    sys.path[:0]=[str(ex),str(block.FAR)];sys.dont_write_bytecode=True
    import native_simplex
    from scipy.sparse import block_diag,csr_matrix
    native_simplex.block_diag=lambda mats,**kw:block_diag([csr_matrix(v) for v in mats],**kw)
    original=block.rational_prices.price
    alt=HERE/'standard-alternatives';alt.mkdir(exist_ok=True)
    cache={}
    def verify(base,mat,cert,bits):
        actual=original(base,mat,cert,bits)
        if bits==22 or actual>block.T:return actual
        candidate,c,stats=native_simplex.discover(mat,cache)
        assert base.certify(mat,c)==candidate
        if candidate<=block.T:
            old=gzip.compress(block.state.proof.jsonbytes(cert),mtime=0);oldsha=block.state.proof.sha(old)
            blob=gzip.compress(block.state.proof.jsonbytes(c),mtime=0);sha=block.state.proof.sha(blob)
            target=HERE/'duals'/(sha+'.json.gz')
            if not target.exists():block.state.proof.atomic(target,blob)
            assert base.certify(mat,json.loads(gzip.decompress(target.read_bytes())))==candidate
            meta=dict(old=oldsha,old_upper=str(actual),upper=str(candidate),dual_sha=sha,bits=22,stats=stats)
            block.state.proof.atomic(alt/(oldsha+'.json'),block.state.proof.jsonbytes(meta))
            block.state.proof.log('Standard-grid alternative passed',oldsha,candidate,sha)
        return actual
    with patch.object(block.rational_prices,'price',verify):
        runpy.run_path(str(HERE/'run.py'),run_name='__main__')


if __name__=='__main__':main()
