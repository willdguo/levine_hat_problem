"""Package only the two residual low-density Fano tiles at signed 201/320."""
from pathlib import Path
from zipfile import ZipFile
from fractions import Fraction as F
import ast,json,re,shutil
import model as m
from package_bridge import put
D=m.HERE/'fano-fallback';rows=D/'rows'
SOURCE=[('764c45cbd26f3e1d90b1','verified.json','b8292ce564c64c5dd1bd69d53e585c1dc1c38823c5052f31c1ddb487562e58ba'),
        ('199fa692579e9ebac878','refinements/verify-depth3.json','cb4670d101b1ca190501f5624832376afb6dd608452c036b957ed28754467b32')]
def extracts(src,fun):
 s=src.read_text();tree=ast.parse(s)
 return '\n\n'.join(ast.get_source_segment(s,f) for f in tree.body if isinstance(f,ast.FunctionDef) and f.name in fun)+'\n'
def main():
 proofnames=['matched_rows','count_rows','lex_rows','rich_core','density_rows','tail_rows','raw_rows','budget_rows','unsigned_pay','oriented_rows','kernel_pair_charge','common_local']
 for name in proofnames:shutil.copyfile(m.CONT/'MILESTONE_05_BUILD/high_bands/rows'/(name+'.py'),rows/(name+'.py'))
 for name in ['fano_aux','fano_common']:shutil.copyfile(m.HERE/(name+'.py'),rows/(name+'.py'))
 proj=m.CONT/'dual_search/fano/projection.py';oracle=m.CONT/'dual_search/fano/oracle.py'
 assert m.admin.sha(proj.read_bytes())=='a5a7775b04063e591c2631f3aebfdc0400cad9b61d734054a165b9770e9e73e2'
 assert m.admin.sha(oracle.read_bytes())=='b432dfc7163910d0a9d318ceda3b3185790c9439c44cf9f459fd160cf3684c79'
 (rows/'projection.py').write_text('from fractions import Fraction as F\n\n'+extracts(proj,{'project_row','eliminate_overlap','append_global','pair_rows'}))
 (rows/'oracle.py').write_text('from fractions import Fraction as F\n\n'+extracts(oracle,{'inputs'}))
 hs={f.stem:m.admin.sha(f.read_bytes()) for f in rows.glob('*.py')};tiles=[];duals={}
 for name,summary,dig in SOURCE:
  fd=m.HERE/'fano-tiles'/name;inp=(fd/'inputs.json').read_bytes();cfg=json.loads(inp);data=(fd/summary).read_bytes();assert m.admin.sha(data)==dig
  v=json.loads(data);assert v['source_rebuilt'] and v['all_at_target'] and v['inputs']==m.admin.sha(inp) and F(v['target'])==m.T
  assert cfg['native']==[25,'3/1000'] and cfg['enhanced'] and cfg['localized']
  cells=[]
  for a,b,u,w,ub,f,h in v['actual_branches']:
   src=fd/f;rr=src.read_bytes();assert m.admin.sha(rr)==h;row=json.loads(rr);assert row['id']==v['inputs'] and row['A']==[a,b] and row['U']==[u,w] and row['upper']==ub
   raw=(src.parent/row['dual']).read_bytes();assert m.admin.sha(raw)==row['dual_sha'];duals[row['dual_sha']]=raw
   cells.append([a,b,u,w,ub,row['denominator'],row['dual_sha']])
  tiles.append(dict(p=cfg['p'],q=cfg['q'],top=cfg['top'],inputs=cfg['fixed_grid'],cells=cells))
 book=dict(target=str(m.T),previous_ceiling=str(m.OLD),pin=m.PIN,rows=hs,tiles=tiles)
 with ZipFile(D/'certificates.zip','w') as z:
  put(z,'tiles.json',m.admin.jsonbytes(book),True)
  for dig,raw in sorted(duals.items()):put(z,'duals/'+dig+'.json.gz',raw)
 digest=m.admin.sha((D/'certificates.zip').read_bytes());file=D/'verify.py';s=file.read_text();s=re.sub(r"(?m)^PACKET='[^']*'$",'PACKET='+repr(digest),s);file.write_text(s)
 n=sum(len(t['cells']) for t in tiles);files={str(f.relative_to(D)):m.admin.sha(f.read_bytes()) for f in [file,D/'certificates.zip',*rows.glob('*.py')]}
 manifest=dict(pin=m.PIN,target=str(m.T),closed_domain=['173/200','347/400','1017/2000','17/32'],previous_ceiling=str(m.OLD),leaf_count=n,counts={'fano':n},files=files)
 m.admin.atomic(D/'MANIFEST.json',m.admin.jsonbytes(manifest));print(n,digest,m.admin.sha((D/'MANIFEST.json').read_bytes()))
if __name__=='__main__':main()
