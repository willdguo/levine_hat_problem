"""Replay signed objectives with q-4n high/low classification and a maximizing modified anchor."""
from collections import Counter
from fractions import Fraction as F
import argparse
import json
from pathlib import Path

from r24_anchor_verify import flags,linear_group
from r24_flat_verify import lift,physical,SIMPLEX
from r26_dense_conditional import constraints,parity_rows
from r26_dense_declare_low import CAP,END,EXTRA,LAM,ROOT,SIGNED,SIGNED_THREE,SIGNED_TWO,START,STORE,SUPPLEMENT,missing,weights
from r26_dense_outer_clip import tilted_line
from r26_inverse_overlap import canonical_space,local_spaces,permute_word
from r26_signed_anchor_four import discover,parity_low_normals,valid

ALPHA=F(4)
DATA=Path(__file__).with_suffix('.json')


def tasks(physical_test=physical):
    group=linear_group();critical=set(local_spaces());perms={}
    catalog=json.loads((ROOT/'r24_flat_certificates.json').read_text())
    marked=set(json.loads(SIGNED.read_text()))
    for key,tag in catalog.items():
        if tag in ('signed','no-cover'):continue
        basis=tuple(map(int,key.split(',')))
        if not physical_test(basis):continue
        words=[lift(e) for e in basis]+[SIMPLEX[i] for i in (1,2,4,8)]
        for a,pairs,chosen in flags(basis,group):
            if len(chosen) not in (2,3):continue
            high={x for j in chosen for x in pairs[j]}
            for h in range(1,16):
                outside=[v for v in range(16) if (v&h).bit_count()%2]
                if a in outside or not high.issubset(outside):continue
                name=f'{key}/{a}/{h}';label=name+'/'+','.join(map(str,chosen))
                if name in marked:
                    assert name in (SIGNED_TWO if len(chosen)==2 else SIGNED_THREE)
                    kind='signed'
                else:
                    if (a,h) not in perms:
                        choices=group[(group[:,a]==1)&(group[:,outside]>=8).all(axis=1)]
                        assert len(choices)==192
                        perms[a,h]=choices[0]
                    ref=canonical_space(permute_word(x,perms[a,h]) for x in words)
                    kind='critical' if ref in critical else ('extra' if label==EXTRA else 'ordinary')
                yield basis,a,h,pairs,chosen,label,kind


def verify(generate=False):
    ordinary=json.loads(STORE.read_text());prev=json.loads(SUPPLEMENT.read_text())
    new={} if generate else json.loads(DATA.read_text())
    used=set();count=Counter()
    for basis,a,h,pairs,chosen,label,kind in tasks():
        k=len(chosen);count[k,kind]+=1
        if kind in ('signed','critical'):continue
        rows=parity_rows(basis);lead=F(int(rows.sum(2).max(1).sum()),len(rows))
        nr,rb=constraints(a,pairs,chosen);pl=parity_low_normals(basis,a,pairs)
        assert all(j-17 not in chosen for j in pl)
        extra=kind=='extra'
        for lam in ((LAM,F(1,2)) if extra else (LAM,)):
            hk,ck=weights(a,h,pairs,chosen,lam)
            key=f'{lam}/{label}'
            lines=[] if extra else [((lead+2)/16,-F(1,8)),(1-F(k,8),-F(1,2)+F(3*k,16)),(F(3,4),-F(1,8))]
            def test(rec):
                t=F(rec[0]);z=[F(rec[1].get(str(i),0)) for i in range(24)]
                if (not extra or t==0) and valid(z,t,nr,a,hk,ck,4-k,lam,pl,ALPHA):
                    lines.append(tilted_line(rows,nr,rb,a,hk,ck,4-k,lam,z,t))
            for source in (ordinary,prev,new):
                for rec in source.get(key,[]):test(rec)
            if key in new:used.add(key)
            target=F(3,4)-lam/16 if extra else CAP
            slope=-F(1,8) if extra else F(0)
            while (m:=missing([(x,y-slope) for x,y in lines],START,END,target)) is not None:
                assert generate,(key,m)
                z,t=discover(rows,nr,rb,a,hk,ck,k,lam,m,pl,ALPHA)
                rec=[str(t),{str(i):str(v) for i,v in enumerate(z) if v}]
                assert rec not in new.get(key,[]) and (not extra or t==0)
                test(rec)
                assert min(x+(y-slope)*m for x,y in lines)<=target,(key,m)
                new.setdefault(key,[]).append(rec);used.add(key)
    assert sum(count.values())==2727 and count[2,'critical']==14 and count[3,'critical']==6
    assert count[3,'extra']==1 and count[2,'signed']==12 and count[3,'signed']==6
    assert used==set(new)
    if generate:DATA.write_text(json.dumps(new,separators=(',',':'))+'\n')
    print('Verified downward numerical marks with alpha=4:',dict(count),'supplemental:',len(new),flush=True)


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--generate',action='store_true')
    verify(ap.parse_args().generate)
