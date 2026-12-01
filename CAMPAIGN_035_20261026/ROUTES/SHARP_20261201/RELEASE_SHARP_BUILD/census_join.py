"""Check exactly which high-rank physical covers were sent to recovery."""
from pathlib import Path
import json

def check(census):
    shards=Path(census)/'shards'
    positive=[]
    tested=0
    for rank,receipt_name in ((6,'rank6-receipt.json'),(7,'receipt.json')):
        numbers=[]
        for path in sorted(shards.glob(f'r{rank}-*/{receipt_name}')):
            receipt=json.loads(path.read_bytes())
            assert receipt['rank']==rank and receipt['first']<=receipt['last']
            numbers.extend(range(receipt['first'],receipt['last']+1))
            inputs=(path.parent/'exterior-pending.data').read_text().splitlines()
            outputs=(path.parent/'pending-covers.data').read_text().splitlines()
            actual=[]
            for inp,out in zip(inputs,outputs,strict=True):
                tag,orbit,active,*basis=inp.split()
                orbit,active=int(orbit),int(active)
                basis=list(map(int,basis))
                idx,physical_rank,covers,nodes,remaining=map(int,out.split())
                assert tag=='C' and active>0 and idx==orbit
                assert receipt['first']<=idx<=receipt['last']
                assert physical_rank==len(basis) and all(0<v<2**15 for v in basis)
                assert covers>=0 and nodes>=0 and remaining>=0
                if remaining:actual.append((idx,physical_rank,basis,remaining))
            if rank==6:
                expected=[(row['quotient'],row['physical_rank'],row['basis'],row['raw_orientations'])
                          for row in receipt['surviving_physical_spaces']]
            else:
                expected=[(row['index'],row['physical_rank'],row['basis'],row['orientations'])
                          for row in receipt['unpriced_spaces']]
            assert actual==expected
            positive.extend((path.parent.name,*row) for row in actual)
            tested+=len(inputs)
        assert sorted(numbers)==list(range(648 if rank==6 else 37))
    assert tested==537 and len(positive)==169
    assert {row[0] for row in positive}=={'r6-00240-00255'} and {row[1] for row in positive}=={251}
    assert sum(row[4] for row in positive)==1288
    print('Verified exact cover-to-recovery basis join:',tested,'covers tested,',len(positive),'positive spaces, 1288 orientations',flush=True)
    return tested,len(positive),sum(row[4] for row in positive)
