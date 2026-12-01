from fractions import Fraction as F
from itertools import product
from math import factorial
signs=list(product((-1,1),repeat=3))
mixed=[w for w in signs if len(set(w))>1]
fg=lambda y:next(i for i in range(3) if y[i]==1 and y[(i+1)%3]==-1)
gg=lambda x:next(i for i in range(3) if x[i]==1 and x[(i-1)%3]==-1)
omitted=[[i for i,x in enumerate(mixed) if y[gg(x)]*x[fg(y)]<0] for y in mixed]
assert sorted(omitted)==[[i] for i in range(6)]
L=F(16591,5148);d=F(13,4)-L;k=13*d/32
assert 6*k+F(3,176)==F(1,12)
assert L-F(3)-F(13,64)>d/3
assert 65**44 <2*64**44
print('omitted',omitted,'basic entropy cutoff',L)
# Choose lambda*u = 5 log 2.
d=F(3,100);L=F(13,4)-d;k=13*d/32
assert 33**45<4*32**45
lmin=F(45,2)*(F(1,12)-5*k)
theta=k*F(41,10)
assert sum(F(31,10)**j/factorial(j) for j in range(14))>1/(4*k)
goal=L/8-F(13,128)
assert F(3,16)-lmin*(F(1,4)-theta)<goal**2
# Slope comparison over all eligible true eta.
assert F(1,4)+F(45,8)*(F(1,4)-theta)>2*goal
assert L-3-F(13,64)>d/3
print('hybrid cutoff',L,'light mass when eta=0 at least',lmin)
