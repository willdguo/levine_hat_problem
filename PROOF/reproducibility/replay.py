#!/usr/bin/env python3
"""Replay immutable mathematical sources in a new directory; preserve originals.

Only compiler selection is adapted around the original local/nine runners.
All mathematical flags, source bytes, run arguments, limits and reconciliation
code are retained. Selected-plane generation uses the original Perl filters.
"""
from __future__ import annotations
import argparse
import hashlib
import json
import os
from pathlib import Path
import runpy
import shutil
import subprocess
import sys
import time

BASE = Path(__file__).resolve().parent
STAGES = ('local', 'nine', 'selected', 'nonseparated')

def require(value, message):
    if not value:
        raise RuntimeError(message)

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def exclusive_json(path, value):
    with path.open('x') as f:
        json.dump(value, f, indent=2, sort_keys=True)
        f.write('\n')

def verify():
    expected = {}
    for line in (BASE / 'SHA256SUMS.txt').read_text().splitlines():
        digest, relative = line.split('  ', 1)
        path = Path(relative)
        require(not path.is_absolute() and '..' not in path.parts, 'unsafe manifest path')
        require(relative not in expected, 'duplicate manifest path')
        expected[relative] = digest
        full = BASE / path
        require(full.is_file() and not full.is_symlink(), 'missing regular file: ' + relative)
        require(sha(full) == digest, 'checksum mismatch: ' + relative)
    actual = {p.relative_to(BASE).as_posix() for p in BASE.rglob('*') if p.is_file()}
    require(actual == set(expected) | {'SHA256SUMS.txt'}, 'unlisted or missing files in supplement')
    return len(expected)

def adapter():
    """Run an unchanged historical Python wrapper with compiler-only adaptation."""
    # argv: _runner source_runner compiler sdk-or-empty adaptation-log [runner args]
    runner, compiler, sdk, log = sys.argv[2:6]
    original_run = subprocess.run
    def portable_run(command, *args, **kwargs):
        actual = list(command)
        original = list(actual)
        first = Path(str(actual[0])).name
        if first == 'xcrun' and actual[1:4] == ['--sdk', 'macosx', 'clang++']:
            actual = [compiler] + (['-isysroot', sdk] if sdk else []) + actual[4:]
        elif first == 'clang++' and actual[1:2] == ['-isysroot']:
            actual = [compiler] + (['-isysroot', sdk] if sdk else []) + actual[3:]
        if actual != original:
            with Path(log).open('a') as f:
                f.write(json.dumps({'original_command': original, 'actual_command': actual}) + '\n')
        return original_run(actual, *args, **kwargs)
    subprocess.run = portable_run
    sys.argv = [runner] + sys.argv[6:]
    runpy.run_path(runner, run_name='__main__')

class Replay:
    def __init__(self, scratch, compiler, sdk):
        self.scratch = scratch
        self.compiler = compiler
        self.sdk = sdk
        self.steps = []

    def run(self, name, command, cwd, timeout, stdin_path=None, stdout_path=None):
        command = list(map(str, command))
        log = self.scratch / (name + '.log')
        start = time.monotonic()
        record = dict(name=name, command=command, cwd=str(cwd), timeout_seconds=timeout)
        self.steps.append(record)
        print('Starting ' + name, flush=True)
        try:
            with log.open('xb') as stderr:
                input_handle = stdin_path.open('rb') if stdin_path else None
                output_handle = stdout_path.open('xb') if stdout_path else None
                try:
                    result = subprocess.run(command, cwd=cwd, stdin=input_handle or subprocess.DEVNULL,
                                            stdout=output_handle or stderr, stderr=stderr,
                                            timeout=timeout, check=True)
                finally:
                    if input_handle:
                        input_handle.close()
                    if output_handle:
                        output_handle.close()
            record['returncode'] = result.returncode
        except BaseException as exc:
            record['error'] = repr(exc)
            raise
        finally:
            record['elapsed_seconds'] = time.monotonic() - start
        print('Finished ' + name, flush=True)

    def source_copy(self, stage, destination):
        shutil.copytree(BASE / 'sources' / stage, destination)
        return destination

    def runner(self, folder, basename, name, timeout, *arguments):
        self.run(name, [sys.executable, '-B', BASE / 'replay.py', '_runner', folder / basename,
                        self.compiler, self.sdk, self.scratch / 'compiler_adaptations.jsonl', *arguments],
                 self.scratch, timeout)

    def exact(self, path, reference):
        require(sha(path) == sha(reference), 'deterministic payload mismatch: ' + str(path))

    def json_exact(self, path, reference, orbit_paths=False):
        new = json.loads(path.read_text())
        old = json.loads(reference.read_text())
        if orbit_paths:
            # These are the only nondeterministic fields in this summary.
            for value in (new, old):
                for name in ('W4', 'W5'):
                    del value['inputs'][name]['path']
        require(new == old, 'JSON payload mismatch: ' + str(path))

    def local(self):
        folder = self.source_copy('local', self.scratch / 'local')
        refs = BASE / 'references/local'
        specifications = [
            ('W4_high_cycle_runner_v2.py', 'high', 750, 'W4_high_cycle_certificate_v2.json'),
            ('W5_low_cycle_runner_v1.py', 'low', 750, 'W5_low_cycle_certificate_v1.json'),
            ('W5_complete_local_orbits_runner_v1.py', 'orbits', 150, 'W5_complete_local_orbits_certificate_v1.json'),
        ]
        for runner, name, timeout, cert in specifications:
            self.runner(folder, runner, 'local-' + name, timeout)
            require(json.loads((folder / cert).read_text())['status'] == 'complete', 'incomplete local stage ' + name)
        for name in ('W4_high_cycle_witnesses_v2.jsonl', 'W4_high_cycle_summary_v2.json',
                     'W5_low_cycle_witnesses_v1.jsonl', 'W5_low_cycle_summary_v1.json',
                     'W5_complete_local_orbit_members_v1.jsonl'):
            self.exact(folder / name, refs / name)
        self.json_exact(folder / 'W5_complete_local_orbit_summary_v1.json',
                        refs / 'W5_complete_local_orbit_summary_v1.json', orbit_paths=True)

    def nine(self):
        folder = self.source_copy('nine', self.scratch / 'nine')
        self.runner(folder, 'W3_nine_seed_runner_v1.py', 'nine-full', 1710, '--mode', 'full')
        run = folder / 'W3_nine_seed_full_v1'
        refs = BASE / 'references/nine'
        cert = json.loads((run / 'certificate.json').read_text())
        require(cert['status'] == 'NINE_FIXED_SEED_EXTENSION_CERTIFICATE_COMPLETE',
                'nine-seed full certificate failed or incomplete: ' + cert['status'])
        # Original reconcile checks each seed, all 24 class counts, recurrence vs.
        # chromatic totals, conservation, pending/unsafe/residuals and exact EOF.
        # Its entire deterministic summary must additionally match the reference.
        self.json_exact(run / 'summary.json', refs / 'summary.json')
        def deterministic_records(path):
            records = []
            for line in path.read_text().splitlines():
                item = json.loads(line)
                if item['event'] == 'progress':
                    continue
                if item['event'] == 'end':
                    del item['seconds']
                records.append(json.dumps(item, sort_keys=True))
            return sorted(records)
        require(deterministic_records(run / 'output.jsonl') == deterministic_records(refs / 'output.jsonl'),
                'nine-seed deterministic record mismatch')

    def compile(self, name, source, binary, cwd, flags):
        command = [self.compiler] + (['-isysroot', self.sdk] if self.sdk else []) + flags + [source, '-o', binary]
        self.run(name, command, cwd, 120)

    def selected(self):
        project = self.scratch / 'selected'
        folder = self.source_copy('selected', project / 'EVIDENCE/R-WALSH-MAX')
        flags = ['-std=c++20', '-O3', '-DNDEBUG', '-pthread']
        stages = [
            ('catalog', 'wave19_catalog_probe_v3.cpp', None, None, 330),
            ('cover', 'wave19_uniform_edge_cover_v3_replay.cpp', 'wave19_uniform_edge_cover_v3_filter.pl', 'wave19_uniform_edge_cover_v2.cpp', 930),
            ('outer', 'wave19_independent_outer_check_v2_replay.cpp', 'wave19_independent_outer_check_v2_filter.pl', 'wave19_independent_outer_check_v1.cpp', 630),
        ]
        for name, source, filter_name, input_name, timeout in stages:
            if filter_name:
                self.run('selected-' + name + '-filter', ['perl', folder / filter_name], project, 30,
                         stdin_path=folder / input_name, stdout_path=folder / source)
            binary = project / (name + '.bin')
            self.compile('selected-' + name + '-compile', folder / source, binary, project, flags)
            self.run('selected-' + name, [binary], project, timeout)
        refs = BASE / 'references/selected'
        for reference in sorted(refs.iterdir()):
            self.exact(folder / reference.name, reference)
        require(len(list(refs.iterdir())) == 11, 'selected reference record count')

    def nonseparated(self):
        project = self.scratch / 'nonseparated'
        sources = self.source_copy('nonseparated', project / 'source')
        generated = project / 'EVIDENCE/R-WALSH-MAX'
        generated.mkdir(parents=True, exist_ok=False)
        binary = project / 'universal-checker.bin'
        self.compile('nonseparated-compile', sources / 'universal_checker_v6.cpp', binary, project,
                     ['-std=c++17', '-O3', '-Wall', '-Wextra'])
        self.run('nonseparated', [binary], project, 930)
        for extension in ('out', 'log'):
            self.exact(generated / ('wave3_universal_checker_v6.' + extension),
                       BASE / 'references/nonseparated' / ('reference.' + extension))

def main():
    require(sys.version_info >= (3, 10), 'Python 3.10 or newer is required')
    require(sys.flags.optimize == 0 and not os.environ.get('PYTHONOPTIMIZE'),
            'Python assertions must remain enabled; unset PYTHONOPTIMIZE and do not use -O')
    if len(sys.argv) > 1 and sys.argv[1] == '_runner':
        adapter()
        return
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='action', required=True)
    sub.add_parser('verify', help='hash/inventory verification only; runs no mathematical program')
    run = sub.add_parser('run', help='compile and run selected mathematical stages')
    run.add_argument('--stage', choices=(*STAGES, 'all'), required=True)
    run.add_argument('--scratch', type=Path, required=True, help='new, nonexistent directory outside the supplement')
    run.add_argument('--cxx', default=os.environ.get('CXX', 'c++'), help='one C++ compiler executable; no extra flags')
    run.add_argument('--sdk', default='', help='optional compiler sysroot; normally auto-detected on macOS')
    args = parser.parse_args()
    count = verify()
    if args.action == 'verify':
        print(json.dumps({'integrity': 'VERIFIED', 'files_checked': count, 'mathematical_programs_executed': False}))
        return
    require(os.name == 'posix', 'POSIX runtime required for resource and alarm support')
    scratch = args.scratch.resolve()
    require(scratch != BASE and BASE not in scratch.parents, 'scratch must be outside supplement')
    require(not scratch.exists(), 'scratch already exists; choose a new directory')
    compiler = shutil.which(args.cxx)
    require(compiler is not None, 'C++ compiler not found: ' + args.cxx)
    sdk = args.sdk
    if sys.platform == 'darwin' and not sdk:
        sdk = subprocess.check_output(['xcrun', '--sdk', 'macosx', '--show-sdk-path'], text=True, timeout=30).strip()
    scratch.mkdir(parents=True, exist_ok=False)
    replay = Replay(scratch, compiler, sdk)
    requested = STAGES if args.stage == 'all' else (args.stage,)
    result = dict(status='started', stages=list(requested), completed_stages=[],
                  compiler=compiler, sdk=sdk, supplement_manifest_sha256=sha(BASE / 'SHA256SUMS.txt'),
                  mathematical_status='replay result only; no new theorem audit or promotion')
    start = time.monotonic()
    try:
        for stage in requested:
            getattr(replay, stage)()
            result['completed_stages'].append(stage)
        result['status'] = 'COMPLETE_EXACT_REFERENCE_RECONCILIATION'
    except BaseException as exc:
        result['status'] = 'FAILED_OR_INCONCLUSIVE'
        result['error'] = repr(exc)
        raise
    finally:
        result['elapsed_seconds'] = time.monotonic() - start
        result['steps'] = replay.steps
        exclusive_json(scratch / 'replay_result.json', result)
        # Preserve generated sources, binaries and every output for inspection.
        # They are scratch products, never inserted into the delivered supplement.
        hashes = {p.relative_to(scratch).as_posix(): sha(p) for p in sorted(scratch.rglob('*')) if p.is_file()}
        exclusive_json(scratch / 'replay_output_hashes.json', hashes)
        print(json.dumps({'status': result['status'], 'completed_stages': result['completed_stages'], 'scratch': str(scratch)}))

if __name__ == '__main__':
    main()
