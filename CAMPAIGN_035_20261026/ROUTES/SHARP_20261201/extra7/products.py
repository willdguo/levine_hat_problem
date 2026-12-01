"""Product proof for the matched seven-hat configurations left by tight loss."""
from pathlib import Path
from fractions import Fraction as F
import json,sys,traceback
from math import lcm
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'hinge'))
from physical_book_check import price
ORDER=(1,7,4,2,5,3,8,14,9,15,12,10,13,11,6)
def run():
    pending=json.loads((HERE/'pending.json').read_bytes())
    records=[];seen={}
    for i,(a,who,n,x,y) in enumerate(pending):
        es=[[w[0][j-1] for j in ORDER] for w in (x,y)]
        weights=[[F(7,4)*F(w[1][j-1]) for j in ORDER] for w in (x,y)]
        scale=lcm(*(t.denominator for w in weights for t in w))
        ws=[[int(t*scale) for t in w] for w in weights]
        key=json.dumps([es,ws,scale])
        if key not in seen:
            try:
                z=price([],8,F(16,5),edge_pair=es,edge_weights=ws,edge_weight_scale=scale,node_limit=6000)
            except RuntimeError as e:
                z={'result':'unresolved','issue':str(e)}
            seen[key]=z
        records.append(dict(i=i,original=a,second=n,**seen[key]))
        (HERE/'product-results.json').write_text(json.dumps(records,separators=(',',':'))+'\n')
        print(i,a,n,seen[key],flush=True)
if __name__=='__main__':run()
