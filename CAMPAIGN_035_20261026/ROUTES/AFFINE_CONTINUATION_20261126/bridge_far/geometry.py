"""Construct new geometric candidate boxes without assuming any changed score bound."""
from fractions import Fraction as F

OLD=F(1571,2500)
TARGET=F(62839999,100000000)
DELTA=OLD-TARGET
FAR_HI=9457


def adjusted(band,rows):
    thin=F(1,2)+4*(OLD-F(313,500))
    old_paid={F(17,4)-F(row['l'],10000)-4*OLD for row in rows}
    output=[]
    for row in rows:
        new=dict(row)
        if band=='far' and row['r']==9456:new['r']=FAR_HI
        p,q=F(row['p']),F(row['q'])
        if row['kind']=='thin':
            q=min(q,thin-4*DELTA)
        elif row['kind']=='paid':
            p=max(p,F(17,4)-F(row['l'],10000)-4*TARGET)
        else:
            if p==thin:p-=4*DELTA
            if q in old_paid:q=min(F(1),q+4*DELTA)
        if p<q:
            new['p'],new['q']=str(p),str(q)
            output.append(new)
    return output
