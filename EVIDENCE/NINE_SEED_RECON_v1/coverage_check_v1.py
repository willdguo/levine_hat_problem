#!/usr/bin/env python3
"""Independent closed-form coverage and literal-input check; no search code imported."""
from pathlib import Path
import hashlib
import math
import re

ROOT = Path('/Users/williamguo/Documents/codex/Levine Hat Problem')
BASE = ROOT / 'EVIDENCE/NINE_SEED_RECON_v1'
CONTRACT = ROOT / 'CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md'
EXPECTED = {
    ROOT / 'STATEMENT.md': 'e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020',
    CONTRACT: 'e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c',
    ROOT / 'CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md': 'afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792',
    BASE / 'recon_search_v3.cpp': '3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a',
    BASE / 'recon_search_v4.cpp': '3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a',
}
CASES = (
    ('M1', 5, 'recon_search_v3.M1.log', '4d6c2c5a1ea133e7a8f69f878ec679bc9f9e11ae14bb456d10f1be84d68af43c'),
    ('M2', 5, 'recon_search_v4.M2.log', 'c6eb426f65b3cd75c3deee274d3ac5c7ab7c813b016fa7ce36658783879dbe79'),
    ('M3', 5, 'recon_search_v4.M3.log', '355ffee98191cecc129653023698f1e01e4f41aa4e6de7f3a98cf80587b63674'),
    ('M4', 5, 'recon_search_v4.M4.log', '492d7eb028138fccd109fae393364bf5e3b9c0c66da6ad894416cdcb48d2f12c'),
    ('M5', 5, 'recon_search_v4.M5.log', '8482ce2e02cbe1cae557142f6287638d45f5f58eaa17720d6cc83fa8e7c3a839'),
    ('M6', 5, 'recon_search_v4.M6.log', '8295a7508893ce09386ab3638b0b8fcbccc4429f9e35931844c2c855480eb3ad'),
    ('N3', 6, 'recon_search_v4.N3.log', '31a74b80aba6e0e5d03efb58057a50b934b7bfe9333efad1cf823d5c705bb746'),
    ('N7', 6, 'recon_search_v4.N7.log', '897d00eecdae73ee11ca374e305ab9d16e004e4246776814375e06bb13964d5f'),
    ('U', 7, 'recon_search_v4.U.log', '75cf5871327cc6102f61928141f45abea6757022f5e0afd55ca4fbee417b210a'),
)

def require(condition, message):
    if not condition:
        raise RuntimeError(message)

def exact_count(r, k):
    numerator = sum((-1)**j * math.comb(k, j) *
        ((r+k-j)*(r+k-j-1))**8 for j in range(k+1))
    divisor = math.factorial(k)
    quotient, remainder = divmod(numerator, divisor)
    require(remainder == 0 and quotient >= 0, 'invalid inclusion-exclusion count')
    return quotient

def main():
    for _, _, filename, expected_hash in CASES:
        EXPECTED[BASE / filename] = expected_hash
    for path, expected_hash in EXPECTED.items():
        actual = hashlib.sha256(path.read_bytes()).hexdigest()
        require(actual == expected_hash, 'hash mismatch: ' + str(path))
        print('INPUT', actual, path)

    # Parse the actual permitted contract and the fresh reconstruction source,
    # comparing endpoint orientation and class names literally.
    contract_seeds = {}
    for line in CONTRACT.read_text().splitlines():
        match = re.fullmatch(r'\| (M[1-6]|N3|N7|U) \| \(([^()]*)\) \|', line)
        if match:
            name, content = match.groups()
            require(name not in contract_seeds, 'duplicate contract seed')
            pairs = content.split(',')
            require(len(pairs) == 7 and all(re.fullmatch(r'[0-9][0-9]', p) for p in pairs), 'contract pair shape')
            contract_seeds[name] = tuple((int(p[0]), int(p[1])) for p in pairs)
    source_seeds = {}
    for line in (BASE / 'recon_search_v4.cpp').read_text().splitlines():
        match = re.match(r'\s*\{"(M[1-6]|N3|N7|U)",(\d+),', line)
        if match:
            name, classes = match.groups()
            require(name not in source_seeds, 'duplicate source seed')
            pairs = tuple((int(a), int(b)) for a, b in re.findall(r'\{(\d+),(\d+)\}', line))
            source_seeds[name] = (int(classes), pairs)
    wanted_names = {name for name, _, _, _ in CASES}
    require(set(contract_seeds) == wanted_names == set(source_seeds), 'seed-name coverage')
    for name, r, _, _ in CASES:
        classes, pairs = source_seeds[name]
        require(classes == r and pairs == contract_seeds[name], 'literal seed mismatch: ' + name)
        require({a for pair in pairs for a in pair} == set(range(r)), 'seed class count mismatch')
        require(all(a != b for a, b in pairs), 'seed endpoint separation')
        print('LITERAL_SEED_PASS', name, 'r=' + str(r))

    for r in (5, 6, 7):
        for k in range(17):
            print('CLOSED_FORM', 'r=' + str(r), 'C=' + str(r+k), 'count=' + str(exact_count(r, k)))
    row_pattern = re.compile(r'C (\d+) total=(\d+) discharged=(\d+) unresolved=(\d+) bad=(\d+) accounting=(PASS|FAIL)')
    checked = 0
    for name, r, filename, _ in CASES:
        lines = (BASE / filename).read_text().splitlines()
        require([line for line in lines if line.startswith('SEED ')] == ['SEED ' + name + ' seconds=120'], 'seed header mismatch')
        require([line for line in lines if line.startswith('STATUS ')] == ['STATUS COMPLETE_BOUND'], 'search not complete')
        rows = {}
        for line in lines:
            if line.startswith('C '):
                match = row_pattern.fullmatch(line)
                require(match is not None, 'malformed coverage record')
                C, total, discharged, unresolved, bad = map(int, match.groups()[:5])
                require(C not in rows, 'duplicate coverage record')
                rows[C] = (total, discharged, unresolved, bad, match.group(6))
        require(set(rows) == set(range(r, r+17)), 'missing or extra final class count')
        for C, (total, discharged, unresolved, bad, flag) in rows.items():
            expected = exact_count(r, C-r)
            require(total == discharged == expected and unresolved == bad == 0 and flag == 'PASS',
                'coverage failure: ' + name + ' C=' + str(C))
            checked += 1
        print('SEED_COVERAGE_PASS', name, 'classes=' + str(r) + '..' + str(r+16), 'entries=' + str(len(rows)))
    require(checked == 153, 'wrong total number of checked entries')
    print('INDEPENDENT_COVERAGE_PASS entries=' + str(checked) + ' seeds=' + str(len(CASES)))

if __name__ == '__main__':
    main()
