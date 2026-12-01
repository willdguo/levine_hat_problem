"""Attribute nonzero augmented rows. Reprice a dual with optional rows zeroed."""
from pathlib import Path
import gzip
import model as m


def inspect(key,l,r,p,q,mode,width,system,cert,receipt_hash,method,native=None):
    if method in ('native','archive'):
        return {'nonzero_extra':[], 'native_mode':mode}
    if native is None:native=m.make(key,l,r,p,q,mode,width,rich=False)
    ng=len(native[0]);nl=[len(b) for b in native[2]];nc=len(native[4][1]);num_groups=len(nl)
    assert len(cert)==num_groups+3
    matched=(mode in (36,40,41));rich=(method in ('rich','density','extended'))
    ncount=2*len(m.count_rows.inequalities(p,q)) if rich else 0
    def global_family(i):
        if i<ng:return 'native'
        assert rich
        if i==ng:return 'thinning'
        if i<=ng+ncount:return 'kernel_count'
        if i<=ng+ncount+10:return 'lex'
        return 'density_lex_or_marked_tail' if method=='extended' else 'density_lex'
    def classify(part,i):
        if part==0:return global_family(i)
        if part==1:return 'native'
        if part==num_groups+2:
            if i<nc:return 'native'
            if matched and i<nc+36:return 'matched'
            assert method=='extended';return 'raw_mark_or_common_budget'
        j=part-2;before=nl[j]
        if i<before:return 'native'
        off=i-before
        if off==0:return 'conditional_paid'
        if matched and off<3:return 'matched'
        assert rich;return 'kernel_count'
    used={classify(part,i) for part,rows in enumerate(cert) for i,z in rows if z}-{'native'}
    result={'nonzero_extra':sorted(used), 'native_mode':mode}
    if 'matched' in used:
        test=[[v for v in rows if classify(part,v[0])!='matched'] for part,rows in enumerate(cert)]
        ub=m.base.certify(system,test)
        if ub<=m.T:
            folder=m.HERE/'simplified';folder.mkdir(exist_ok=True)
            new=gzip.compress(m.common.jsonbytes(test),mtime=0);name=receipt_hash+'.dual.json.gz'
            m.common.atomic(folder/name,new)
            result.update(without_matched=str(ub),simplified_file=name,simplified_sha=m.common.sha(new),simplified_extra=sorted(used-{'matched'}))
    return result
