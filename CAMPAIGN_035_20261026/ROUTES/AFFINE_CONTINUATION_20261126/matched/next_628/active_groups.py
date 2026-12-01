"""Discovery by growing a subset of native groups and checking full physical duals.

Call in one worker with the verified native modules, high_precision, warm_lp
and separable on sys.path. All reported bounds are from the untouched
r26_conditional_verify.certify on the complete input matrix.
"""
from collections import defaultdict
from contextlib import contextmanager
from fractions import Fraction as F
from unittest.mock import patch


@contextmanager
def _denominator(base, denominator):
    if type(denominator) is not int or denominator <= 0:
        raise ValueError('The dual denominator must be a positive integer.')
    with patch.object(base, 'MULTIPLIER', denominator):
        yield


def _rescale(cert, old, new):
    if old == new:
        return cert
    if new % old == 0:
        ratio = new // old
        return [[[j, int(z)*ratio] for j,z in part] for part in cert]
    return [[[j, round(F(int(z)*new, old))] for j,z in part] for part in cert]


def restrict(system, ids):
    """Retain all global, cross-row, link and local-column indices."""
    g,b,blocks,tags,(cross,limit),aux = system
    if not ids or len(set(ids)) != len(ids) or min(ids)<0 or max(ids)>=len(blocks):
        raise ValueError('Expected distinct valid native group indices.')
    if tags is None or len(tags)!=len(blocks) or len(cross)!=len(blocks):
        raise ValueError('Expected the native tagged central system.')
    return g,b,[blocks[j] for j in ids],[tags[j] for j in ids],([cross[j] for j in ids],limit),aux


def lift(ids, reduced, fallback):
    """Copy compact prices and restore full physical group ordering."""
    if len(reduced)!=len(ids)+3:
        raise ValueError('Wrong number of local certificate blocks.')
    locals_ = list(fallback[2:-1])
    for i,row in zip(ids, reduced[2:-1]):
        locals_[i] = row
    return [reduced[0],reduced[1],*locals_,reduced[-1]]


def _costs(base, system, cert):
    """Unchecked signed group contributions at fixed link and cross prices, in grid units."""
    g,rhs,blocks,tags,(cross,limits),aux = system
    scale = base.COEFFICIENT
    link = [0]*(g.shape[1]-1)
    for i,z in cert[1]:
        link[i] += int(z)*scale
    glob = base.product(cert[0], g)
    caps = [1]*5+[30]*5+[40]*10+[1]*(g.shape[1]-20)
    objective = link[:20]+[-base.MULTIPLIER*scale]+link[20:]
    cost = sum(int(z)*int(rhs[i]) for i,z in cert[0])
    cost += sum(int(z)*int(limits[i]) for i,z in cert[-1])
    cost += sum(max(0,-a-b)*cap for a,b,cap in zip(glob,objective,caps))
    local = []
    for j,block in enumerate(blocks):
        y = base.product(cert[2+j],block)
        gamma = base.product(cert[-1],cross[j])
        s = [a+b for a,b in zip(y,gamma)]
        tag = tags[j]
        main,tail = tag if isinstance(tag,tuple) else (tag,False)
        extra = (link[20] if main else 0)+(link[-1] if tail else 0)
        tailcost = sum(max(0,-a) for a in s[-aux:]) if aux else 0
        peak = max(link[k]+extra-s[k]
                   +15*max(0,link[5+k]-s[5+k])
                   +5*(4-k)*max(0,link[10+k]-s[10+k])
                   +5*k*max(0,link[15+k]-s[15+k])
                   +(max(0,link[21]-s[20]) if k==4 and len(s)-aux>20 else 0)
                   for k in range(5))
        local.append(peak+tailcost)
    return cost, local


def _assess(base,system,cert):
    bound = base.certify(system,cert)
    cost, scores = _costs(base,system,cert)
    assert F(cost+max([0,*scores]),base.COEFFICIENT*base.MULTIPLIER) == bound
    return bound,cost,scores


def _initial(system,scores,limit):
    n=len(scores)
    if not 0 < limit <= n:
        raise ValueError('Invalid initial group count.')
    rank=sorted(range(n),key=lambda j:(-scores[j],j))
    # Include a worst group from each tag and each interval of the full ordered list,
    # so exact ties in the seed do not concentrate all selected groups in one region.
    choices=[rank[0]]
    strata=defaultdict(list)
    for j in rank:
        strata[system[3][j]].append(j)
    choices.extend(ids[0] for ids in strata.values())
    bins=max(1,limit//2)
    for k in range(bins):
        interval=range(k*n//bins,(k+1)*n//bins)
        choices.append(max(interval,key=lambda j:(scores[j],-j)))
    return list(dict.fromkeys([*choices,*rank]))[:limit]


def _best_at_prices(base, system, first, second):
    """Choose the better global and each better local row dual independently."""
    assert first[1]==second[1] and list(map(tuple,first[-1]))==list(map(tuple,second[-1]))
    ca,sa=_costs(base,system,first)
    cb,sb=_costs(base,system,second)
    global_row = first[0] if ca<=cb else second[0]
    rows=[first[2+j] if a<=b else second[2+j] for j,(a,b) in enumerate(zip(sa,sb))]
    return [global_row,first[1],*rows,first[-1]]


class _NoCompactSolution(Exception):
    pass


def _default_solve(system, cache, target, seconds):
    import high_precision
    import warm_lp
    import r26_conditional_verify as base
    from scipy.optimize._highspy._core import HighsModelStatus

    class Timed(warm_lp.WarmLP):
        def solve(self, objective):
            self.highs.setOptionValue('time_limit',float(seconds))
            result=super().solve(objective)
            if self.highs.getModelStatus()==HighsModelStatus.kTimeLimit:
                raise _NoCompactSolution('time limit')
            return result

    def fallback(_):
        raise _NoCompactSolution('no compact dual')
    with patch.object(warm_lp,'WarmLP',Timed), patch.object(base,'discover',fallback):
        # A coarse compact witness may pass there and lose its margin when the
        # missing groups are restored. Test all available grids on the compact solve.
        return high_precision.solve(system,cache,float('-inf'),elastic=True)


def _default_reprice(system,cert,target):
    import separable
    import scipy.optimize
    # Respect the one-worker remit even when separately imported from a driver
    # that has not configured the scipy HiGHS scheduler.
    def one_thread(*args,**kw):
        options=dict(kw.pop('options',{}) or {})
        options['threads']=1
        return scipy.optimize.linprog(*args,options=options,**kw)
    with patch.object(separable,'linprog',one_thread):
        return separable.search(system,cert,target)


def search(system, initial, target, *, denominator=None, initial_groups=12,
           batch=8, rounds=4, seconds=18, cache=None, solve=None, reprice=None):
    """Return ((full upper, integer full certificate, denominator), round diagnostics).

    initial is a complete feasible-format certificate at the given denominator
    (default: current native MULTIPLIER). Optionally inject a compact proposal
    solve(restricted_system, cache, target, seconds) -> (ub,cert,den,stats)
    and full fixed-price reprice(system,cert,target) -> (ub,cert,nlocals).
    Neither callback can certify by itself. With unchanged data, cache may be
    reused across boxes for reduced-model simplex bases.
    """
    import r26_conditional_verify as base
    if denominator is None:
        denominator=int(base.MULTIPLIER)
    if len(initial)!=len(system[2])+3 or rounds<0 or batch<1 or initial_groups<1 or seconds<=0:
        raise ValueError('Invalid seed, active-group budget or time limit.')
    solve=solve or _default_solve
    reprice=reprice or _default_reprice
    cache={} if cache is None else cache
    n=len(system[2])
    with _denominator(base,denominator):
        seed_upper,_,seed_scores=_assess(base,system,initial)
    best=(seed_upper,initial,denominator)
    if seed_upper<=target or rounds==0:
        return best,[]
    active=_initial(system,seed_scores,min(initial_groups,n))
    history=[]
    for k in range(rounds):
        ids=sorted(active)
        compact=restrict(system,ids)
        rec={'round':k,'active_ids':ids}
        try:
            _,trial,den,diag=solve(compact,cache,target,seconds)
        except _NoCompactSolution as exc:
            rec['compact_failure']=str(exc)
            history.append(rec)
            break
        original=_rescale(best[1],best[2],den)
        proposal=lift(ids,trial,original)
        with _denominator(base,den):
            rec['compact']=str(base.certify(compact,trial))
            u,cost,scores=_assess(base,system,proposal)
            rec['lifted']=str(u)
            if u<=target:
                history.append(rec)
                return (u,proposal,den),history
            # Ask the fixed-price oracle to check all native groups. It can skip
            # a local LP only if the current local prices already meet the budget.
            quoted,local,solved=reprice(system,proposal,target)
            assert base.certify(system,local)==quoted
            if local[1]==proposal[1] and list(map(tuple,local[-1]))==list(map(tuple,proposal[-1])):
                proposal=_best_at_prices(base,system,proposal,local)
            elif quoted<u:
                proposal=local
            u,cost,scores=_assess(base,system,proposal)
            rec.update(full=str(u),denominator=den,local_solves=int(solved))
            if 'iterations' in diag:
                rec['compact_iterations']=int(diag['iterations'])
            if u<best[0]:
                best=u,proposal,den
            if u<=target or len(ids)==n:
                history.append(rec)
                break
            present=set(ids)
            outside=sorted((j for j in range(n) if j not in present),key=lambda j:(-scores[j],j))
            # When the global price already exceeds the target, even zero local
            # cost cannot suffice. Adding the worst outside groups can reprice it.
            unit=den*base.COEFFICIENT
            violating=[j for j in outside if F(cost+max(0,scores[j]),unit)>target]
            added=(violating or outside)[:batch]
            rec['added_ids']=added
            history.append(rec)
            active.extend(added)
    with _denominator(base,best[2]):
        assert base.certify(system,best[1])==best[0]
    return best,history
