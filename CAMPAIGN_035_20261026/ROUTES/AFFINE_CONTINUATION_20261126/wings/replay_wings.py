"""Replay the November 19 east-wing duals with the stricter signed premise."""
import argparse
import functools
import fcntl
import gzip
import hashlib
import json
import os
from pathlib import Path
import pickle
import subprocess
import sys
import tarfile
import tempfile
import time
from fractions import Fraction

HERE = Path(__file__).resolve().parent
ROOT = Path(subprocess.check_output(['git', 'rev-parse', '--show-toplevel'], text=True).strip())
PIN = '51b697fce5d26401c8dc0ab347434a75cc94a484'
SOURCE = 'research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments'
TARGET = Fraction(62849999, 100000000)
WINGS = {
    'middle': ('r29_signed_middle_wing', 8900, 9120, 182, False),
    'upper': ('r31_signed_upper_wing', 8650, 8900, 590, True),
}
DIGESTS = {
    'middle': 'd811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d',
    'upper': '65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0',
}
BASE_ARGS = {'pin': PIN, 'target': str(TARGET)}


def atomic_json(path, item):
    tmp = path.with_suffix('.new.' + str(os.getpid()))
    tmp.write_text(json.dumps(item, indent=2, sort_keys=True) + '\n')
    tmp.replace(path)


def checked_sources(work):
    dest = work / 'tree'
    if not dest.exists():
        pending = Path(tempfile.mkdtemp(dir=work, prefix='extract-'))
        process = subprocess.Popen(['git', '-C', str(ROOT), 'archive', PIN, SOURCE], stdout=subprocess.PIPE)
        with tarfile.open(fileobj=process.stdout, mode='r|') as archive:
            archive.extractall(path=pending, filter='data')
        assert process.wait() == 0
        pending.rename(dest)
    exp = dest / SOURCE
    lines = subprocess.check_output(['git', '-C', str(ROOT), 'ls-tree', '-r', PIN, '--', SOURCE], text=True)
    manifest = {}
    for line in lines.splitlines():
        md, name = line.split('\t', 1)
        blob = md.split()[-1]
        data = (dest / name).read_bytes()
        assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest() == blob, name
        manifest[str(Path(name).relative_to(SOURCE))] = blob
    actual = {str(p.relative_to(exp)) for p in exp.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    assert actual == manifest.keys()
    return exp


def specs(wing):
    name, left, right, count, overlap = WINGS[wing]
    raw = (EXPERIMENTS / (name+'.json.gz')).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == DIGESTS[wing]
    data = json.loads(gzip.decompress(raw))
    assert len(data) == count
    replay.cover.check_cover([replay.cover.rectangle(k) for k in data], TARGET, left, right, allow_overlaps=overlap)
    return data


def context_key(key, value):
    l, r, p, q = replay.cover.rectangle(key)
    mode, width = value[0]
    return l, r, mode, width


def results(wing):
    path = HERE / (wing+'-receipts.jsonl')
    if not path.exists(): return {}
    records = {}
    content = path.read_bytes()
    if content and not content.endswith(b'\n'):
        boundary = content.rfind(b'\n') + 1
        tail = content[boundary:]
        saved = path.with_suffix('.interrupted.' + hashlib.sha256(tail).hexdigest()[:12])
        saved.write_bytes(tail)
        # The writer commits one record plus its newline, followed by fsync.
        # Preserve an interrupted tail and rerun its cell.
        with path.open('r+b') as stream:
            stream.truncate(boundary)
            stream.flush()
            os.fsync(stream.fileno())
        content = content[:boundary]
    for line in content.splitlines():
        x = json.loads(line)
        assert x['pin'] == PIN and x['target'] == str(TARGET) and x['archive_sha256'] == DIGESTS[wing]
        assert x['key'] not in records and Fraction(x['upper']) <= TARGET
        records[x['key']] = Fraction(x['upper'])
    return records


def profiles(work):
    cached = work/'profiles.pkl'
    if not cached.exists():
        log('Rebuilding exact physical profiles from pinned source')
        raw, marks = base.global_lp.setup()
        outer = base.outer.profiles()
        conditional = base.conditional.profiles(extended=True)
        asymmetric = replay.refined.asymmetric.profiles()
        with cached.with_suffix('.tmp').open('wb') as fp:
            pickle.dump((raw, marks, outer, conditional, asymmetric), fp)
        cached.with_suffix('.tmp').replace(cached)
        (work/'profiles.sha256').write_text(hashlib.sha256(cached.read_bytes()).hexdigest()+'\n')
    assert (work/'profiles.sha256').read_text().strip() == hashlib.sha256(cached.read_bytes()).hexdigest()
    with cached.open('rb') as fp: return pickle.load(fp)


def log(*message):
    print(time.strftime('%Y-%m-%d %H:%M:%S %Z'), *message, flush=True)


def verify(wing, work):
    data = specs(wing)
    done = results(wing)
    assert done.keys() <= data.keys()
    if set(done) != set(data):
        args = profiles(work)
        # Immutable contexts for equal coefficient range, bin width and mode are
        # the same across densities. The archive already uses this equivalence.
        prepare = replay.refined.prepare
        @functools.lru_cache(maxsize=2)
        def physical(m,n,width,detail):
            return prepare(*args,m,n,width,detail)
        def cached_preparation(raw,marks,outer,conditional,asymmetric,m,n,width,detail):
            assert all(a is b for a,b in zip((raw,marks,outer,conditional,asymmetric),args))
            return physical(m,n,width,detail)
        replay.refined.prepare = cached_preparation
        ordered = sorted(data, key=lambda k: (context_key(k,data[k]),replay.cover.rectangle(k)))
        with (HERE/(wing+'-receipts.jsonl')).open('a', buffering=1) as output:
            for key in ordered:
                if key in done: continue
                started=time.monotonic()
                records = {key: data[key]}
                count, upper = replay.run(*args,False,records,premise=TARGET,limit=TARGET,check_geometry=False)
                assert count == 1 and upper <= TARGET
                item = dict(BASE_ARGS, archive_sha256=DIGESTS[wing], key=key,upper=str(upper))
                output.write(json.dumps(item,separators=(',',':'))+'\n'); output.flush(); os.fsync(output.fileno())
                done[key]=upper
                if len(done)%10==0 or len(done)==1:
                    log(wing,len(done),len(data),str(max(done.values())),round(time.monotonic()-started,2))
    assert set(done)==set(data)
    upper=max(done.values()); worst=sorted(k for k in done if done[k]==upper)
    summary=dict(BASE_ARGS, archive_sha256=DIGESTS[wing], count=len(done),max_upper=str(upper),max_keys=worst,
                 closed_interval=[WINGS[wing][1],WINGS[wing][2]],grid=10000,
                 receipt_sha256=hashlib.sha256((HERE/(wing+'-receipts.jsonl')).read_bytes()).hexdigest())
    atomic_json(HERE/(wing+'-verified.json'),summary);log('Verified',wing,len(done),str(upper))


if __name__ == '__main__':
    if not __debug__: raise RuntimeError('The archived verifier requires Python assertions')
    ap=argparse.ArgumentParser();ap.add_argument('action',choices=['setup','middle','upper']);ap.add_argument('--work',type=Path,required=True)
    opt=ap.parse_args();opt.work.mkdir(parents=True,exist_ok=True)
    EXPERIMENTS=checked_sources(opt.work);sys.path.insert(0,str(EXPERIMENTS));sys.dont_write_bytecode=True
    import r26_adaptive_dense as replay
    import r26_conditional_verify as base
    if opt.action=='setup':
        for wing in WINGS: specs(wing)
        profiles(opt.work);log('Profile setup complete')
    else:
        lock_path = Path(tempfile.gettempdir()) / ('levine-wing-' + hashlib.sha256(str(HERE).encode()).hexdigest()[:12] + '-' + opt.action + '.lock')
        with lock_path.open('a') as lock:
            fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
            verify(opt.action, opt.work)
