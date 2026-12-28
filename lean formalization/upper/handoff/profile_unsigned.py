"""Predict work from checked rank-four data. This is advisory and has no proof authority."""
from functools import lru_cache
from pathlib import Path
import ast,re,json
FULL=(1<<15)-1
def disjoint(w):
    bits=1
    for i in range(15):
        if not w>>i&1:bits|=bits<<(1<<i)
    return bits
def analyze(path,detail=False):
    text=path.read_text()
    slots=ast.literal_eval('['+text.split('#[',1)[1].split('def table',1)[0].strip())
    assert len(slots)==15 and len(slots[0])==128 and sum(map(len,slots))==255
    labels=[x for chunk in slots for x,_ in chunk]
    full=(1<<(1<<15))-1
    allowed=full
    dis={x:disjoint(x) for x in labels}
    for i in range(15):
        mask=full^disjoint(1<<i)
        for x in labels:
            if x>>i&1:mask|=dis[x]
        allowed&=mask
    if m:=re.search(r'^def allowed : Nat := (0x[0-9a-f]+)$',text,re.M):
        assert allowed==int(m[1],16)
    @lru_cache(None)
    def hole(c):return ((c+1)&(FULL^c)).bit_length()-1
    @lru_cache(None)
    def options(c):return [w for w,_ in slots[hole(c)] if not w&c]
    @lru_cache(None)
    def eligibility(c):return bool((allowed>>c)&1)
    @lru_cache(8192)
    def search(once,c,lower):
        if c==FULL:return (1,1)
        i=hole(c)
        nodes,leaves=1,0
        for w in options(c):
            if w<lower:continue
            nxt=c|(once&w)
            if eligibility(nxt):
                x,y=search(once^w,nxt,w if hole(nxt)==i else 0)
                nodes+=x;leaves+=y
        return nodes,leaves
    cells=[search(w,0,w) for w,_ in slots[0]]
    maxima=sorted(((n+6*l,i,n,l) for i,(n,l) in enumerate(cells)),reverse=True)
    if detail:
        def prefixes(i,depth):
            w=slots[0][i][0]
            current=[(w,0,w)]
            for _ in range(depth):
                following=[]
                for once,c,lower in current:
                    if c==FULL:
                        following.append((once,c,lower));continue
                    e=hole(c)
                    for w in options(c):
                        if w<lower:continue
                        nxt=c|(once&w)
                        if eligibility(nxt):
                            following.append((once^w,nxt,w if hole(nxt)==e else 0))
                current=following
            return [search(*state) for state in current]
        return allowed,cells,prefixes
    return hex(allowed),cells,maxima
if __name__=='__main__':
    allcharts={}
    for p in sorted(Path('Levine/RankFourUnsigned').glob('Chart*/Data.lean')):
        a,c,m=analyze(p)
        print(p.parent.name,'nodes',sum(x for x,y in c),'leaves',sum(y for x,y in c),'top',m[:3],flush=True)
        allcharts[p.parent.name]=[a,c]
    Path(__file__).with_name('profile.json').write_text(json.dumps(allcharts))
