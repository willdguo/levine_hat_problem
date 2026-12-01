"""Proof-only verification of every anchor profile in the 16/5 raw catalogue.
run() optionally accepts the independently reconstructed [(key,value,record)] roster.
The cross-family pair pricing itself is independently verified in the seven-hat
contribution. Here the exact set of required class/normal triples is compared.
"""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import permutations,product
from hashlib import sha256
from pathlib import Path
import gzip,json
HERE=Path(__file__).resolve().parent
PACKET='ed2b2de9cad620442e6b7f469bd3c6a1ab41225c6208095df6cf525df45f27c7'
ROSTER='0854a1434fa4e24e086713b9e2fb7590a478c4180cf2c838aec899374f214162'
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4';S=F(16,5)
SEVEN='3-48-776-6613-12296-19584-26214-273'
def data():
    raw=(HERE/'classes.json.gz').read_bytes()
    assert sha256(raw).hexdigest()==PACKET
    book=json.loads(gzip.decompress(raw));assert book['pin']==PIN
    return book
def read_physical(row):
    orient,raw,half,*stars=map(int,row.split())
    assert 0<=orient<1024 and 2*half==1<<len(stars) and all(0<s<32768 for s in stars)
    supplied=(11,9,8,7,5,4,3,2,1,0);mask=sum(((orient>>i)&1)<<z for i,z in enumerate(supplied))
    pairs=[]
    for v in range(15):
        i,j=[k for k,s in enumerate(stars) if s&(1<<v)]
        pairs.append((j,i) if mask&(1<<v) else (i,j))
    return len(stars),pairs
def point_price(c):
    n,edges=read_physical(c['record']);pricing=c['normals'];assert len(pricing)==15
    anchors=c['anchors'];extreme=c['extremizers']
    mass=sum(pricing)+sum(a['weight'] for a in anchors)
    assert mass>0 and all(type(w) is int and w>=0 for w in pricing+[a['weight'] for a in anchors]+[q[3] for q in extreme])
    assert all(0<=q[0]<15 and (q[1]==edges[q[0]][0] or q[2]==edges[q[0]][1]) for q in extreme)
    tab=[[0]*16 for _ in range(n)]
    def add(i,j,s,k):
        assert 0<=i<n and 0<=j<n and type(k) is int
        for r in range(16):
            val=k*(-1 if (s>>r)&1 else 1);tab[i][r]+=val;tab[j][r]-=val
    def char(v):return sum(parity(v,r)<<r for r in range(16))
    gain=sum(a['weight'] for a in anchors)
    for v,(i,j) in enumerate(edges,1):
        add(i,j,char(v),gain+sum(w*parity(v,s) for s,w in enumerate(pricing,1)))
    credit=F(0)
    for a in anchors:
        free=a.get('free',0);basis=a['basis']
        assert free in range(4) and len(basis)==3-free and all(type(k) is int and 0<=k<65536 for k in basis)
        masks=[0]
        for k in basis:masks+=[s^k for s in masks]
        for mask,(i,j) in zip(masks[1:],a['pairs'],strict=True):add(i,j,mask,-a['weight'])
        credit+=F(2,5)*(8-len(masks))*a['weight']
    for v,i,j,w in extreme:add(i,j,char(v+1),2*w)
    s=0
    for x in product((-1,1),repeat=n):s+=max(sum(z*t[r] for z,t in zip(x,tab)) for r in range(16))
    return F(s,(1<<(n+1))*mass)-credit/mass
def book_shape(edges,n):
    options=[]
    for A,B in permutations(range(n),2):
        if any(A not in e and B not in e for e in edges):continue
        central=[j for j,e in enumerate(edges,1) if set(e)=={A,B}]
        if len(central)!=1:continue
        c=central[0]
        for a in range(1,16):
            side=[(j&a).bit_count()%2 for j in range(16)]
            if not side[c]:continue
            hub=[B if j==c or side[j] else A for j in range(1,16)]
            if any(h not in e for h,e in zip(hub,edges)):continue
            if not any(all((e[0]!=h)==bool(b^((r&j).bit_count()%2)) for j,(e,h) in enumerate(zip(edges,hub),1)) for b in range(2) for r in range(16)):continue
            split=0; matched=[]
            for t in range(1,16):
                if side[t]:continue
                u=next(i for i in edges[t-1] if i!=A)
                w=next(i for i in edges[(t^c)-1] if i!=B)
                if u==w:matched.append(u)
                else:split+=1
            options.append((split,len(set(matched)),n-2))
    return min(options) if options else None

def parity(a,b):return (a&b).bit_count()%2
bases={};gauges=[sum((parity(t,j)^b)<<(j-1) for j in range(1,8)) for t in range(8) for b in range(2)]
for n in range(1,16):
    H=[i for i in range(1,16) if not parity(i,n)]
    bases[n]=[[a,b,a^b,c,a^c,b^c,a^b^c] for a,b,c in permutations(H,3) if a^b!=c]
    assert len(bases[n])==168
def oriented_key(edges,normal):
    best=None;orbits=[]
    for inds in bases[normal]:
        pairs=[edges[i-1] for i in inds];stars={}
        for j,ends in enumerate(pairs):
            for k in ends:stars[k]=stars.get(k,0)|(1<<j)
        shape=tuple(sorted(stars.values()))
        if best is not None and shape>best:continue
        direction=sum(1<<j for j,(a,b) in enumerate(pairs) if (stars[a],a)>(stars[b],b))
        if shape!=best:best=shape;orbits=[]
        orbits.append(direction)
    flip=[0]
    for star,n in Counter(best).items():
        if n>1:
            assert n==2
            flip += [i^star for i in flip]
    return best,min(q^g^f for q in orbits for g in gauges for f in flip)
def token(key):
    shape,mask=key
    return '-'.join(map(str,shape))+'/'+str(mask)
def eligible_triangle(e,n):
    E=[tuple(sorted(e[j-1])) for j in range(1,16) if not parity(n,j)]
    M=Counter(E);doubles=[k for k,v in M.items() if v==2]
    return sorted(M.values())==[1,2,2,2] and len(set(k for p in doubles for k in p))==3

def physical(record):return read_physical(record)[1]
def load_roster(rows):
    assert len(rows)==121 and len({k for k,v,r in rows})==121
    assert sha256((json.dumps(sorted(rows),separators=(',',':'))+'\n').encode()).hexdigest()==ROSTER
    charts={}
    for key,val,rec in rows:
        n,edges=read_physical(rec);mult=Counter(tuple(sorted(e)) for e in edges)
        assert F(val)>S
        if sum(i==4 for i in mult.values())==3:
            trip=[k for k,v in mult.items() if v==4]
            assert len({j for edge in trip for j in edge})==3
            family='triangle'
        elif n==5 and len(mult)==10:family='K5'
        elif key==SEVEN:
            assert n==7 and sorted(Counter(j for e in mult for j in e).values())==[2,2,2,3,3,6,6]
            family='seven'
        else:
            sh=book_shape(edges,n);assert sh and sh[0]<=2
            family='book'
        charts[key]=dict(row=rec,edges=edges,family=family,raw=val)
    assert Counter(x['family'] for x in charts.values())=={'triangle':102,'K5':4,'seven':1,'book':14}
    return charts
def raw_partition(expected=None):
    if not __debug__:raise RuntimeError('Assertions must be enabled')
    pack=data();rows=pack['records']
    if expected is not None:assert sorted([list(i) for i in expected])==sorted(rows)
    charts=load_roster(rows);exclusions={}
    for cert in pack['point_prices']:
        k=cert['key'];assert k in charts and k not in exclusions and cert['record']==charts[k]['row']
        val=point_price(cert);assert val==F(cert['upper'])<=S;exclusions[k]=val
    assert len(exclusions)==9 and Counter(charts[k]['family'] for k in exclusions)=={'book':8,'K5':1}
    bins=defaultdict(list);rawbins=defaultdict(list)
    for key,h in charts.items():
        if key in exclusions:continue
        for n in range(1,16):
            e=h['edges']
            if h['family']=='triangle' and not eligible_triangle(e,n):continue
            b=token(oriented_key(e,n))
            rawbins[b].append((key,n))
    tri_keys={i for i,c in charts.items() if c['family']=='triangle'}
    clash=[(b,key,n) for b,points in rawbins.items() if any(k in tri_keys for k,_ in points) for key,n in points if key not in tri_keys]
    assert len(clash)==1
    for b,k,n in clash:
        assert charts[k]['family']=='seven' and n==6
        # A correct projected triangle prediction makes all six repeated
        # witnessed products nonnegative even after an extension changes.
        assert charts[k]['row']=='0 400 64 26214 22713 8385 266 20 5376 2560'
        edges=charts[k]['edges'];R0=[0,5,6,7,13,14]
        price=[1,0,0,0,2,0,1,1,0,0,0,2,0,1,0]
        weight=[sum(t*parity(j,a) for a,t in enumerate(price,1)) for j in range(1,16)]
        val=0
        from itertools import product
        for sign in product((-1,1),repeat=7):
            raw=[(sign[i]-sign[j])//2 for i,j in edges]
            upper=[]
            for freq in range(16):
                z=[a*(1-2*parity(freq,i)) for i,a in enumerate(raw,1)]
                upper.append(sum(a*b for a,b in zip(z,weight))-12*any(z[i]<0 for i in R0))
            val+=max(upper)
        assert val==3208 and (F(val,128)+12*F(3,80))/sum(price)==F(2041,640)<S
    # This is a co-occurrence exclusion, not a pointwise removal of the seven-hat case.
    # Separate its incidences into a second bucket wherever the triangle charge forbids mixing.
    for b,points in rawbins.items():
        both=any(t[0]==b for t in clash)
        for k,n in points:
            subgroup=('::triangle' if k in tri_keys else '::nontriangle') if both else ''
            bins[b+subgroup].append([k,n])
    summary=Counter();mixed={}
    for b,points in bins.items():
        names=tuple(sorted({charts[k]['family'] for k,n in points}));summary[names]+=1
        if len(names)>1:mixed[b]=points

    assert summary=={('triangle',):2,('K5',):10,('seven',):7,('book',):11,('K5','seven'):1,('book','seven'):1}
    req={(n,i,m) for pairs in mixed.values() for k,n in pairs if k==SEVEN for i,m in pairs if i!=SEVEN}
    supplied=pack['other_pair_index']
    assert len(supplied)==len(req)==131 and {(n,i,m) for n,i,m,total,left in supplied}==req
    assert all(type(total) is int and total>0 and left==0 for n,i,m,total,left in supplied)
    return charts,dict(sorted(bins.items())),req
def run(expected=None):
    charts,bins,req=raw_partition(expected)
    return dict(source=PIN,threshold=str(S),raw_classes=len(charts),point_exclusions=9,
                remaining_classes=112,profile_bins_after_triangle_separation=len(bins),
                cross_family_normal_triples=len(req),
                physical_family_alternatives=['triangle','book','K5','seven'])
def join_seven(path):
    d=data();r=load_roster(d['records']);other=json.loads(Path(path).read_bytes())
    assert other['catalogue']=={k:[v['row'],v['raw'],v['family']] for k,v in r.items()}
    assert other['point_exclusions']=={z['key']:z['upper'] for z in d['point_prices']}
if __name__=='__main__':
    import argparse
    cli=argparse.ArgumentParser()
    cli.add_argument('--seven-models',type=Path)
    cli.add_argument('--roster',type=Path,help='independent JSON list of [key, exact value string, raw record]')
    a=cli.parse_args()
    if a.seven_models:join_seven(a.seven_models)
    print(json.dumps(run(json.loads(a.roster.read_bytes()) if a.roster else None),sort_keys=True))
