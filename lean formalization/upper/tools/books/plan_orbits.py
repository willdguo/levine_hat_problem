"""Compare direct integer checks with ticket-orbit representatives for unfinished rows."""
import argparse
from pathlib import Path
from assemble import make
from orbits import checked_ranges, compute, load, save
from replay import current, imports

def run(cache):
    cache.mkdir(exist_ok=True,parents=True)
    pending=[]
    for j,_,_,m in make():
        needed=sum(1 for k in imports(m)if 'BookPairInteger.' in k and not current(k))
        if needed:
            pending.append((needed,j))
    for _,j in sorted(pending,reverse=True):
        file=cache/f'row{j:04}.json.gz'
        if file.exists():
            r=load(file)
        else:
            r=compute(j)
            save(r,file)
        status=checked_ranges(j,r['original'])
        direct=r['original']-sum(status)
        moved=sum(not status[idx]for idx,_ in r['representatives'])
        print('plan',j,'original',direct,'representatives',moved,'saved',direct-moved,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('cache',type=Path)
    run(parser.parse_args().cache)
