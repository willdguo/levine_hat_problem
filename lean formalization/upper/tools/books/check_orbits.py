"""Replay the arithmetic and the backwards ledger references of price orbits."""
import argparse
import time
from assemble import module
from replay import current,imports,replay,source

def verify(rows,family):
    for j in rows:
        directory=source(f'Levine.BookPairProgress.Orbits.Row{j:04}.Complete').parent
        prefix=f'Levine.BookPairProgress.Orbits.Row{j:04}'
        checked=[source(name)for name in imports(prefix+'.Complete') if name.startswith(prefix+'.Checks')]
        numbers=[source(name)for name in imports(prefix+'.Bank') if name.startswith(prefix+'.Direct')]
        if family=='numbers':
            files=numbers
        elif family=='references':
            files=checked
        elif family=='pure':
            files=checked+numbers
        else:
            files=[directory/'Complete.lean']
        if not files:
            raise ValueError(f'No {family} inputs generated for row {j}')
        print('row',j,family,len(files),'modules',flush=True)
        replay([module(f) for f in files])

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('family',choices=['numbers','references','pure','theorem'])
    parser.add_argument('rows',nargs='+',type=int)
    parser.add_argument('--after-object',metavar='MODULE')
    args=parser.parse_args()
    if args.after_object:
        while not current(args.after_object):time.sleep(10)
    verify(args.rows,args.family)
