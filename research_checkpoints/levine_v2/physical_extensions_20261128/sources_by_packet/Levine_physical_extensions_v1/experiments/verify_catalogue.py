"""Regenerate and certify the fifteen-position raw catalogue above 323/100."""

from argparse import ArgumentParser
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from fractions import Fraction
from importlib.util import module_from_spec, spec_from_file_location
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory
import json
import re
import subprocess
import sys


HERE = Path(__file__).resolve().parent
REFERENCE = HERE / 'catalogue_reference'
LEVEL = Fraction(323, 100)
RANK_COUNTS = (12, 130, 1522, 5952, 2541, 269, 18, 1)
RANGES = ((0, 7615), (7616, 9000), (9001, 10156))
UPPER_HISTOGRAM = {
    Fraction(13, 4): (13, 106), Fraction(727, 224): (1, 1),
    Fraction(155, 48): (48, 656), Fraction(205, 64): (1, 1),
    Fraction(407, 128): (2, 2), Fraction(2643, 832): (1, 1),
}
HIGH_SPACES = {10178: (17, 128), 10195: (76, 308), 10288: (4, 4)}
HIGH_COVERS = {10178: (15080, 491527), 10195: (52672, 1126084), 10288: (384, 135812)}


def require(condition, message):
    if not condition:
        raise ValueError(message)


def native(cmd, **kwargs):
    return subprocess.run([str(arg) for arg in cmd], check=True, **kwargs)


def load_shapes():
    spec = spec_from_file_location('published_walsh_shapes', REFERENCE / 'verify_shapes.py')
    module = module_from_spec(spec)
    spec.loader.exec_module(module)
    return module


def verify_quotients(executable, catalogue):
    with catalogue.open('w') as out:
        native([executable], stdout=out, stderr=subprocess.PIPE)
    ranks = []
    for line in catalogue.read_text().splitlines():
        rank, leader, *basis = map(int, line.split())
        require(len(basis) == rank and 80*leader < 271*(1 << rank), 'invalid quotient record')
        ranks.append(rank)
        if rank == 8:
            require(leader == 864, 'unexpected rank-eight leader sum')
            for physical in range(rank, rank + 5):
                extra = 8 + max(0, 8*(physical+1)-60)
                lower = (leader << (physical-rank)) + extra
                require(80*lower >= 271*(1 << physical), 'rank eight still eligible')
    require(ranks == sorted(ranks) and Counter(ranks) == dict(enumerate(RANK_COUNTS, 1)),
            'quotient census changed')
    require(RANGES[0][0] == 0 and RANGES[-1][1]+1 == sum(r <= 5 for r in ranks)
            and all(left[1]+1 == right[0] for left, right in zip(RANGES, RANGES[1:])),
            'incomplete low-rank ranges')
    print('10,445 quotient orbits; the corrected distance excludes rank eight.', flush=True)


def low_scan(executable, catalogue, bounds):
    first, last = bounds
    cmd = [executable, catalogue, REFERENCE / 'raw_weights.txt', str(first), str(last), '15']
    result = subprocess.run(cmd, capture_output=True, text=True)
    records = result.stdout.splitlines()
    summary = re.search(r'checked (\d+) orientations on (\d+) undirected graph candidates; '
                        r'unresolved (\d+)\s*\Z', result.stderr)
    require(summary is not None and int(summary[3]) == len(records)
            and result.returncode == int(bool(records)),
            f'graph census failed for {bounds}: {result.stderr[-200:]}')
    return records, int(summary[1]), int(summary[2])


def verify_high(gradient, covers, catalogue):
    result = native([gradient, catalogue], capture_output=True, text=True)
    full = result.stdout.splitlines()
    require(full and full[-1] == '7216891 post-minor cut spaces', 'high-rank census changed')
    counts, orientations = Counter(), Counter()
    for line in full[:-1]:
        tag, quotient, alive, *basis = line.split()
        require(tag == 'C' and len(basis) >= 6 and int(alive) > 0, 'invalid gradient survivor')
        counts[int(quotient)] += 1
        orientations[int(quotient)] += int(alive)
    require({k:(counts[k], orientations[k]) for k in counts} == HIGH_SPACES,
            'unexpected gradient survivors')
    tested = native([covers], input='\n'.join(full[:-1])+'\n', capture_output=True, text=True)
    checked = tested.stdout.splitlines()
    require(len(checked) == len(full)-1, 'physical cover record omitted')
    physical, nodes = Counter(), Counter()
    for original, line in zip(full[:-1], checked):
        _, q, _, *basis = original.split()
        quotient, rank, count, visited, survivors = map(int, line.split())
        require(quotient == int(q) and rank == len(basis) and survivors == 0,
                'surviving physical orientation or mismatched cut space')
        physical[quotient] += count
        nodes[quotient] += visited
    require({k:(physical[k], nodes[k]) for k in physical} == HIGH_COVERS,
            'physical high-rank cover census changed')
    return ('7,216,891 high-rank cut spaces; 97 gradient survivors; '
            '68,136 physical covers; zero surviving orientations.')


def exact_upper(record, normals, shapes):
    require(len(normals) == 15 and all(type(n) is int and n >= 0 for n in normals)
            and sum(normals) > 0, 'invalid normal distribution')
    stars, edges = shapes.decode(record)
    coefficients = [sum(n for n, H in zip(normals, shapes.EXTERIORS) if v in H)
                    for v in range(15)]
    weighted = [[w*c for w, c in zip(coefficients, row)] for row in shapes.WALSH]
    total = 0
    for x in product((-1, 1), repeat=len(stars)):
        cut = [(x[i]-x[j])//2 for i, j in edges]
        total += max(sum(a*b for a, b in zip(cut, row)) for row in weighted)
    return Fraction(total, (1 << len(stars))*sum(normals))


def verify_classes(records):
    shapes = load_shapes()
    previous = json.loads((REFERENCE / 'oriented_shapes.json').read_text())
    prices = json.loads((HERE / 'catalogue_prices.json').read_text())
    counts = Counter(records)
    require(len(records) == len(counts) == 767, 'unexpected record multiplicities')
    token = {record: shapes.canonical(record) for record in counts}
    old = Counter(record for record, _ in previous['records'])
    require(sum(old.values()) == 107 and not (old-counts), 'a published raw record is missing')
    reps = previous['representatives']
    known = [shapes.canonical(rep['record']) for rep in reps]
    require(len(set(known)) == len(known) == 14, 'invalid original class keys')
    for record, index in previous['records']:
        require(token[record] == known[index], 'original record class changed')
    rank_hist = Counter()
    raw_hist = Counter()
    groups = Counter(token.values())
    for i, rep in enumerate(reps):
        shapes.check_value(rep)  # also verifies primal decoder mixtures giving attainment
        value = Fraction(*rep['value'])
        require(value > LEVEL, 'original class no longer above cutoff')
        rank_hist[value] += 1
        raw_hist[value] += groups[known[i]]
    remaining = set(groups)-set(known)
    for cert in prices:
        record = cert['record']
        require(record in token and token[record] in remaining, 'invalid or duplicate residual witness')
        key = token[record]
        value = exact_upper(record, cert['normal_weights'], shapes)
        require(value == Fraction(*cert['upper']) and value <= LEVEL and
                groups[key] == cert['raw_records'], 'integer signed certificate failed')
        rank_hist[value] += 1
        raw_hist[value] += groups[key]
        remaining.remove(key)
    require(not remaining and len(prices) == 52 and len(groups) == 66,
            'incomplete residual certification')
    known_keys = set(known)
    require(Counter({row:n for row,n in counts.items() if token[row] in known_keys}) == old,
            'surviving raw records differ from the original 107')
    require({v:(n,raw_hist[v]) for v,n in rank_hist.items()} == UPPER_HISTOGRAM,
            'signed upper-bound histogram changed')
    print('767 preliminary raw records in 66 canonical classes. The 660 extra records '
          'in 52 classes all have exact upper bounds at most 155/48.', flush=True)
    print('Upper bound | classes | records')
    for value in sorted(rank_hist, reverse=True):
        print(f'{value} | {rank_hist[value]} | {raw_hist[value]}')
    print('Exactly the original 107 records survive: thirteen classes of value 13/4 '
          'and one of value 727/224.', flush=True)


def replay(folder, compiler, jobs):
    folder.mkdir(parents=True, exist_ok=True)
    names = ('catalogue_quotients', 'catalogue_graphs', 'catalogue_gradients', 'catalogue_covers')
    def compile_one(name):
        native([compiler, '-std=c++17', '-O3', HERE / f'{name}.cpp', '-o', folder / name])
    with ThreadPoolExecutor(max_workers=jobs) as pool:
        list(pool.map(compile_one, names))
        catalogue = folder / 'quotients.data'
        verify_quotients(folder / names[0], catalogue)
        high = pool.submit(verify_high, folder / names[2], folder / names[3], catalogue)
        pending = [pool.submit(low_scan, folder / names[1], catalogue, bounds) for bounds in RANGES]
        low = [task.result() for task in pending]
        r0, o0, g0 = low[0]
        require((len(r0), o0, g0) == (767, 3927, 957719), 'rank one through four census changed')
        require(sum(len(r) for r, _, _ in low[1:]) == 0 and
                sum(o for _, o, _ in low[1:]) == 111 and sum(g for _, _, g in low[1:]) == 12649092,
                'rank-five census changed')
        print('Ranks 1–4: 957,719 graph candidates and 767 records. '
              'Rank 5: 12,649,092 graph candidates and zero records.', flush=True)
        verify_classes(r0)
        print(high.result(), flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('--jobs', type=int, default=3, help='maximum parallel native processes')
    parser.add_argument('--compiler', default='c++', help='GCC or Clang C++17 compiler')
    parser.add_argument('--work-directory', type=Path, help='keep temporary binaries and quotient data')
    args = parser.parse_args()
    if args.jobs < 1:
        parser.error('--jobs must be positive')
    require(__debug__, 'run without Python -O so the original checker also validates its assertions')
    sys.dont_write_bytecode = True
    with TemporaryDirectory() as temp:
        replay((args.work_directory or Path(temp)).resolve(), args.compiler, args.jobs)
    print('Complete 323/100 catalogue verified.')


if __name__ == '__main__':
    main()
