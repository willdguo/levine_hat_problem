import json,runpy,os,re,sys,time
from pathlib import Path
from collections import defaultdict
p=Path('lean formalization/upper/Levine');pl=next(l for l in (p/'PhysicalPlaneArchive.lean').read_text().splitlines() if 'def normal3 ' in l);plane=0
for a in re.findall(r'0x[0-9a-f]+',pl):plane|=int(a,16)
w=int(re.search(r'def selected3 .*?0x([0-9a-f]+)',(p/'WeightedStarData.lean').read_text()).group(1),16)
sel=[int(x) for x in re.search(r'#\[(.*?)\]',(p/'RankThreeSingleMarks.lean').read_text(),re.S).group(1).split(',') if x.strip()];status={int(s.split()[0]):int(s.split()[1]) for s in Path('/private/tmp/levine-prefix-budget-scan.txt').read_text().splitlines()};mass={int(s.split()[0]):int(s.split()[1]) for s in Path('/private/tmp/levine-masks-outstanding.txt').read_text().splitlines()};low=[k for k in status if not((plane|w)>>k&1 or sel[k]) and mass[k]<26];folder=Path('/private/tmp/levine-low-r3-leaves');folder.mkdir(exist_ok=True);(folder/'paid-237.json').write_text(json.dumps([k for k in low if status[k]]));(folder/'open-419.json').write_text(json.dumps([k for k in low if not status[k]]));
prog=Path('/private/tmp/levine-rank3-replay.py').read_text().split("if __name__==")[0].replace('def chart(k):','def chart(k):\n global layouts_out\n layouts_out=[]').replace('def visit(once,closed,last,lower,m,depth):','def visit(once,closed,last,lower,m,depth,chosen):').replace('leaf+=1;parts[zs[m]]+=1;return','leaf+=1;parts[zs[m]]+=1\n   if zs[m]==16:layouts_out.append(list(chosen))\n   return').replace('extend(m,j),depth+1)','extend(m,j),depth+1,(t,)+chosen)').replace('0,1,0);counts','0,1,0,());counts');d={};exec(prog,d)
for k in low:
 if status[k]:continue
 d['chart'](k);(folder/('chart-'+str(k)+'.json')).write_text(json.dumps(d['layouts_out'],separators=(',',':')))
print('Done',flush=True)
