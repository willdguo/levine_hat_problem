"""Small reusable HiGHS model for discovery; exact pricing lives in the native verifier."""
from types import SimpleNamespace
import numpy as np
from scipy.sparse import csr_matrix, vstack
from scipy.optimize._highspy._core import _Highs, HighsLp, MatrixFormat, HighsModelStatus, HighsStatus

class WarmLP:
    def __init__(self, A, rhs, bounds, eq=None, eqrhs=()):
        A=csr_matrix(A)
        self.nineq=A.shape[0]
        n=A.shape[1]
        lo=np.full(A.shape[0],-np.inf);hi=np.asarray(rhs,dtype=float)
        if eq is not None:
            A=vstack((A,csr_matrix(eq)),format='csr')
            er=np.asarray(eqrhs,dtype=float)
            lo=np.r_[lo,er];hi=np.r_[hi,er]
        self.k=np.arange(n,dtype=np.int32)
        self.highs=h=_Highs()
        h.setOptionValue('output_flag',False)
        h.setOptionValue('threads',1)
        h.setOptionValue('solver','simplex')
        model=HighsLp()
        model.num_col_=n;model.num_row_=A.shape[0]
        model.col_cost_=np.zeros(n)
        model.col_lower_=np.array([-np.inf if l is None else l for l,u in bounds],dtype=float)
        model.col_upper_=np.array([np.inf if u is None else u for l,u in bounds],dtype=float)
        model.row_lower_=lo;model.row_upper_=hi
        mm=model.a_matrix_;mm.format_=MatrixFormat.kRowwise
        mm.num_col_=n;mm.num_row_=A.shape[0]
        mm.start_=A.indptr.astype(np.int32);mm.index_=A.indices.astype(np.int32);mm.value_=A.data.astype(float)
        assert h.passModel(model)==HighsStatus.kOk
    def solve(self, objective):
        h=self.highs
        h.changeColsCost(len(self.k),self.k,np.array(objective,dtype=float))
        h.run();st=h.getModelStatus()
        if st!=HighsModelStatus.kOptimal:
            return SimpleNamespace(success=False,status=2 if st==HighsModelStatus.kInfeasible else 3)
        z=h.getSolution()
        return SimpleNamespace(success=True,status=0,x=np.asarray(z.col_value),
                               ineqlin=SimpleNamespace(marginals=np.asarray(z.row_dual[:self.nineq])))
