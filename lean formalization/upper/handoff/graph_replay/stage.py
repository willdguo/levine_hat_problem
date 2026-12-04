"""Restore the rank-three discovery inputs and scripts into a fresh directory."""
from pathlib import Path
import argparse
import shutil
import tarfile
import tempfile

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('destination', nargs='?', type=Path)
args = parser.parse_args()
source = Path(__file__).resolve().parent
if args.destination is None:
    destination = Path(tempfile.mkdtemp(prefix='levine-graph-replay-'))
else:
    destination = args.destination.resolve()
    destination.mkdir(parents=True, exist_ok=False)
for script in source.glob('levine-*.py'):
    code = script.read_text().replace('/private/tmp/', str(destination) + '/')
    (destination / script.name).write_text(code)
with tarfile.open(source / 'rank-three-discovery.tar.gz', 'r:gz') as archive:
    for entry in archive:
        path = destination / entry.name
        if not path.resolve().is_relative_to(destination) or not (entry.isfile() or entry.isdir()):
            raise ValueError(f'Unexpected archive member {entry.name!r}')
        if entry.isdir():
            path.mkdir(parents=True, exist_ok=True)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            with path.open('wb') as out, archive.extractfile(entry) as inp:
                shutil.copyfileobj(inp, out)
print(destination)
