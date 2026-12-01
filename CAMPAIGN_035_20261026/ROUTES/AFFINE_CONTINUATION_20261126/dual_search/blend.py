"""Try convex combinations of existing native duals; accept only a full exact replay."""
import numpy as np
from scipy.optimize import linprog


def _signature(system, certificate, base):
    matrix, rhs, blocks, tags = system[:4]
    cross = system[4] if len(system) > 4 else None
    auxiliary = system[5] if len(system) > 5 else 0
    unit = base.COEFFICIENT * base.MULTIPLIER
    links = np.zeros(matrix.shape[1]-1)
    for j, weight in certificate[1]:
        links[j] += weight / base.MULTIPLIER
    global_product = np.asarray(base.product(certificate[0], matrix), dtype=float) / unit
    linear = sum(weight*int(rhs[j]) for j, weight in certificate[0]) / unit
    if cross is not None:
        linear += sum(weight*int(cross[1][j]) for j, weight in certificate[-1]) / unit
    global_residual = -global_product - np.r_[links[:20], -1, links[20:]]
    local_residuals = np.zeros((len(blocks), 21+auxiliary))
    for h, block in enumerate(blocks):
        product = np.asarray(base.product(certificate[2+h], block), dtype=float)
        if cross is not None:
            product += np.asarray(base.product(certificate[-1], cross[0][h]), dtype=float)
        product /= unit
        local_residuals[h,:20] = links[:20] - product[:20]
        if tags is not None:
            tag = tags[h]
            main, tail = tag if isinstance(tag, tuple) else (tag, False)
            local_residuals[h,:5] += (links[20] if main else 0) + (links[-1] if tail else 0)
        if block.shape[1]-auxiliary>20:
            local_residuals[h,20] = links[21] - product[20]
        if auxiliary:
            local_residuals[h,21:] = -product[-auxiliary:]
    return linear, global_residual, local_residuals


def _combine(certificates, mixing):
    combined = []
    for parts in zip(*certificates):
        result = {}
        for part, alpha in zip(parts, mixing):
            for index, weight in part:
                result[index] = result.get(index, 0.) + alpha*weight
        integer = [(index, round(weight)) for index,weight in sorted(result.items())]
        combined.append([[index,weight] for index,weight in integer if weight])
    return combined


def search(system, candidates, target, iterations=45):
    """Return the best exactly checked certificate. Candidates must fit this system."""
    import r26_conditional_verify as base
    prepared = []
    for certificate in candidates:
        try:
            value=base.certify(system,certificate)
        except (AssertionError, IndexError):
            continue
        prepared.append((value,certificate,_signature(system, certificate, base)))
    if not prepared:
        raise ValueError("No candidate is admissible for this native system")
    prepared.sort(key=lambda item:item[0])
    best, incumbent = prepared[0][:2]
    if best<=target or len(prepared)==1:
        return best,incumbent
    certificates = [item[1] for item in prepared]
    linear, global_residual, local_residual = map(np.stack,zip(*(item[2] for item in prepared)))
    caps = np.asarray([1]*5+[30]*5+[40]*10+[1]*(global_residual.shape[1]-20))
    indices=np.arange(5)
    price_low=5*(4-indices)
    price_high=5*indices

    def slope(alpha):
        g=alpha@global_residual
        l=np.einsum('c,cgd->gd',alpha,local_residual,optimize=False)
        fee=l[:,:5]+15*np.maximum(0,l[:,5:10])
        fee+=price_low*np.maximum(0,l[:,10:15])+price_high*np.maximum(0,l[:,15:20])
        fee[:,4]+=np.maximum(0,l[:,20])
        fee+=np.maximum(0,l[:,21:]).sum(axis=1)[:,None]
        gradient=linear+global_residual@(caps*(g>0))
        group,k=np.unravel_index(np.argmax(fee),fee.shape)
        if fee[group,k]>0:
            terms=np.zeros(l.shape[1])
            terms[k]=1
            for pos,limit in ((5+k,15),(10+k,price_low[k]),(15+k,price_high[k])):
                if l[group,pos]>0:
                    terms[pos]=limit
            terms[20]=int(k==4 and l[group,20]>0)
            terms[21:]=l[group,21:]>0
            gradient+=local_residual[:,group,:]@terms
        return gradient

    n=len(prepared)
    eye=np.eye(n)
    cuts=[slope(alpha) for alpha in eye]
    best_float=float(best)
    mix=None
    for _ in range(iterations):
        constraints=np.c_[np.asarray(cuts),-np.ones(len(cuts))]
        lp=linprog(np.r_[np.zeros(n),1.],A_ub=constraints,b_ub=np.zeros(len(cuts)),
                   A_eq=[np.r_[np.ones(n),0.]],b_eq=[1.],
                   bounds=[(0,1)]*n+[(None,None)],method="highs")
        if not lp.success:
            break
        alpha=np.maximum(lp.x[:n],0)
        alpha/=alpha.sum()
        new=slope(alpha)
        value=float(new@alpha)
        if value<best_float:
            mix=alpha.copy()
            best_float=value
        if value<=float(target)-1e-8 or best_float-lp.fun<1e-10:
            break
        cuts.append(new)
    if mix is not None:
        cert=_combine(certificates,mix)
        value=base.certify(system,cert)
        if value<best:
            return value,cert
    return best,incumbent
