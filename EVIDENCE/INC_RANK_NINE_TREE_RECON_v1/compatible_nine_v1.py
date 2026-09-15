from itertools import combinations
from collections import Counter
import json

def dot(a,b):
    return (a&b).bit_count()%2

hist=Counter()
reps={}
for subset in combinations(range(1,16),9):
    compatible=set()
    for z in range(1,16):
        mask=sum(1<<i for i,a in enumerate(subset) if dot(a,z))
        sub=mask
        while True:
            compatible.add(sub)
            if sub==0: break
            sub=(sub-1)&mask
    count=len(compatible)
    hist[count]+=1
    if count not in reps:
        comp=sorted(set(range(1,16))-set(subset))
        reps[count]={'subset':subset,'complement':comp,'hyperplane_intersection_histogram':dict(Counter(sum(not dot(a,z) for a in comp) for z in range(1,16)))}
print(json.dumps({'histogram':dict(sorted(hist.items())),'representatives':reps},indent=2))
