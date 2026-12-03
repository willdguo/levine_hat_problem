"""Group remaining price representatives by the data before one directed edge."""
import argparse
from collections import Counter,defaultdict
import heapq
from pathlib import Path
from ledger import cells
from orbits import load,checked_ranges

def batches(n,tickets,positions,threshold):
    candidates=defaultdict(list)
    for idx in positions:
        ts,p,_=tickets[idx]
        # Single tickets use the ledger's implicit position encoding.
        if len(ts)<2:
            continue
        for pos,(u,a,b) in enumerate(ts):
            prefix=tuple(sorted(ts[:pos]+ts[pos+1:]))
            candidates[prefix,u,p].append((idx,pos))
    keys=list(candidates)
    queue=[(-len(candidates[key]),index)for index,key in enumerate(keys)]
    heapq.heapify(queue)
    open_set=set(positions)
    groups=[]
    while queue:
        neg,index=heapq.heappop(queue)
        if -neg<threshold:
            break
        key=keys[index]
        rows=[x for x in candidates[key]if x[0]in open_set]
        if len(rows)!=-neg:
            if len(rows)>=threshold:
                heapq.heappush(queue,(-len(rows),index))
        else:
            groups.append((key,rows))
            open_set.difference_update(i for i,_ in rows)
    return groups,sorted(open_set)

def report(j,path,threshold):
    n,tickets=cells(j)
    known=checked_ranges(j,len(tickets))
    orbits=load(path/f'row{j:04}.json.gz')
    reps=[i for i,_ in orbits['representatives']if not known[i]]
    groups,left=batches(n,tickets,reps,threshold)
    print(j,'needed',len(reps),'direct',len(left),'groups',len(groups),'group tickets',
          len(reps)-len(left),'largest',[len(x[1])for x in groups[:6]],flush=True)
    return groups,left

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('cache',type=Path)
    parser.add_argument('rows',nargs='+',type=int)
    parser.add_argument('--minimum',type=int,default=12)
    args=parser.parse_args()
    for j in args.rows:report(j,args.cache,args.minimum)
