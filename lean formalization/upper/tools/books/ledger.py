"""Read the packed original ledger without changing its order."""
from functools import lru_cache
from collections import Counter
import re
from pathlib import Path
from assemble import base, ledger, source, checked_numbers

@lru_cache(maxsize=3)
def _text(module):
    return source(module).read_text()

def cells(j):
    text=_text(ledger[f'{j:04}'])
    label=f'ledger{j:04}'
    body=re.search(r'def '+label+r' : PriceSearch.PriceLedger where(.*?)(?=\n(?:end |private def|def )|\Z)',text,re.S)[1]
    n=1+int(re.search('last := (\d+)',body)[1])
    jointCount=int(re.search('jointCount := (\d+)',body)[1])
    def array(field):
        m=re.search(r'\bdef '+label+'_'+field+r' : Array Nat := #\[(.*?)\]',text,re.S)
        if not m:return None
        return [int(word,0) for word in re.findall(r'0x[0-9a-fA-F]+|\b\d+\b',m[1])]
    singles=array('singles')
    if 'jointTree := some' in body:
        joint=[]
        for key,rows in re.findall(r'\bdef '+label+r'_packets_(\d+) : PriceSearch.PacketTree := ([^\n]+)',text):
            joint.extend(int(t,0)for t in re.findall(r'\.leaf (0x[0-9a-f]+|\d+)\b',rows))
        if not joint:
            block=re.search(r'\bdef '+label+r'_index : PriceSearch.PacketTree := ([^\n]+)',text)[1]
            joint=[int(v,0)for v in re.findall(r'\.leaf (0x[0-9a-f]+|\d+)\b',block)]
    else:joint=array('joints') or []
    assert len(joint)>=(jointCount+15)//16,(j,jointCount,len(joint))
    origin=[]
    sw=n*n+n+1
    for k in range(8*sw):
        z=(singles[k//32]>>(36*(k%32)))%(1<<36)
        s=k//sw;a=min((k%sw)//n,n);c=(k%sw)-a*n;b=c+(c>=a)
        origin.append((((s,a,b),),(z>>24)%256,128*((z%16777216)-2097152)))
    for k in range(jointCount):
        z=(joint[k//16]>>(128*(k%16)))%2**128
        tag=z>>35;u=[]
        while tag!=1 and len(u)<8:
            u.append(((tag>>8)%8,(tag>>4)%16,tag%16));tag>>=11
        assert tag==1,(j,k,tag)
        origin.append((tuple(u),(z>>24)%256,128*((z%16777216)-2097152)))
    return n,origin

if __name__=='__main__':
    import sys
    for j in map(int,sys.argv[1:]):
        n,s=cells(j);cnt=Counter((len(ts),p)for ts,p,c in s);groups=Counter((ts[:-1],ts[-1][0],p)for ts,p,c in s)
        print(j,n,len(s),'edges',Counter(len(ts)for ts,p,c in s),'groups',len(groups), 'large fraction', sum(v for v in groups.values() if v>=4)/len(s))
