"""Replay the full regular-book proof with a single shared large-import slot.

The arithmetic lane checks the original pure integer shards. The orbit lane
checks the selected reduced ledgers. The proof lane checks every remaining
declaration as soon as its imports are available.
"""
import argparse
import time
from assemble import make
from check_orbits import verify
from replay import arithmetic_only,current,imports,object_file,replay,source,successors

final='Levine.BookPairProgress.Complete'
orbit_rows=[1,4,8131,2922,8227]

def pending():
    work=[]
    successors(final,set(),work)
    return work

def proof_cost(module):
    if 'BookPairProgress.Orbits.' in module and module.endswith(('.Bank','.Complete')):
        return (-1,source(module).stat().st_size)
    if 'BookPairPriceArithmetic.ReadyPart' in module:
        return (0,source(module).stat().st_size)
    if 'BookPairProgress.Orbits.' in module:
        return (1,source(module).stat().st_size)
    if 'BookPairProgress.Settled.' in module or module==final:
        return (2,source(module).stat().st_size)
    return (3,source(module).stat().st_size)

def run(lane):
    make()
    if lane=='orbits':
        verify(orbit_rows,'pure')
    elif lane=='arithmetic':
        tasks=[m for m in pending() if 'BookPairProgress.Orbits.' not in m and arithmetic_only(m)]
        def prior_worker(m):
            obj=object_file(m)
            return any(obj.parent.glob(obj.stem+'.*.part.olean'))
        for module in sorted(tasks,key=prior_worker):
            replay([module])
    else:
        waiting=0
        while not current(final):
            ready=[m for m in pending() if not arithmetic_only(m) and all(current(i) for i in imports(m))]
            if ready:
                replay([min(ready,key=proof_cost)])
                waiting=0
            else:
                if not waiting:
                    print('Waiting for the next checked set of elementary inputs.',flush=True)
                waiting+=1
                time.sleep(15)
                if waiting%8==0:
                    make()
        print('Verified unconditional regular-book bound:',final,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('lane',choices=['arithmetic','orbits','proof'])
    parser.add_argument('--after-object',metavar='MODULE')
    args=parser.parse_args()
    if args.after_object:
        while not current(args.after_object):time.sleep(5)
    run(args.lane)
