"""Bound discovery effort per extreme box and try the permitted mode-36 backup.

Every numerical price, including those from a time-limited HiGHS solve, is
verified on the full pinned native matrix. A time limit alone is never a pass.
"""
import argparse,os,runpy,sys
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
import run as R


def main():
    ap=argparse.ArgumentParser(add_help=False);ap.add_argument('--work',type=Path,required=True)
    a,_=ap.parse_known_args()
    for name in ('OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS','OPENBLAS_NUM_THREADS'):os.environ[name]='1'
    ex=R.state.proof.verified_experiments(a.work)
    sys.path[:0]=[str(R.WINGS),str(R.FAR),str(ex)];sys.dont_write_bytecode=True
    import model as m,native_simplex
    import r26_conditional_verify as base
    from warm_lp import WarmLP
    from scipy.optimize._highspy._core import HighsModelStatus
    import numpy as np
    old_params=m.parameters
    def params(leaf):
        if leaf['key']=='8700/8725/55/64/7/8':
            return 36,'1/250'
        return old_params(leaf)
    class TimedLP(WarmLP):
        def solve(self,objective):
            h=self.highs;h.setOptionValue('time_limit',45.0);h.setOptionValue('simplex_iteration_limit',45000)
            h.changeColsCost(len(self.k),self.k,np.asarray(objective,dtype=float))
            h.run();status=h.getModelStatus();sol=h.getSolution()
            if status!=HighsModelStatus.kOptimal:
                R.state.proof.log('Discovery termination status',str(status),'dual valid',sol.dual_valid)
            if not sol.dual_valid:return SimpleNamespace(success=False,status=2,message=str(status))
            return SimpleNamespace(success=True,status=0,x=np.asarray(sol.col_value),
                       ineqlin=SimpleNamespace(marginals=np.asarray(sol.row_dual[:self.nineq])))
    def conservative(system):
        return [[] for _ in range(len(system[2])+3)]
    with patch.object(m,'parameters',params),patch.object(native_simplex,'WarmLP',TimedLP),patch.object(base,'discover',conservative):
        runpy.run_path(str(R.HERE/'fast.py'),run_name='__main__')

if __name__=='__main__':main()
