"""Hash all replay inputs and independently check the two closed rectangle covers."""
import collections
import gzip
import hashlib
import json
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROUTE = HERE.parents[2]
WING = ROUTE / 'wings/third'


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def covered(domain, rectangles):
    l, r, p, q = domain
    xs = sorted({l, r} | {x for a, b, _, _ in rectangles for x in (a, b) if l < x < r})
    for a, b in zip(xs, xs[1:]):
        cover = sorted((c, d) for u, v, c, d in rectangles if u <= a and b <= v)
        upto = p
        for c, d in cover:
            if c <= upto:
                upto = max(upto, d)
        assert upto >= q, (a, b, upto, q)


def main():
    packet = read(HERE / 'wings_import.json')
    pins = read(HERE / 'inputs.json')
    assert sha(HERE / 'inputs.json') == packet['inputs'] == 'ba25cbf3072ce2ca7c7b30f999ba5422ddbdcfed3816ee44134db6bfc9b60f90'
    roster_path = WING / 'delegated-handoff-next.json'
    roster = read(roster_path)
    assert packet['source'] == pins['delegated'] == sha(roster_path)
    assert sha(WING / 'model.py') == pins['wing_model'] and sha(WING / 'strengthen.py') == pins['strength']
    assert sha(WING / 'inputs.json') == pins['input'] and sha(HERE / 'run.py') == pins['driver']
    assert sha(WING / 'kernel_pair_charge.py') == pins['pair']
    assert sha(HERE.parent / 'rational_prices.py') == pins['precision']
    for name, digest in pins['helpers'].items():
        assert sha(ROUTE / 'wings/stronger/rich' / (name + '.py')) == digest
    for name, digest in pins['orientation'].items():
        options = [WING / (name + '.py'), HERE.parent / 'experimental' / (name + '.py'), ROUTE / 'matched' / (name + '.py')]
        assert any(f.is_file() and sha(f) == digest for f in options)
    cells = []
    methods = collections.Counter()
    target = F(201, 320)
    assert F(packet['target']) == target and packet['complete'] is True
    assert packet['domains'] == roster['domains']
    for row in packet['leaves']:
        rect = row['l'], row['r'], F(row['p']), F(row['q'])
        assert any(a <= rect[0] < rect[1] <= b and F(c) <= rect[2] < rect[3] <= F(d) for a,b,c,d in roster['domains'])
        assert row['index'] in roster['indices'] and F(row['upper']) <= target
        assert sha(HERE / row['receipt']) == row['receipt_sha']
        orig = read(HERE / row['receipt'])
        assert orig['key'] == row['key'] and orig['box'] == [*rect[:2], str(rect[2]), str(rect[3])]
        assert orig['passed'] and orig['inputs'] == packet['inputs']
        if row['method'] not in ('paid', 'thin'):
            assert sha(HERE / row['dual']) == row['dual_sha']
            assert isinstance(json.loads(gzip.decompress((HERE/row['dual']).read_bytes())), list)
        cells.append(rect)
        methods[row['method']] += 1
    assert {row['index'] for row in packet['leaves']} == set(roster['indices'])
    for l, r, p, q in roster['domains']:
        covered((l, r, F(p), F(q)), cells)
    assert max(F(x['upper']) for x in packet['leaves']) == F(packet['upper'])
    result = dict(target=str(target), input_sha=packet['inputs'], source_sha=packet['source'], originals=len(roster['indices']),
                  count=len(cells), methods=methods, maximum=packet['upper'], complete=True,
                  import_sha=sha(HERE/'wings_import.json'), verifier_sha=sha(HERE/'finish.py'), audit_sha=sha(Path(__file__)))
    encoded = json.dumps(result, sort_keys=True, separators=(',', ':')) + '\n'
    (HERE/'verified.json').write_text(encoded)
    print(encoded, end='')


if __name__ == '__main__':
    main()
