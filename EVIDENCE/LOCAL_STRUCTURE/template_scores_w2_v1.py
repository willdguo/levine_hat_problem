"""Exact finite template score certificate; execute only after root registration."""
import argparse
import json
from fractions import Fraction
from pathlib import Path

TEMPLATES = [
    [(0,1),(0,1),(2,3),(0,2),(1,2),(1,3),(0,3)],
    [(0,1),(0,1),(0,2),(0,3),(1,3),(1,3),(0,3)],
    [(0,1),(0,1),(2,3),(0,4),(1,4),(1,4),(0,4)],
    [(0,1),(0,2),(0,3),(0,4),(1,4),(2,4),(3,4)],
    [(0,1),(0,2),(0,3),(0,4),(1,4),(2,4),(4,5)],
]
BASES = [[1,2],[2,8],[1,2],[9,5,3],[41,5,3]]

def parity(n):
    return n.bit_count() % 2

def ordered(template, q):
    return [(v,u) if (q >> i) & 1 else (u,v)
            for i,(u,v) in enumerate(template)]

def score_record(t, q):
    edges = ordered(TEMPLATES[t], q)
    count = 1 + max(max(e) for e in edges)
    ranges = []
    maxima = []
    cut_records = []
    for s in range(1 << count):
        values = [sum(((s >> endpoint) & 1) * (parity(a & x) ^ b)
                      for a,(u,v) in enumerate(edges,1)
                      for b,endpoint in enumerate((u,v))) for x in range(8)]
        maxima.append(max(values))
        ranges.append(max(values) - min(values))
        cross = [a for a,(u,v) in enumerate(edges,1)
                 if ((s >> u) ^ (s >> v)) & 1]
        constants = [b for a,(u,v) in enumerate(edges,1)
                     for b,endpoint in enumerate((u,v))
                     if a in cross and ((s >> endpoint) & 1)]
        d = 0
        for a in cross:
            d ^= a
        cut_records.append({'s':s,'frequencies':cross,'D':d,
                            'kappa':sum(constants)%2,'range':ranges[-1]})
    syndrome = ''.join(str(cut_records[s]['kappa']) for s in BASES[t])
    value = Fraction(sum(maxima), 1 << count)
    pair_value = Fraction(7,2) + Fraction(sum(ranges), 2 << count)
    assert value == pair_value
    return {'template':t,'q':q,'class_count':count,'syndrome':syndrome,
            'score':str(value),'maxima_sum':sum(maxima),
            'range_sum':sum(ranges),'cuts':cut_records}

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--output',required=True)
    parser.add_argument('--summary',required=True)
    args = parser.parse_args()
    records = [score_record(t,q) for t in range(5) for q in range(128)]
    groups = {}
    for r in records:
        key = f"T{r['template']}:{r['syndrome']}"
        if key not in groups:
            groups[key] = {}
        groups[key][r['score']] = groups[key].get(r['score'],0) + 1
    Path(args.output).write_text(json.dumps(records,indent=2)+'\n')
    Path(args.summary).write_text(json.dumps(groups,indent=2,sort_keys=True)+'\n')
    print(json.dumps(groups,indent=2,sort_keys=True))
    print('Completed all 640 orientations, all class selections, all eight rows.')

if __name__ == '__main__':
    main()
