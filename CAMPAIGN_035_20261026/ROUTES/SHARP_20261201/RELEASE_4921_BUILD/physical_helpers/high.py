"""Standalone high quotient-rank catalogue at 4921/1524; run in the pinned Git checkout."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path
import re
import subprocess
import sys

PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
BASE='research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments'
L=F(4921,1524)
assert 2*L==F(4921,762) and 15*L/8==F(24605,4064) and F(31,2)-15*L/4==F(6891,2032)
assert L+(F(13,4)-L)/128==F(155,48)
PATCH={
  'catalogue_quotients':[
    ('271, cutoff_denominator = 80','6891, cutoff_denominator = 2032'),
    ('if (children.size() != static_cast<size_t>(expected[rank]))','if (rank == 9 && !children.empty())')],
  'catalogue_gradients':[
    ('(1938*size)/320','(24605LL*size)/4064'),('200*total<=646*size','1524LL*total<=4921LL*size'),
    ('320*total <= 1938*size','4064LL*total <= 24605LL*size'),
    ('100*(total+extra)<=646*size','762LL*(total+extra)<=4921LL*size'),
    ('100*sum <= 646*size','762LL*sum <= 4921LL*size'),
    ('160*((total_weight<<intersection_rank)+extra_cost)>=542*(1<<m)','2032LL*((total_weight<<intersection_rank)+extra_cost)>=6891LL*(1<<m)'),
    ('160 * lower < 542 * (1 << m)','2032LL * lower < 6891LL * (1 << m)')],
  'catalogue_covers':[('160 * sum > 969 * half','4064ULL * sum > 24605ULL * half')]
}
def build(folder):
    for n, subs in PATCH.items():
        src=subprocess.check_output(['git','show',f'{PIN}:{BASE}/{n}.cpp'],text=True)
        for a,b in subs:
            assert src.count(a)==1,a
            src=src.replace(a,b)
        path=folder/(n+'.cpp');path.write_text(src)
        subprocess.run(['c++','-O3','-std=c++17',str(path),'-o',str(folder/n)],check=True)
def run(folder):
    assert __debug__
    folder.mkdir(parents=True,exist_ok=True);build(folder)
    def stage(n,name,inputs=(),stdin=None):
        with (folder/name).open('wb') as out,(folder/(n+'.log')).open('wb') as err:
            subprocess.run([str(folder/n),*map(str,inputs)],cwd=folder,stdout=out,stderr=err,input=stdin,check=True)
        return (folder/name).read_text().splitlines()
    q=stage('catalogue_quotients','quotients.data')
    ranks=Counter()
    for row in q:
        k,w,*basis=map(int,row.split());assert len(basis)==k and 1<=k<=8
        assert 2032*w<6891*(1<<k);ranks[k]+=1
    log=(folder/'catalogue_quotients.log').read_text()
    assert 'Rank 9: 0 orbits, 0 spaces' in log or max(ranks)<8
    for rank,count in ranks.items():assert f'Rank {rank}: {count} orbits,' in log
    print('Quotient orbits',dict(ranks),flush=True)
    # Explicit [first,last] selects the entire file, skipping only the obsolete
    # no-arguments census cross-check hardcoded for the original cutoff.
    high=stage('catalogue_gradients','high.data',('quotients.data',0,len(q)-1))
    n,*rest=high[-1].split();assert rest==['post-minor','cut','spaces'] and int(n)>0
    rows=high[:-1]
    phys=stage('catalogue_covers','physical.data',stdin=''.join(x+'\n' for x in rows).encode())
    assert len(phys)==len(rows)
    covers=survivors=nodes=0
    for a,b in zip(rows,phys):
        tag,orbit,ori,*vs=a.split();idx,r,num,vis,remaining=map(int,b.split())
        assert tag=='C' and int(ori)>0 and idx==int(orbit) and len(vs)==r
        assert 0<=idx<len(q) and int(q[idx].split()[0]) in (6,7,8)
        covers+=num;survivors+=remaining;nodes+=vis
    report=dict(pin=PIN,cutoff=str(L),quotient_rank_scope=[6,7,8],quotient_orbits=dict(ranks),
                high_postminor_spaces=int(n),high_oriented_spaces=len(phys),physical_graphs=covers,
                physical_nodes=nodes,surviving_physical_orientations=survivors,hashes={name:sha256((folder/name).read_bytes()).hexdigest() for name in ('quotients.data','high.data','physical.data')})
    print(json.dumps(report,sort_keys=True),flush=True)
    (folder/'result.json').write_text(json.dumps(report,sort_keys=True)+'\n')
    assert survivors==0,'A surviving physical orientation needs further pricing.'
if __name__=='__main__':
    run(Path(sys.argv[1]).resolve())
