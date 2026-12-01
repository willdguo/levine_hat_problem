"""Label the four canonical mode-40 density intervals for the central import."""
from fractions import Fraction as F
from pathlib import Path
from zipfile import ZipFile
import json
import model as m,west_selection as ws
def export():
    out=m.HERE/'endgame-central'
    keys=json.loads(ZipFile(m.PREVIOUS/'certificates.zip').read('leaves.json'))['leaves']
    ids=(278,279,312)
    accepted=[]; boxes=[]
    for f in sorted((out/'receipts').glob('*.json')):
        data=f.read_bytes();x=json.loads(data)['candidate'];l,r,p,q=ws.rect(x);assert x['mode']==40 and x['width']=='1/250'
        choices=[i for i in ids if (lambda t:t[0]<=l<r<=t[1] and t[2]<=p<q<=t[3])(m.rect(keys[i]))];assert len(choices)==1
        i=choices[0];dig=x['dual'];row=dict(x,index=i,key=keys[i]['key'],dual_sha=dig,dual='duals/'+dig+'.json.gz',target=str(m.T),source_sha=m.admin.sha(data))
        assert m.admin.sha((out/row['dual']).read_bytes())==dig and F(row['upper'])<=m.T
        del row['direct_box'];accepted.append(row);boxes.append((l,r,p,q))
    holes=m.missing(8700,8725,F(9,16),F(5,8),boxes)
    res=dict(target=str(m.T),domain=[8700,8725,'9/16','5/8'],source_assignment='ec44080c574c3fd97103fb0d8d4f16c573d5322f45613beed19fb2daa4a798a5',complete=not holes,leaves=accepted,holes=[[l,r,str(p),str(q)] for l,r,p,q in holes])
    file=out/('wings_import.json' if not holes else 'partial.json');m.admin.atomic(file,m.admin.jsonbytes(res));print(file.name,m.admin.sha(file.read_bytes()),len(accepted),holes)
if __name__=='__main__':export()
