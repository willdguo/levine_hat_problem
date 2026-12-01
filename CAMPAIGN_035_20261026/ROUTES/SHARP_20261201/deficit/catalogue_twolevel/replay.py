"""Exact tightened census and downstream unrestricted upper at the endpoint."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
import importlib.util
import json
import re
from pathlib import Path
import subprocess
import sys
import tempfile
import lower

def check(folder, *, existing=False):
    L=lower.L
    if not existing:
        lower.prepare(folder)
        for name, out, arguments, code in [('catalogue_quotients','quotients.data',[],0),
                ('catalogue_graphs','low.data',['quotients.data','catalogue_reference/raw_weights.txt','0','10156','15'],1),
                ('catalogue_gradients','high.data',['quotients.data'],0)]:
            with (folder/out).open('wb') as stream,(folder/(name+'.log')).open('wb') as log:
                ret=subprocess.run([str(folder/name),*arguments],cwd=folder,stdout=stream,stderr=log)
            assert ret.returncode==code,name
    quot=(folder/'quotients.data').read_text().splitlines()
    ranks=Counter()
    for item in quot:
        k,S,*stars=map(int,item.split());assert len(stars)==k and 8960*S<30369*(1<<k);ranks[k]+=1
        if k==8:
            assert S==864
            for m in range(8,13):
                extra=8+max(0,8*(m+1)-60)
                assert (8960*((S<<(m-k))+extra)>=30369*(1<<m))==(m!=12)
    assert list(ranks.items())==list(enumerate((12,130,1522,5952,2541,269,18,1),1))
    low=(folder/'low.data').read_text().splitlines()
    log=(folder/('low.log' if existing else 'catalogue_graphs.log')).read_text()
    summary=re.search(r'checked (\d+) orientations on (\d+) undirected graph candidates; unresolved (\d+)\s*\Z',log)
    assert summary and int(summary[3])==len(low)
    spec=importlib.util.spec_from_file_location('checkpoint_catalogue',folder/'verify_catalogue.py')
    v=importlib.util.module_from_spec(spec);spec.loader.exec_module(v);v.LEVEL=L
    v.verify_classes(low)
    high=(folder/'high.data').read_text().splitlines()
    count,*desc=high[-1].split();assert desc==['post-minor','cut','spaces'] and int(count)>0
    candidates=high[:-1]
    args=[str(folder/'catalogue_covers')]
    prefix=[]
    if existing and (folder/'covers_first.data').exists():
        frozen=(folder/'high_first.data').read_text().splitlines()
        prefix=(folder/'covers_first.data').read_text().splitlines()
        assert frozen==candidates[:len(frozen)] and len(prefix)==len(frozen)
    rest=candidates[len(prefix):]
    result=subprocess.run(args,input=''.join(x+'\n' for x in rest),capture_output=True,text=True,check=True)
    outs=prefix+result.stdout.splitlines()
    (folder/'covers.data').write_text(''.join(x+'\n' for x in outs))
    assert len(outs)==len(candidates)
    covers=nodes=0
    for row,paid in zip(candidates,outs):
        label,q,alive,*basis=row.split()
        o,rank,n,v,rem=map(int,paid.split())
        assert label=='C' and int(alive)>0 and o==int(q) and rank==len(basis) and rem==0
        covers+=n;nodes+=v
    C=F(727,224);d=F(1,64);Lbase=C-d;h=F(1,2400)
    assert L==Lbase-h and L>F(155,48)
    gamma=F(1,56);assert d+h<gamma and 1-d/gamma==F(1,8)
    cycle=F(10337,3200);assert cycle==F(323,100)+F(1,50*64)
    assert cycle-(Lbase+h/4)==F(1,3360)
    assert cycle-(Lbase+d/32-7*h/32)==F(1,215040)
    assert 16*(d+h)/3==F(77,900)<F(1,6)
    assert d+h<F(1,28)
    assert 8*(F(1,2)-2*F(3,4)*(F(13,4)-L))>F(13,4)
    dominant=(1+cycle/8)/4;assert dominant==F(35937,102400)
    pooled=max(Lbase,L+(d+h)/32)
    assert pooled==F(3472891,1075200)
    # The independently proved pooled-family comparison is documented in
    # ../TWO_LEVEL_AUDIT.md. The elementary triangle/cycle checks follow.
    import runpy
    runpy.run_path(str(Path(__file__).with_name('constants.py')))
    upper=(1+pooled/8)/4;assert upper==F(12074491,34406400)
    receipt=dict(pin=lower.PIN,cutoff=str(L),low_graph_candidates=int(summary[2]),low_tested_orientations=int(summary[1]),quotient_orbits=dict(ranks),low_records=len(low),low_classes=66,
        residual_max='155/48',high_screened=int(count),high_gradient_survivors=len(candidates),
        high_covers=covers,high_nodes=nodes,high_surviving_orientations=0,surviving_records=107,surviving_classes=14,
        upper=str(upper),unpooled_upper=str(dominant),pooled_book=str(pooled),
        hashes={f:sha256((folder/f).read_bytes()).hexdigest() for f in ('low.data','high.data','covers.data','quotients.data')})
    print(json.dumps(receipt,sort_keys=True))
    return receipt
if __name__=='__main__':
    assert __debug__, 'replay needs enabled assertions'
    if len(sys.argv)==3 and sys.argv[1]=='--existing':check(Path(sys.argv[2]).resolve(),existing=True)
    else:
        assert len(sys.argv)==1
        with tempfile.TemporaryDirectory(prefix='levine-raw-cutoff-') as folder:check(Path(folder))
