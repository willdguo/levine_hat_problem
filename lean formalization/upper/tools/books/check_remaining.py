"""Check the endpoint or arithmetic side of every remaining book diagram.

Run the two sides independently. A later invocation resumes at the first
unchanged source whose Lean object is absent. The final command checks
the unconditional theorem after both input families have been replayed.
"""
import argparse
import subprocess
import time
from assemble import make
from replay import current, replay, source, successors

def ordered(modules):
    unique = dict.fromkeys(modules)
    def cost(module):
        plan = []
        successors(module,set(),plan)
        return sum(source(n).stat().st_size for n in plan)
    return sorted(unique,key=cost)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('family',choices=['endpoints','numbers','theorem'])
    parser.add_argument('--after-object',metavar='MODULE',help='wait for an in-progress batch to finish first')
    parser.add_argument('--wait-inputs',action='store_true',help='join independent endpoint and numerical lanes before checking the conclusion')
    args=parser.parse_args()
    if args.after_object:
        while not current(args.after_object):
            time.sleep(15)
    records=make()
    if args.family=='theorem':
        if args.wait_inputs:
            while not all(current(endpoint) and current(numeric) for _,_,endpoint,numeric in records):
                time.sleep(15)
        replay(['Levine.BookPairProgress.Complete'])
    else:
        position=2 if args.family=='endpoints' else 3
        modules=ordered(row[position]for row in records)
        if args.family=='endpoints':
            modules=[f'Levine.BookPairProgress.EndpointGroup{k}'for k in range(2,6)]+modules
        print(args.family,len(modules),'modules',len([m for m in modules if current(m)]),'already checked',flush=True)
        failures=[]
        for module in modules:
            try:
                replay([module])
            except subprocess.CalledProcessError as error:
                print('Failed:', module, error, flush=True)
                failures.append(module)
        if failures:
            raise SystemExit('Failed groups: '+', '.join(failures))
