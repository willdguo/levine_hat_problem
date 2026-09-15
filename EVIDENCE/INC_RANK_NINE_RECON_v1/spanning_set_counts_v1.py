from collections import Counter
from itertools import combinations
from time import monotonic
start=monotonic()
N=1<<15
q=[]
for z in range(1,16):
    q.append(sum(1<<(a-1) for a in range(1,16) if (a&z).bit_count()%2))
good=[0]*N
for Q in q:
    x=Q
    while True:
        good[x]=1
        if not x: break
        x=(x-1)&Q
sums=good.copy()
for i in range(15):
    for s in range(N):
        if s>>i&1: sums[s]+=sums[s^(1<<i)]
for k in [8,9,10]:
    hist=Counter(sums[s] for s in range(N) if s.bit_count()==k)
    print('size',k,'histogram',sorted(hist.items()))
    mx=max(hist)
    print('max',mx,'example',[i+1 for i in range(15) if next(s for s in range(N) if s.bit_count()==k and sums[s]==mx)>>i&1])
print('seconds',monotonic()-start)
