"""Fast full dense-LP discovery; call with pinned native modules on sys.path.

discover(system, cache) returns (exact_bound, certificate, diagnostics).
Pass the same dictionary across neighboring rectangles to retain simplex bases.
The exact verifier is the unmodified r26_conditional_verify.certify.
"""
import numpy as np
from scipy.sparse import block_diag, csr_matrix, hstack, vstack
from scipy.optimize._highspy._core import HighsStatus
from warm_lp import WarmLP


def discover(system, cache):
    import r26_conditional_verify as base
    g, rhs, blocks, tags = system[:4]
    cross = system[4] if len(system)>4 else None
    auxiliary = system[5] if len(system)>5 else 0

    A = block_diag([csr_matrix(a) for a in [g, *blocks]], format='csr') / base.COEFFICIENT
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
    if not result.success and warm:
        warm = False
        oracle = WarmLP(A,b,bounds,links,np.zeros(links.shape[0]))
        result = oracle.solve(objective)
    if not result.success:
        cert = base.discover(system)
        return base.certify(system,cert),cert,{'warm':warm,'elastic':True}
    basis = oracle.highs.getBasis()
    if basis.valid:
        cache[shape]=basis
    y = np.asarray(oracle.highs.getSolution().row_dual)
    def pack(weights,nonnegative):
        integers = np.rint(-weights*base.MULTIPLIER).astype(np.int64)
        if nonnegative:
            integers = np.maximum(0,integers)
        return [[int(i),int(integers[i])] for i in np.flatnonzero(integers)]
    cert = [pack(y[:len(g)],True), pack(y[A.shape[0]:],False)]
    off = len(g)
    for block in blocks:
        cert.append(pack(y[off:off+len(block)],True))
        off += len(block)
    if cross is not None:
        cert.append(pack(y[off:A.shape[0]],True))
    info = dict(warm=warm, elastic=False, objective=float(result.x[20]),
                simplex_iterations=oracle.highs.getInfo().simplex_iteration_count)
    return base.certify(system,cert),cert,info
