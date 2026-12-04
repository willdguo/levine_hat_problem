from termanalyze import *
from itertools import permutations
from scipy.optimize import linprog
from scipy.sparse import hstack,kron,eye,csr_matrix,vstack
from fractions import Fraction
from math import lcm,gcd
from functools import reduce
rows=json.loads((d/'targetanalysis.json').read_text())
for row in rows:
 for z in row['fails']:
  s=row['stars'];_,_,c,neg=local(s);n=len(c)//2
  matrix=bits(c[:n,None]&(neg[:n,None]^O[z]^qs),15)@M.T
  # Exact integer evaluation of every discovered upper price.
  N=n
  hg=kron(eye(N),np.ones((16,1)),format='csr')
  sc=matrix.reshape(-1,15)
  obj=np.r_[np.zeros(15),np.ones(N),-np.ones(N)]
  A=vstack([hstack([sc,-hg,csr_matrix(hg.shape)]),hstack([-sc,csr_matrix(hg.shape),hg])],format='csr')
  res=linprog(obj,A_ub=A,b_ub=np.zeros(32*N),A_eq=np.r_[np.ones(15),np.zeros(2*N)][None,:],b_eq=[1],method='highs')
  fs=[Fraction(float(x)).limit_denominator(10000) for x in res.x[:15]];l=lcm(*(x.denominator for x in fs));w=np.array([int(x*l) for x in fs])
  t=matrix@w;pass_=5*(t.max(1)-t.min(1)).sum()<=16*N*w.sum()
  print('term',row['targets'], 'z',z,'B=',res.fun/N,'price',pass_,w.tolist(),flush=True)
  if pass_:row.setdefault('extra',{})[z]=list(map(int,w))
(d/'targetprices.json').write_text(json.dumps(rows))
