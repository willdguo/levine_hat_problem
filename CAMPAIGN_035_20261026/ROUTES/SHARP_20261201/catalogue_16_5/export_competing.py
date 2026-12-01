from pathlib import Path
import json,argparse,hashlib
import native
from quotients import put
from fractions import Fraction as F
BASE=native.HERE.parent
def export(p):
    rows=[]
    for f in sorted([*p.glob('*.joint.json'),*p.glob('*.mixed.json')]):
        h=json.loads(f.read_bytes());assert F(h['upper'])<=F(16,5);w=h['weights'];n=len(h['anchors']);assert len(w)==15+n+len(h['extremizers'])
        c=dict(key=f.name.split('.')[0],upper=h['upper'],record=h['record'],normals=w[:15],anchors=[dict(z,weight=v) for z,v in zip(h['anchors'],w[15:15+n]) if v],
               extremizers=[[*z,v] for z,v in zip(h['extremizers'],w[15+n:]) if v])
        rows.append(c)
    result=dict(pin=native.PIN,threshold='16/5',rows=rows);put(p/'certificates.json',(json.dumps(result,sort_keys=True,separators=(',',':'))+'\n').encode())
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('component',type=Path);a=p.parse_args();export(a.component)
