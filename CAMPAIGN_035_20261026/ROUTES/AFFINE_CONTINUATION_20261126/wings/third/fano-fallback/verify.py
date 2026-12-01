"""Recompute both marked maximum-line packets and cover all admissible common parameters."""
from fractions import Fraction as F
from hashlib import sha256
from math import floor,ceil
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile
import gzip,importlib.util,json,sys
HERE=Path(__file__).resolve().parent
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
T=F(201,320)
OLD=F(1571,2500)
PACKET='61a2cb858b1b926518b1d8e1c87b9bac33c0a04aa16ee73ed284ba8f5616d2aa'

def triangle(top,boxes):
    # For each closed A slab, cover [0,right endpoint] of U. This contains every U<=A.
    knots=sorted({0,top}|{s for a,b,u,v,*rest in boxes for s in (a,b)})
    assert knots[0]==0 and knots[-1]==top and top>0
    for x,y in zip(knots,knots[1:]):
        band=0
        for u,v in sorted((u,v) for a,b,u,v,*rest in boxes if a<=x<y<=b):
            assert 0<=u<=v<=top
            if u<=band:band=max(band,v)
        assert band>=y,(x,y,band)

def verify(experiments,profiles):
    assert __debug__ and len(profiles)==5
    ex=Path(experiments).resolve(strict=True);sys.path.insert(0,str(ex))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import r27_dense_sparse_transfer as transfer
    import r29_flat_fixed_difference as fixed
    import r29_maximum_line_hyperplanes as line
    import r27_sparse_marked_line as marked
    from r29_rooted_fano_deficits import rooted_rows
    for z in (native,base,fixed,line,marked,transfer):assert Path(z.__file__).resolve().parent==ex
    fn=HERE/'certificates.zip';assert sha256(fn.read_bytes()).hexdigest()==PACKET
    with ZipFile(fn) as packet:
        book=json.loads(packet.read('tiles.json'));assert book['pin']==PIN and F(book['target'])==T and F(book['previous_ceiling'])==OLD
        row={}
        for k,d in book['rows'].items():
            assert k.isidentifier();f=HERE/'rows'/(k+'.py');assert sha256(f.read_bytes()).hexdigest()==d
            spec=importlib.util.spec_from_file_location('westfano_'+k,f);mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod);row[k]=mod
        row['oracle'].projection=row['projection']
        source=fixed.Profiles(source=marked.Profiles());old=source.source.old
        m,n=F(173,200),F(347,400);D,W=fixed.D,fixed.W;lex=row['lex_rows'];density=row['density_rows']
        ctx=native.refined.prepare(*profiles,m,n,F(3,1000),25)
        assert [(t['p'],t['q']) for t in book['tiles']]==[('1017/2000','33/64'),('33/64','17/32')]
        all_values=[]
        for tile in book['tiles']:
            p,q=F(tile['p']),F(tile['q']);M,N,w,v= floor(m*D),ceil(n*D),floor(p*W/2),ceil(q*W/2)
            assert tile['inputs']==[M,N,w,v,D,W] and 3*D<=4*M<=4*N<=4*D and 2*M*M>=D*D and W//4<=w<=v<=W//2 and T>=F(5,8)
            assert transfer.joint.previous.high_only_available(F(M,D),T)
            top=line.maximum_deficit(M,N,v,T);assert top==tile['top'] and top<=D
            triangle(top,tile['cells']);parts=native.refined.rows_at(ctx,profiles[2],m,n,p,q,T);mat=native.refined.matrix(parts,m,n,p,q,T)
            mat=row['rich_core'].rich_system(mat,25,m,n,p,q,base,np,row['matched_rows'],row['count_rows'],lex,T)
            mat=density.augment(mat,m,n,p,q,lex);mat=row['tail_rows'].augment(mat,m,n,p,q,lex)
            mat=row['raw_rows'].augment(mat,25,m,n,p,q,lex,density);mat=row['budget_rows'].augment(mat,ctx[3],m,n,T)
            with patch.dict(sys.modules,{'matched_rows':row['matched_rows']}):mat=row['unsigned_pay'].augment(mat,25,m,n,p,q,T)
            mat=row['oriented_rows'].augment(mat,25,m,n,p,q,row['count_rows'],lex,density)
            for a,b,u,v1,expected,den,digest in tile['cells']:
                assert 0<=a<=b<=top and 0<=u<=v1<=b and isinstance(den,int) and den>0
                high=max(F(0),F(a,D)-1-n/2+2*T) if 2*b<=3*M-2*D else F(0)
                assert high==0
                # For native level 25 the graph-adapter augmentation is empty.
                system=row['projection'].append_global(mat,row['projection'].pair_rows(F(a,D)))
                system=row['kernel_pair_charge'].augment(system,25,m,n,p,q,F(a,D))
                rr,bb=transfer.comparisons(M,N,a,b,w,v,old.fano(M,N),old.exterior(M,N,a,b),high_only=True,target=T)
                rooted_rows(rr,bb,p,q,F(a,D));bank=dict(source.bounds(M,N,a,b,u,v1))
                bank.update({(j,F(1),d):value for (j,d),value in source.source.bounds(M,N,a,b,u,v1)[17].items()})
                fi=row['oracle'].inputs(rr,bb,bank,p,q,m,n,F(a,D),F(u,D),F(v1,D))
                system=row['fano_aux'].augment(system,fi,m,n)
                system=row['fano_common'].augment(system,fi,m,n,T,OLD,row['common_local'],row['fano_aux'])
                raw=packet.read('duals/'+digest+'.json.gz');assert sha256(raw).hexdigest()==digest
                with patch.object(base,'MULTIPLIER',den):val=base.certify(system,json.loads(gzip.decompress(raw)))
                assert val==F(expected)<=T;all_values.append(val)
        return dict(pin=PIN,target=str(T),max_upper=str(max(all_values)),closed_domain=['173/200','347/400','1017/2000','17/32'],leaf_count=len(all_values),counts={'fano':len(all_values)})
