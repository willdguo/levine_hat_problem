"""Join all five checked foundation branches, including the book DAG."""
import os
import subprocess
import sys

import ci_book
from ci_book import cp, b, need


def prepare():
    split = set(os.environ['SPLIT_GROUPS'].split())
    need('book' in split and split <= set(b.BRANCHES), 'Wrong set of split branches')
    cp.WORK.mkdir(exist_ok=True, parents=True)
    for group in ('base', *b.BRANCHES):
        if group == 'book':
            ci_book.restore_book()
        elif group == 'seven' and os.environ.get('SEVEN_FIX') == '1':
            need(group in split, 'Missing bounded rank-seven inputs')
            from ci_seven import restore_seven
            restore_seven()
        elif group == 'counts' and os.environ.get('COUNTS_FIX') == '1':
            need(group in split, 'Missing corrected counts inputs')
            from ci_counts import restore_counts
            restore_counts()
        elif group in split:
            blocks, hashes, data = cp.validated(group, False)
            for index in range(len(blocks)):
                cp.restore(group, index, blocks, hashes, data)
            need(cp.consumed(group, len(blocks)) <= cp.LIMITS[group]*10**6,
                 'Oversize branch ' + group)
        else:
            modules, _, hashes = b.read_group(group)
            b.restore(group, modules, hashes)
    _, _, roots, _ = b.inventory('join')
    subprocess.run(['lake', 'exe', 'cache', 'get', *roots], check=True)


if __name__ == '__main__':
    try:
        need(os.environ['PIECE_GROUP'] == 'join' and os.environ['PIECE_INDEX'] == '0' and
             (cp.HERE / 'ci_piece.tsv').read_text().split('\t')[0] == 'join', 'Wrong join target')
        if sys.argv[1:] == ['prepare']:
            prepare()
        elif sys.argv[1:] == ['verify']:
            cp.monitor.verify('join')
        else:
            raise ValueError('Unknown join action')
    except Exception as exc:
        print('::error::' + cp.escape(f'{type(exc).__name__}: {exc}')[:1800], flush=True)
        raise
