"""Linear changes of the four character coordinates used in the graph search."""
import numpy as np

generators=[(19660,4369,8738,1),(25057,1542,6168,2),(30727,120,1920,4),(6553,8738,17476,1)]

def gl():
 base=tuple(1<<i for i in range(15))
 elements=[base];words=[[]];seen={base}
 for q,w in zip(elements,words):
  for g,(f,l,h,step) in enumerate(generators):
   mv=tuple((x&f)|((x&l)<<step)|((x&h)>>step) for x in q)
   if mv not in seen:seen.add(mv);elements.append(mv);words.append(w+[g])
 def table(i):
  v=np.zeros((len(elements),32),np.int32);a=np.array(elements,np.int32)
  for s in range(1,32):
   b=s&-s;v[:,s]=v[:,s^b]^a[:,i+b.bit_length()-1]
  return v
 return [table(i) for i in [0,5,10]],words
tabs,rot=gl()
def move(stars,indices):
 star=np.array(stars,np.int32);return tabs[0][indices[:,None],star&31]^tabs[1][indices[:,None],star>>5&31]^tabs[2][indices[:,None],star>>10]
