"""Conditional signed supports for the exterior high-only comparison."""
from fractions import Fraction as F
from functools import lru_cache

import numpy as np

import r26_conditional_verify as base
import r26_critical_moments as critical
import r26_dense_asymmetric as asymmetric
import r26_dense_kernel_triangle as triangle
from r26_flat_erasure import odd_four_floor
from r26_flat_erasure_two import rank_two_odd_four_floor
import r26_weighted_kernel as weighted


def kernel_groups(data,m,n,local,deficits,width,tri_data,asym_data,refine,histogram=False):
    regime=critical.central
    if refine>=10:
        import r26_wide_critical as regime
    centered = regime.START<=m<=n<=regime.END
    umin=F(1,2)+m/4
    cuts=() if not centered else (2*regime.ordinary_cap(m,n)-umin,
                                 2*regime.critical_cap(m,n)-umin)
    tail = refine>=2 and n<=F(7,8)
    threshold = F(1,2)+(1-m)/3+F(1,48)
    if tail:
        cuts=(*cuts,threshold)
    types=None
    selected=None
    if refine in (11,12,14):
        import r26_kernel_partition as separated
        types=separated.partition()
        if refine==14:
            types=((3855,),tuple(sorted(t for group in types for t in group if t!=3855)))
        selected=[]
    historical=any(a<=m<=n<=b for a,b,c in base.REGIMES)
    if refine in (12,14) and not historical and m>=F(893,1250):
        low_data=base.conditional.ConditionalProfiles(data)
        low_data.lower=F(893,1250)
        low_data.extended=getattr(data,"extended",False)
        cap4=max(regime.ordinary_cap(m,n),regime.critical_cap(m,n))
        rendered=base.mode_matrices(low_data,m,n,local,deficits,width,described=True,extra_knots=cuts,
                                    type_partition=types,listed=selected,clipped_four_cap=cap4)
    elif refine in (10,12,14) and not historical:
        rendered=regime.elementary_modes(m,n,local,deficits,width,cuts,types,selected)
    else:
        rendered=base.mode_matrices(data,m,n,local,deficits,width,described=True,extra_knots=cuts,
                                    type_partition=types,listed=selected)
    if centered and refine>=10:
        blocks=regime.blocks(m,n,rendered,types=selected)
    elif centered:
        blocks=critical.blocks(data,m,n,local,deficits,width,described=rendered)
    else:
        blocks=[(tag,bb) for lo,hi,tag,bb in rendered]
    output=[]
    intervals=[]
    if selected is not None:
        intervals=separated.Intervals()
        intervals.types=selected
    prices=((F(0),F(0)),(F(1,4),F(0)),(F(0),F(1)),(F(1,4),F(1)),(F(3,4),F(1)))
    for (lo,hi,tag,_),(_,bb) in zip(rendered,blocks):
        add=[]
        supports=[]
        if refine and refine!=14 and n<=asymmetric.END and (refine not in (10,12)
                or m>=asymmetric.START or (refine==12 and m>=F(893,1250))):
            for k,_,ell,tau,loss in asymmetric.bounds(asym_data,m,n,3855 if tag else None):
                add.append(base.local_row([(k,loss),(5+k,-1),(10+k,-ell),(15+k,-tau)]))
        if refine and refine!=14 and tag and hi>=F(52,100) and n<=triangle.END and (refine not in (10,12)
                or m>=triangle.START or (refine==12 and m>=F(893,1250))):
            for lam,slope in prices:
                prior=[]
                for k in range(5):
                    ordinary=max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))+slope*hi
                    if lam==F(1,4) or k==4:
                        # k=0 has zero high deficit and the elementary common low cap.
                        if k>0:
                            z=base.support_at_slope(data,(3855,),m,n,lo,hi,k,slope)
                            if z is not None: ordinary=min(ordinary,z)
                    prior.append(ordinary)
                profile=triangle.mean_profiles(m,n,lo,hi,lam,slope)
                if profile:
                    tightened=tuple(tuple(min(x,y) for x,y in zip(flag,prior)) for flag in profile)
                    supports.append((lam,slope,triangle.mean_envelope(tightened),
                                     tuple(map(max,zip(*tightened))),refine>=2))
                if histogram and lam==F(1,4) and slope==1:
                    import r26_inner_histogram as hist
                    if hist.START<=m<=n<=hist.END:
                        marked=hist.mean_profiles(m,n,lo,hi)
                        if marked:
                            touched=tuple(tuple(min(x,y) for x,y in zip(row,prior)) for row in marked)
                            supports.append((lam,slope,triangle.mean_envelope(touched),
                                             tuple(map(max,zip(*touched))),True))
                        if histogram in (3,4):
                            for price in (F(1,4),F(3,8),F(1,2),F(5,8)):
                                marked=hist.mean_profiles(m,n,lo,hi,phase_price=price)
                                if marked:
                                    paid=tuple(tuple(min(x,y)+price/32 for x,y in zip(row,prior)) for row in marked)
                                    support=(lam,slope,triangle.mean_envelope(paid),tuple(map(max,zip(*paid))),False)
                                    supports.append(support+(price,) if histogram==4 else support)
        if add:
            extra=np.asarray(add)
            if centered: extra=np.pad(extra,((0,0),(0,1)))
            bb=np.vstack((bb,extra))
        output.append(((tag,tag and lo>=threshold) if tail else tag,bb,supports))
        intervals.append((lo,hi,tag,tail and tag and lo>=threshold))
    if histogram==2:
        import r26_inner_histogram as hist
        return hist.subdivide(output,intervals,data,m,n)
    return output,intervals


def finish_groups(context,m,n,p,q,chords=False):
    output=[]
    dm=1-m/2
    for tag,bb,supports in context:
        extra=[]
        for support in supports:
            lam,slope,envelope,count_caps,countwise=support[:5]
            cap=triangle.envelope_bound(envelope,p,q)
            load=min(1-x/2+p*(3*x/2-1)+slope*(1-x/2) for x in (m,n))
            row=base.local_row([(k,load-cap) for k in range(5)]
                               +[(5+k,-slope/3) for k in range(5)]
                               +[(10+k,-F(1,4)-lam) for k in range(5)]
                               +[(15+k,-F(1,4)) for k in range(5)])
            extra.append(row)
            if len(support)==6:
                price=support[5]
                load3=min((1+slope)*(1-x/2)+F(3,4)*(3*x/2-1) for x in (m,n))
                cap3=count_caps[3]-price/32
                charges=[(j,(load3-cap3 if j==3 else 0)-price/32) for j in range(5)]
                extra.append(base.local_row(charges+[(8,-slope/3),(13,-F(1,4)-lam),(18,-F(1,4))]))
            if chords and p<q and not any(p<F(k,4)<q for k in range(1,4)):
                # Between successive integer counts the envelope is the
                # maximum of affine two-point laws. Its secant bounds every
                # intermediate density, and E[k | this group]=4*p_actual.
                left=triangle.envelope_bound(envelope,p,p)
                right=triangle.envelope_bound(envelope,q,q)
                rate=(right-left)/(q-p)
                for x in {m,n}:
                    penalty=max(F(0),*((x-y)*(-F(1,2)*(1+slope)+3*z/2)
                                        for y in (m,n) for z in (p,q)))
                    cost=[(k,(1-x/2)*(1+slope)+k*(3*x/2-1)/4
                           -left-rate*(F(k,4)-p)-penalty) for k in range(5)]
                    extra.append(base.local_row(cost+[(5+k,-slope/3) for k in range(5)]
                         +[(10+k,-F(1,4)-lam) for k in range(5)]
                         +[(15+k,-F(1,4)) for k in range(5)]))
            if countwise:
                for k in range(1,5):
                    fixed=count_caps[k]
                    loadk=min(1-x/2+k*(3*x/2-1)/4+slope*(1-x/2) for x in (m,n))
                    extra.append(base.local_row([(k,loadk-fixed),(5+k,-slope/3),
                                                  (10+k,-F(1,4)-lam),(15+k,-F(1,4))]))
        if extra:
            add=np.asarray(extra)
            if bb.shape[1]>20:
                add=np.pad(add,((0,0),(0,1)))
            bb=np.vstack((bb,add))
        output.append((tag,bb))
    return output


def prepare(raw,marks,outer_data,data,asym_data,m,n,width,refine):
    l,r=int(m*base.GRID),int(n*base.GRID)
    local,deficits=base.global_lp.build_local(raw,marks,l,r)
    superhigh=refine if refine in (40,41) else None
    if superhigh is not None:
        refine=36
    component_levels={32:24,33:28,34:29,35:31,36:30}
    component_charge=refine in component_levels
    if component_charge:
        refine=component_levels[refine]
    if refine==19:
        import r27_dense_highwing as wing
        assert wing.START<=m<=n<=wing.END
        checked,cap=wing.certified_data(data)
        modes=base.mode_matrices(checked,m,n,local,deficits,width,
                                 described=True,clipped_four_cap=cap)
        bg=[(tag,block,[]) for _,_,tag,block in modes]
        intervals=[(lo,hi,tag,False) for lo,hi,tag,_ in modes]
        return local,deficits,bg,intervals,5
    pair_graphs=refine if refine in (28,29,30,31) else False
    induced_paths=refine in (27,28,29,30,31)
    compact=refine in (26,27,28,29,30,31)
    rearranged=refine in (24,25,26,27,28,29,30,31)
    if rearranged:refine=14 if refine==25 else 15
    small_price=refine==15
    if small_price:refine=12
    histogram={13:1,16:2,18:3,20:4}.get(refine,0)
    if histogram:refine=12
    level=0 if refine in (4,5) else refine
    bg,intervals=kernel_groups(data,m,n,local,deficits,width,None,asym_data,level,histogram=histogram)
    if small_price:intervals.small_price=True
    if rearranged:intervals.rearranged=True
    if compact:intervals.compact=True
    if induced_paths:intervals.induced_paths=True
    if pair_graphs:intervals.pair_graphs=pair_graphs
    if component_charge:intervals.component_charge=True
    if superhigh is not None:intervals.superhigh=superhigh
    return local,deficits,bg,intervals if refine>=3 else None,refine


def rows_at(context,outer_data,m,n,p,q,target):
    local,deficits,bg,intervals,level=context
    rows,rhs=base.global_lp.system(m,n,p,q,local,deficits,base.outer.bounds(outer_data,m,n,p,q))
    base.high_mean_rows(rows,rhs,m,n,local)
    groups=finish_groups(bg,m,n,p,q,chords=level>=7)
    rare=None
    if level>=10:
        import r26_wide_critical as wide
        from r26_dense_declare_low import jensen_rows
        assert wide.START<=m<=n<=wide.END
        rare=wide.rare(m,n,p,q,target)
        if getattr(intervals,'rearranged',False):
            from r26_kernel_partition import structural_rate
            rare=(min(rare[0],q*structural_rate(q)),rare[1])
        if getattr(intervals,'induced_paths',False):
            from r27_structural_paths import probability
            rare=(min(rare[0],probability(q)),rare[1])
        for extra,limits in (wide.jensen_rows(m,n,local,rare[0]),
                             jensen_rows(m,n,p,q,target,local)):
            rows.extend(extra);rhs.extend(limits)
    elif critical.central.START<=m<=n<=critical.central.END:
        cap=min(F(3,4)*q**3,critical.central.critical_probability(m,n,p,target))
        rare=(cap,odd_four_floor(m,n,p,q,target))
        if intervals is not None:
            rare=(cap,max(rare[1],rank_two_odd_four_floor(m,n,p,q,target)))
        # Every fixed kernel pair has the same exterior mean. Dividing the
        # critical tilt inequality by its conditional bad-flag mass factor
        # and averaging gives a concave function of that mass.
        costs=[]
        for k in range(4):
            val=max(1-x/2+k*(3*x/2-1)/8 for x in (m,n))
            if (F(0),k) in local:val=min(val,local[F(0),k])
            costs.append(max(0,val-F(5,8)))
        for tilt,b,s in critical.central.CRITICAL_TILTS:
            z=b+max(s*x for x in (m,n))
            ub=F(5,8)+(z-F(5,8))*cap/(1-2*tilt+2*tilt*cap)
            row=[F(0)]*21;row[20]=1
            for k in range(4):row[k]=-costs[k]
            rows.append(row);rhs.append(ub)
        if intervals is not None:
            from r26_dense_declare_low import jensen_rows
            extra,limits=jensen_rows(m,n,p,q,target,local)
            rows.extend(extra);rhs.extend(limits)
    if intervals is not None:
        weighted.joint_counts(rows,rhs,m,n,p,q)
    if level in (11,12):
        import r26_kernel_partition as separated
        groups=separated.local_groups(groups,intervals,m,p)
    if level in (12,14):
        import r26_lower_declare as lower
        groups=lower.local_groups(groups,intervals,m,n)
        extras,limits=lower.jensen_rows(m,n,p,q,target,local)
        rows.extend(extras);rhs.extend(limits)
    if getattr(intervals,'small_price',False):
        import r27_declared_prices as prices
        groups=prices.local_groups(groups,intervals,m,n)
    return rows,rhs,groups,rare,intervals,level


def matrix(selected,m,n,p,q,target,low=None,high_slack=None):
    rows,rhs,groups,rare,intervals,level=selected
    common=base.common_rows(m,n,p,q,target,low_range=low,high_only=True,high_slack=high_slack)
    if intervals is not None:
        common=np.vstack((common,weighted.common_counts(m,n,p,q,target,low,high_slack)))
    tail=F(495,868) if isinstance(groups[0][0],tuple) else None
    if tail is not None and level>=6 and n<=F(31,40):
        tail=F(33,70)
    out=base.make_system(rows,rhs,groups,common,fourier=(m,n),rare=rare,tail=tail)
    if getattr(intervals,'compact',False):
        import r26_kernel_partition as separated
        out=separated.incidence(weighted.square_variance(out,p,q),intervals,m,n,p,q,
                                separated.structural_rate(q))
        if getattr(intervals,'pair_graphs',False):
            from r27_pair_graph_moments import augment,charge_failed_squares
            detail=intervals.pair_graphs
            out=augment(out,intervals,m,n,p,q,target,free_shapes=detail in (29,31))
            if detail in (30,31):
                out=charge_failed_squares(out,m,rare[1])
        if getattr(intervals,'component_charge',False):
            from r27_component_charge import augment as component, verify
            verify()
            out=component(out,intervals,m,n,p,q)
        if getattr(intervals,'superhigh',None) is not None:
            import r27_superhigh_sampler as superhigh
            from r27_superhigh_extra import verify as verify_rainbow
            verify_rainbow()
            cut,upper=superhigh.threshold(intervals.superhigh,n,p,target)
            out=superhigh.augment(out,intervals,m,n,p,q,cut,upper)
        return out
    if level==14:
        return weighted.square_variance(out,p,q)
    if level in (5,6,7,8,9,10,11,12):
        out=weighted.square_variance(out,p,q)
        if level>=7:
            import r26_cube_tail as cube
            out=cube.project(out,intervals,m,n,p,q)
        if level>=8:
            import r26_cube_deficit as pointed
            for side in (0,1):
                out=pointed.project(out,intervals,m,n,p,q,target,side,low=low,high_slack=high_slack)
        if level>=9:
            out=cube.pair_covariance(out,intervals,m,n,p,q)
        if level in (11,12):
            import r26_kernel_partition as separated
            rate=separated.structural_rate(q) if getattr(intervals,'rearranged',False) else None
            out=separated.incidence(out,intervals,m,n,p,q,rate)
        if getattr(intervals,'component_charge',False):
            from r27_component_charge import augment as component, verify
            verify()
            out=component(out,intervals,m,n,p,q)
        return out
    if intervals is not None and level!=4:
        cross=weighted.comparisons(intervals,groups[0][1].shape[1],m,n,p,q,target,low,high_slack)
        return (*out,cross)
    return out
