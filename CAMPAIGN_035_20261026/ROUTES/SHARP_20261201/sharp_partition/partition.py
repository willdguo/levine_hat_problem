"""Classify all fixed seven-witness anchors in the complete sharp raw catalogue."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from hashlib import sha256
from itertools import permutations
from pathlib import Path
import argparse,importlib.util,json,sys
sys.dont_write_bytecode=True
S=F(16,5);D=Path(__file__).resolve().parent;R=D.parent
CAT=R/'catalogue_16_5';PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
def read(path):return json.loads(path.read_bytes())
def digest(path):return sha256(path.read_bytes()).hexdigest()
def module(path,name):
    spec=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);return m
def physical(row):return v.read_physical(row)[1]
v=module(R/'rank6_anchor/verify.py','partition_anchors')
def all_charts():
    out={}
    for folder in ('through-four','rank-five','rank-six-251'):
        part=read(CAT/'classes'/folder/'verified.json')
        for h in part.get('values',part.get('exact_classes')):
            if F(h['value'])<=S:continue
            key=h['key'];assert key not in out
            row=h.get('row',h.get('representative'));edges=physical(row);sh=Counter(tuple(sorted(p)) for p in edges)
            if sorted(sh.values()).count(4)==3:family='triangle'
            elif len({j for w in edges for j in w})==5:family='K5'
            elif key=='3-48-776-6613-12296-19584-26214-273':family='seven'
            else:family='book'
            out[key]=dict(family=family,raw=h['value'],row=row,rank=str(folder),edges=edges)
    assert Counter(x['family'] for x in out.values())=={'triangle':102,'book':14,'K5':4,'seven':1}
    assert len(out)==read(CAT/'complete.json')['surviving_classes']==121
    return out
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
def run():
    files=[CAT/'complete.json',*[CAT/'classes'/s/'verified.json' for s in ('through-four','rank-five','rank-six-251')]]
    charts=all_charts();exclusions={}
    for f in (R/'low_anchor/certificates.json',R/'rank6_anchor/certificates.json'):
        files.append(f);book=read(f);proof=v.verify(book)
        for h in book['rows']:
            assert h['key'] in charts and h['key'] not in exclusions and proof[h['key']]==h['upper']
            assert h['record']==charts[h['key']]['row']
        exclusions.update(proof)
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
    out=dict(pin=PIN,threshold=str(S),scenario='w>2/5',inputs={f.relative_to(R).as_posix():digest(f) for f in files},point_exclusions=exclusions,
             classes={k:{a:b for a,b in h.items() if a!='edges'} for k,h in charts.items()},bins=dict(sorted(bins.items())),triangle_clashes=clash,
             counts={' | '.join(k):v for k,v in sorted(summary.items())},mixed_bins=mixed)
    (D/'partition.json').write_text(json.dumps(out,separators=(',',':'),sort_keys=True)+'\n')
    print('all',len(charts),'excluded',len(exclusions),'bins',len(bins),'groups',summary,'triangle clashes',clash)
    for b,points in mixed.items():print(b,points)
if __name__=='__main__':run()
