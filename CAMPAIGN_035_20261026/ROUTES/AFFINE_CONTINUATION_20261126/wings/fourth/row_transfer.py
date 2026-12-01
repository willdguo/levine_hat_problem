"""Map previously priced inequalities to nearby coefficient rows under a new premise.

This produces candidate multipliers. Only exact evaluation in the new system is a certificate.
"""
import numpy as np

def groups(rows,with_sign=True):
    # The positive/negative support is independent of scale and stable for the common native rows.
    if with_sign:return np.packbits(np.column_stack((rows>0,rows<0)),axis=1)
    return np.packbits(rows!=0,axis=1)

def match(old,new,weighted,scale_rows=False):
    if not weighted:return []
    assert old.shape[1]==new.shape[1]
    out={};active=[(i,w) for i,w in weighted if w and i<len(old)]
    if not active or not len(new):return []
    # Most rows stay at their original location. No normalisation is necessary in that case.
    needed=[]
    for i,w in active:
        if i<len(new) and np.array_equal(old[i],new[i]):out[i]=out.get(i,0)+w
        else:needed.append((i,w))
    if not needed:return [[i,w] for i,w in sorted(out.items()) if w]
    oldsig=groups(old[[i for i,_ in needed]])
    newsig=groups(new)
    by_sign={}
    for j,sig in enumerate(newsig):by_sign.setdefault(sig.tobytes(),[]).append(j)
    by_nz={}
    for j,sig in enumerate(groups(new,False)):by_nz.setdefault(sig.tobytes(),[]).append(j)
    for (i,w),sig in zip(needed,oldsig):
        pool=by_sign.get(sig.tobytes())
        if not pool:pool=by_nz.get(np.packbits(old[i]!=0).tobytes())
        if not pool:pool=list(range(max(0,min(i,len(new)-1)-96),min(len(new),i+97)))
        if not pool:continue
        cand=np.asarray(pool,dtype=int)
        source=old[i].astype(float)
        scales=np.maximum(1<<16,np.max(np.abs(source))/16+np.abs(source))
        a=source/scales
        b=new[cand].astype(float)/scales
        if scale_rows:
            # Comparing directions identifies the same support under a change of denominator.
            # Only these discovery weights depend on the floating least-squares factor.
            norm=np.einsum('ij,ij->i',b,b)
            alpha=np.divide(b@a,norm,out=np.ones(len(cand)),where=norm>0)
            alpha=np.clip(alpha,1/64,64)
        else:
            alpha=np.ones(len(cand))
        errors=np.sum(np.abs(b*alpha[:,None]-a),axis=1)
        tied=np.flatnonzero(errors==errors.min())
        best=min(tied,key=lambda k:abs(cand[k]-i))
        j=int(cand[best]);value=round(w*float(alpha[best]))
        out[j]=out.get(j,0)+value
    return [[i,w] for i,w in sorted(out.items()) if w]

def map_certificate(old,new,cert,scale_rows=False):
    a,ar,ab,at,(ac,ax),_=old;b,br,bb,bt,(bc,bx),_=new
    if a.shape[1]!=b.shape[1] or ab[0].shape[1]!=bb[0].shape[1]:return None
    first=match(np.column_stack((a,ar)),np.column_stack((b,br)),cert[0],scale_rows)
    equality=[[i,w] for i,w in cert[1] if i<b.shape[1]-1]
    block=[]
    for j,row in enumerate(bb):
        i=j*len(ab)//len(bb)
        block.append(match(ab[i],row,cert[i+2],scale_rows))
    # Cross rows are shared across groups. Retain representative groups in their relative order.
    fs=sorted({0,len(ab)//4,len(ab)//2,3*len(ab)//4,len(ab)-1})
    oldcross=np.column_stack([ax]+[ac[i] for i in fs])
    newcross=np.column_stack([bx]+[bc[min(len(bb)-1,i*len(bb)//len(ab))] for i in fs])
    cross=match(oldcross,newcross,cert[-1],scale_rows)
    return [first,equality,*block,cross]
