import json
from math import comb
from pathlib import Path

folder=Path(__file__).resolve().parent
output=folder/'counts_v1.json'
assert not output.exists()
A=[[0]*31 for _ in range(16)]
A[0][0]=1
for m in range(15):
    for c in range(2,2*m+3):
        A[m+1][c]=c*(c-1)*A[m][c]+2*(c-1)*A[m][c-1]+A[m][c-2]
bell=[1]
for n in range(30):
    bell.append(sum(comb(n,k)*bell[k] for k in range(n+1)))
for m in range(16):
    assert sum(A[m])==sum((-1)**j*comb(m,j)*bell[2*m-j] for j in range(m+1))
C=[[0]*31 for _ in range(16)]
for m in range(1,16):
    for c in range(2,2*m+1):
        C[m][c]=A[m][c]-sum(comb(m-1,s-1)*C[s][j]*A[m-s][c-j]
                           for s in range(1,m) for j in range(2,min(c,2*s)+1))
        assert C[m][c]>=0
        if c>m+1: assert C[m][c]==0
assert C[15][16]==2**67
result={'status':'complete','mathematical_status':'self-audited counts only',
        'all_separated':sum(A[15]),'all_separated_by_classes':A[15],
        'connected_all_separated':sum(C[15]),'connected_by_classes':C[15],
        'connected_five_to_sixteen':sum(C[15][5:17]),
        'connected_sixteen_class_trees':2**67,'Bell30':bell[30],
        'all_pair_counts':A,'connected_pair_counts':C}
output.write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({k:v for k,v in result.items() if k not in ('all_pair_counts','connected_pair_counts')}))
