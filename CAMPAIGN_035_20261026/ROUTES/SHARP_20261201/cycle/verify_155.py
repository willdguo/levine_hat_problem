"""Recompute the cycle-chart orbit table at L=155/48 from the pinned chart rules."""
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
import json,subprocess
import paired
from orbit import X,chart
from weighted import PIN,PATH
def check():
    code=subprocess.check_output(['git','show',PIN+':'+PATH]);library={};exec(code,library)
    L=F(155,48);d=F(13,4)-L;E=5*d/4;K=2*d/3
    assert E==F(5,192) and K==F(1,72)
    assert 2*(2*(E+K)+F(1,16))<F(12,32)
    results=[]
    for r,(_,_,choices,_,_) in enumerate(library['CHARTS']):
        cells,V=chart(choices)
        for w,k in cells.items():
            f=[i for i in range(5) if w[i]>w[(i+1)%5]]
            assert k==(f[0] if len(f)==1 else library['tie_table'](choices)[w])
        assert len(cells)==30 and all(list(cells.values()).count(i)==6 for i in range(5))
        for y in X:
            if min(y)==max(y):continue
            scores=[sum(a*b for a,b in zip(row,y)) for row in V]
            assert max(scores)>=12 and min(scores)<=-12
        for merge in [None,(0,1),(0,2)]:
            value,_=paired.certificate(choices,E,K,merge)
            expected=[F(613,1536),F(19,48)][r];assert value==expected<F(2,5)
            results.append(dict(chart=r,merge=merge,bound=str(value)))
    return dict(pin=PIN,PIN_chart_sha256=sha256(code).hexdigest(),cutoff=str(L),E=str(E),K=str(K),max_errors=str(E+K),cases=results,proof='orbit155.tex',upper_on_G_touching_orbits='613/1536',global_cycle_bound='8w<=155/48')
if __name__=='__main__':
    result=check();out=Path(__file__).with_name('verified155.json')
    out.write_text(json.dumps(result,indent=2)+'\n');print(sha256(out.read_bytes()).hexdigest())
