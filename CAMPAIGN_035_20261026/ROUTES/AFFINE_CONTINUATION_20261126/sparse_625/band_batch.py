"""Single-worker launch of bounded, restartable sparse band searches from a manifest."""
import argparse
from fractions import Fraction as F
import gzip
import json
import os
from pathlib import Path
import pickle
import sys
import time

for name in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','MKL_NUM_THREADS'):
    os.environ[name]='1'
sys.dont_write_bytecode=True


def run():
    ap=argparse.ArgumentParser()
    ap.add_argument('experiments',type=Path)
    ap.add_argument('manifest',type=Path,help='JSON list of [left,right] rational pairs covering the intended domain')
    ap.add_argument('output_dir',type=Path)
    ap.add_argument('--limit',type=int,default=12000)
    ap.add_argument('--search',action='store_true',help='default is exact proof replay with freshly reconstructed profiles')
    ap.add_argument('--fixed-cache',type=Path)
    ap.add_argument('--small-cache',type=Path)
    ap.add_argument('--flags-cache',type=Path)
    ap.add_argument('--charts-cache',type=Path)
    ap.add_argument('--enhanced',action='store_true',help='include relative score, orientation caps and the new maximum-line prices')
    ap.add_argument('--grid4',type=int,default=0)
    args=ap.parse_args()
    assert __debug__ and (args.search or not any((args.fixed_cache,args.small_cache,args.flags_cache,args.charts_cache)))
    args.output_dir.mkdir(parents=True,exist_ok=True)
    experiments=args.experiments.resolve()
    sys.path.insert(0,str(experiments))
    import r27_sparse_marked_line as native
    import r28_flat_small_prices as price
    import flag_bank
    import endpoint
    def get(cache,builder):
        if args.search and cache:
            return pickle.loads(cache.read_bytes())
        return builder()
    source=get(args.fixed_cache,native.Profiles)
    if args.search and args.fixed_cache:source=source.source
    values=(source,get(args.small_cache,price.source_tables),get(args.flags_cache,flag_bank.build))
    if args.enhanced:
        import total_line_prices
        records=json.loads(gzip.decompress(Path(__file__).with_name('exception_maxline_duals.json.gz').read_bytes()))
        charts=get(args.charts_cache,lambda:native.types_and_charts()[2])
        values=(*values,total_line_prices.prices(charts,values[2][1],records))
    bands=json.loads(args.manifest.read_bytes())
    info=[]
    for l,r in bands:
        a,b=F(l),F(r);assert a<b
        key=f'{a.numerator}_{a.denominator}__{b.numerator}_{b.denominator}'
        cert=args.output_dir/(key+'.json.gz')
        if cert.exists():
            prev=json.loads(gzip.decompress(cert.read_bytes()))
            assert list(map(F,prev['band']))==[a,b]
            if args.search and not prev['state']['open']:
                info.append((key,prev['state']));continue
        ar=['endpoint.py',str(experiments),str(cert),'--band',str(a),str(b),
            '--small','--physical','--coupled','--joint','--limit',str(args.limit)]
        if args.enhanced:ar.extend(['--density-axis','--relative','--total-prices','--balanced'])
        if args.grid4:ar.extend(['--grid4',str(args.grid4)])
        if args.search:
            ar.append('--search')
            if cert.exists():ar.extend(['--resume',str(cert)])
        else:
            assert cert.is_file() and not prev['state']['open']
        print('Band',a,b,flush=True);old=sys.argv;sys.argv=ar
        try:endpoint.run(values)
        finally:sys.argv=old
        state=json.loads(gzip.decompress(cert.read_bytes()))['state']
        info.append((key,state))
        (args.output_dir/('progress.json' if args.search else 'verify-progress.json')).write_text(
            json.dumps(info,indent=2)+'\n')
    if not args.search:print('All listed verification calls passed.',flush=True)


if __name__=='__main__':run()
