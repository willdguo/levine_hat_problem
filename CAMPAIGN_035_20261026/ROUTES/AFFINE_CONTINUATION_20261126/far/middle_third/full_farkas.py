"""Fast full dense-LP discovery; call with pinned native modules on sys.path.

discover(system, cache) returns (exact_bound, certificate, diagnostics).
Pass the same dictionary across neighboring rectangles to retain simplex bases.
The exact verifier is the unmodified r26_conditional_verify.certify.
"""
import numpy as np
from scipy.sparse import block_diag, csr_matrix, hstack, vstack
from scipy.optimize._highspy._core import HighsStatus
from warm_lp import WarmLP


def discover(system, cache, target):
    import r26_conditional_verify as base
    g, rhs, blocks, tags = system[:4]
    cross = system[4] if len(system)>4 else None
    auxiliary = system[5] if len(system)>5 else 0

    A = block_diag([g, *blocks], format='csr') / base.COEFFICIENT
    b = np.r_[rhs / base.COEFFICIENT, np.zeros(A.shape[0]-len(rhs))]
    if cross is not None:
        rows, limits = cross
        blank = csr_matrix((len(limits), g.shape[1]))
        extra = hstack((blank, *(csr_matrix(row) for row in rows)), format='csr')
        A = vstack((A, extra / base.COEFFICIENT), format='csr')
        b = np.r_[b, limits / base.COEFFICIENT]

    equality = g.shape[1]-1
    width = blocks[0].shape[1]
    if tags is None:
        links = [csr_matrix(np.eye(20,21))]+[csr_matrix(-np.eye(20)) for _ in blocks]
    else:
        head = np.eye(equality, g.shape[1])
        head[20:,20:] = np.eye(equality-20, g.shape[1]-20, k=1)
        links = [csr_matrix(head)]
        for tag in tags:
            main, tail = tag if isinstance(tag,tuple) else (tag, None)
            link = np.zeros((equality,width))
            link[:20,:20] = -np.eye(20)
            link[20,:5] = -int(main)
            if width-auxiliary>20:
                link[21,20] = -1
            if tail is not None:
                link[-1,:5] = -int(tail)
            links.append(csr_matrix(link))
    links = hstack(links, format='csr')
    n = A.shape[1]
    bounds = [(0,None)]*n
    oracle = WarmLP(A,b,bounds,links,np.zeros(links.shape[0]))
    shape = A.shape, links.shape
    warm = shape in cache and oracle.highs.setBasis(cache[shape])==HighsStatus.kOk
    objective = np.zeros(n)
    objective[20] = -1
    result = oracle.solve(objective)
    if not result.success and warm and result.status != 2:
        warm = False
        oracle = WarmLP(A,b,bounds,links,np.zeros(links.shape[0]))
        result = oracle.solve(objective)
    def rounded(marginals, multiplier=1.0):
        def pack(values,positive):
            output=[]
            for i,v in enumerate(values):
                z=int(round(-float(v)*multiplier*base.MULTIPLIER))
                if positive:z=max(0,z)
                if z:output.append([i,z])
            return output
        cert=[pack(marginals[:len(g)],True),pack(marginals[A.shape[0]:],False)]
        off=len(g)
        for block in blocks:
            cert.append(pack(marginals[off:off+len(block)],True));off+=len(block)
        if cross is not None:cert.append(pack(marginals[off:A.shape[0]],True))
        return cert
    if not result.success and result.status!=2:
        raise RuntimeError(f'HiGHS primary status {oracle.highs.getModelStatus()}')
    if not result.success:
        # Zero score objective and minimum uniform row slack give a Farkas
        # direction if the original system is infeasible. Multipliers for the
        # slack column itself are discarded; the native residual calculation
        # below uses only original constraints and original variable bounds.
        elastic_A=hstack((A,csr_matrix(-np.ones((len(b),1)))),format='csr')
        elastic_E=hstack((links,csr_matrix((links.shape[0],1))),format='csr')
        eoracle=WarmLP(elastic_A,b,bounds+[(0,None)],elastic_E,np.zeros(links.shape[0]))
        eshape=elastic_A.shape,elastic_E.shape
        ewarm=eshape in cache and eoracle.highs.setBasis(cache[eshape])==HighsStatus.kOk
        elastic_obj=np.r_[np.zeros(n),1.]
        es=eoracle.solve(elastic_obj)
        if not es.success and ewarm:
            eoracle=WarmLP(elastic_A,b,bounds+[(0,None)],elastic_E,np.zeros(links.shape[0]))
            es=eoracle.solve(elastic_obj)
        if es.success:
            ebasis=eoracle.highs.getBasis()
            if ebasis.valid:cache[eshape]=ebasis
            slack=float(es.x[-1])
            if slack>0:
                y=np.asarray(eoracle.highs.getSolution().row_dual)
                for magnitude in (2,10,100,10000):
                    factor=magnitude/slack
                    if factor>1e18:break
                    cert=rounded(y,factor)
                    bound=base.certify(system,cert)
                    if bound<=target:
                        return bound,cert,dict(warm=ewarm,elastic=True,min_slack=slack,ray_scale=factor)
            # Same elastic problem as the archive's fallback, warm from the
            # minimum-slack optimum if available.
            es=eoracle.solve(np.r_[objective,100.])
            if es.success:
                y=np.asarray(eoracle.highs.getSolution().row_dual)
                cert=rounded(y)
                return base.certify(system,cert),cert,dict(warm=ewarm,elastic=True,min_slack=slack,ray_scale=0)
        cert=base.discover(system)
        return base.certify(system,cert),cert,dict(warm=warm,elastic=True,archive_fallback=True,primary_status='infeasible')
    basis=oracle.highs.getBasis()
    if basis.valid:cache[shape]=basis
    y=np.asarray(oracle.highs.getSolution().row_dual)
    cert=rounded(y)
    info = dict(warm=warm, elastic=False, objective=float(result.x[20]),
                simplex_iterations=oracle.highs.getInfo().simplex_iteration_count)
    return base.certify(system,cert),cert,info
