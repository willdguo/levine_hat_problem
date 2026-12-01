"""All anchored products of the six surviving regular two-hub charts."""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
from itertools import combinations,permutations,product
from pathlib import Path
import argparse,json
from physical_book_check import price

NAMES=('ordinary','identified','split','firstFold','secondFold','doubleFold')
VALUES=('727/224','361/112','825/256','411/128','411/128','617/192')
ID=tuple(range(8))
D=(2,4,6)

def prototype(name):
    x=list(range(2,9));y=x.copy()
    w=[24]*7
    if name=='identified':
        x[2]=y[2]=x[0]
    if name in ('split','firstFold','secondFold'):
        w=[21]*7;w[2]=42
        if name=='split':y[2]=9
        if name=='firstFold':x[2]=x[0]
        if name=='secondFold':y[2]=y[0]
    if name=='doubleFold':
        x[2]=x[0];y[2]=y[1]
        w=[28]*3+[21]*4
    return (0,1,*[j for pair in zip(x,y) for j in pair],*w)

def linear_group():
    return [(0,a,b,a^b,c,a^c,b^c,a^b^c) for a,b,c in permutations(range(1,8),3) if a^b!=c]

def permute(C,A):
    out=list(C)
    for t in range(1,8):
        s=A[t]
        out[2*s:2*s+2]=C[2*t:2*t+2]
        out[15+s]=C[15+t]
    return tuple(out)

def old(C,a):
    if a==1:return (*C[:2],*(k for t in D for k in C[2*t:2*t+2]))
    if a==2:return (C[1],*(C[2*t] for t in range(1,8)))
    if a==3:return (*C[:2],*(C[2*t+(t%2)] for t in range(1,8)))
    raise ValueError(a)

def rename(C,mp):
    return (*[mp[k] for k in C[:16]],*C[16:])

def normalized(C,a):
    mp={v:i for i,v in enumerate(dict.fromkeys((*old(C,a),*C[:16])))}
    return rename(C,mp)

def normalized_pair(C,E,a):
    mp={v:i for i,v in enumerate(dict.fromkeys((*old(C,a),*C[:16],*E[:16])))}
    assert old(C,a)==old(E,a)
    return rename(C,mp),rename(E,mp)

def groups(a):
    linear=linear_group()
    assert len(linear)==168
    group=linear if a==2 else [A for A in linear if all(A[t] in D for t in D)]
    assert len(group)==(168 if a==2 else 24)
    shifts=[A for A in group if all(A[t]==t for t in D)] if a==1 else [ID]
    return linear,group,shifts

def chart_placements(a):
    linear,group,_=groups(a)
    local={name:sorted({normalized(permute(prototype(name),A),a) for A in linear}) for name in NAMES}
    for i,name in enumerate(NAMES):
        reps=sorted({min(normalized(permute(C,A),a) for A in group) for C in local[name]})
        for C in reps:
            for j in range(i,6):
                maps=[E for E in local[NAMES[j]] if old(C,a)==old(E,a)]
                if maps:yield i,j,C,maps

def matched(C,E,a):
    fixed=len(set(old(C,a)))
    nc=max(C[:16])+1;ne=max(E[:16])+1
    left=range(fixed,nc);right=range(fixed,ne)
    for k in range(min(len(left),len(right))+1):
        for chosen in combinations(right,k):
            for images in permutations(left,k):
                mp={s:s for s in range(fixed)}
                mp.update(zip(chosen,images))
                fresh=iter(range(nc,nc+len(right)-k))
                for q in right:
                    if q not in mp:mp[q]=next(fresh)
                yield rename(E,mp)

def representatives(a,skip_old=True):
    _,group,shifts=groups(a)
    for i,j,C,possible in chart_placements(a):
        if skip_old and i<3 and j<3:continue
        if skip_old and a in (2,3) and j<5 and (i in (0,2,3,4) and j in (0,2,3,4)):
            # Existing star proofs require all seven observed leaves distinct.
            if len(set(old(C,a)))==(8 if a==2 else 9):continue
        allowed=set(E1 for E in possible for E1 in matched(C,E,a))
        stab=[A for A in group if normalized(permute(C,A),a)==C]
        for E in sorted(allowed):
            if E not in allowed:continue
            orbit=set()
            for A in stab:
                C1=permute(C,A)
                E1=permute(E,A)
                for shift in shifts:
                    x,y=normalized_pair(C1,permute(E1,shift),a)
                    assert x==C
                    orbit.add(y)
            assert orbit<=allowed
            allowed-=orbit
            yield i,j,C,E,len(orbit)
        assert not allowed

def price_data(C):
    return [(C[1-s],C[2*t+s]) for t in range(1,8) for s in range(2)],[C[15+t] for t in range(1,8) for s in range(2)]

def run():
    p=argparse.ArgumentParser()
    p.add_argument('--normal',type=int,choices=(1,2,3),required=True)
    p.add_argument('--list',action='store_true');p.add_argument('--all',action='store_true')
    p.add_argument('--preflight',action='store_true')
    p.add_argument('--only-compatible',type=Path)
    p.add_argument('--start',type=int,default=0);p.add_argument('--end',type=int)
    p.add_argument('--list-input',type=Path)
    p.add_argument('--cutoff',type=Fraction,default=Fraction(16,5))
    args=p.parse_args()
    needed=None
    if args.only_compatible:
        needed={r['orbit'] for r in (json.loads(s) for s in args.only_compatible.open()) if r['result']=='compatible'}
    if args.list_input:
        rows=(json.loads(l) for l in args.list_input.open())
    else:
        rows=(dict(orbit=n,left=NAMES[i],right=NAMES[j],first=C,second=E,multiplicity=k) for n,(i,j,C,E,k) in enumerate(representatives(args.normal,not args.all)))
    for r in rows:
        if needed is not None and r['orbit'] not in needed:continue
        if r['orbit']<args.start:continue
        if args.end is not None and r['orbit']>=args.end:break
        if not args.list:
            es,ws=zip(price_data(r['first']),price_data(r['second']))
            expected=tuple(Fraction(VALUES[NAMES.index(z)]) for z in (r['left'],r['right']))
            result=price((),args.normal,args.cutoff,edge_pair=es,edge_weights=ws,edge_weight_scale=24,pair_suffix=True,
                         preflight_only=args.preflight,expected_c=expected)
            r={k:v for k,v in r.items() if k not in ('first','second')}
            r.update(result)
        print(json.dumps(r),flush=True)

if __name__=='__main__':run()
