"""Run a separate chart manifest using the same Lean checks and index auditor."""
from pathlib import Path
import os
import re
import sys

import ci_cases

def load():
    manifest = Path(__file__).with_suffix('.txt')
    lines = manifest.read_text().splitlines()
    n = int(os.environ['CASE_SHARDS'])
    shard = int(os.environ['CASE_SHARD'])
    size = int(os.environ['CASES_PER_SHARD'])
    if (len(set(lines)) != len(lines) or len(lines) != n * size or
            not all(re.fullmatch(r'[456]/(0|[1-9][0-9]*)', line) for line in lines)):
        sys.exit('Bad chart inventory')
    ci_cases.CASES = [tuple(map(int, key.split('/'))) for key in lines[shard::n]]
    ci_cases.MODULES = [f'Levine.ChartWalshData.StarBatch{r}_{k}' for r, k in ci_cases.CASES]
    return ci_cases.MODULES


if __name__ == '__main__':
    modules = load()
    if sys.argv[1] == 'objects':
        for module in modules:
            obj = Path('.lake/build/lib/lean') / ci_cases.source(module).with_suffix('.olean')
            if not obj.is_file():
                sys.exit(f'Missing Lean output {obj}')
            print(obj)
    else:
        ci_cases.main()
