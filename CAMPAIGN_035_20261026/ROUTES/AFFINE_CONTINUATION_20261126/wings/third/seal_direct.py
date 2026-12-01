"""Seal the four full-width western middle-density boxes after proof-only repricing."""
import json
from fractions import Fraction as F
import model as m,west_selection as ws
def seal():
    folder=m.HERE/'endgame-second';identity='c2d28a89556f8933f482bd108930cf11fed80e3d370da01c2eaeaf04d50e50bd';rows=[]
    for f in sorted((folder/'receipts').glob('*.json')):
        raw=f.read_bytes();h=json.loads(raw)['candidate'];assert h['direct_box'] and F(h['upper'])<=m.T
        c=m.admin.sha(m.admin.jsonbytes(h));proof=m.HERE/'m05-precheck'/(c+'.json');audit=proof.read_bytes();rec=json.loads(audit)
        assert rec==dict(candidate=c,identity=identity,upper=h['upper'],passed=True)
        rows.append(dict(candidate=h,receipt=f.name,source_sha=m.admin.sha(raw),replay_sha=m.admin.sha(audit)))
    domain=(8662,8675,F(9,16),F(5,8));assert len(rows)==4 and not m.missing(*domain,[ws.rect(h['candidate']) for h in rows])
    result=dict(target=str(m.T),closed_domain=['4331/5000','347/400','9/16','5/8'],count=len(rows),upper=str(max(F(h['candidate']['upper']) for h in rows)),oracle=identity,leaves=rows)
    file=folder/'verified.json';m.admin.atomic(file,m.admin.jsonbytes(result));print(m.admin.sha(file.read_bytes()))
if __name__=='__main__':seal()
