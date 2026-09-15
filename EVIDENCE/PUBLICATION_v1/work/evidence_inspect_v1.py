"""Bounded read-only archive inspection; no mathematical code execution."""
from pathlib import Path
import tarfile
import re

base = Path(__file__).resolve().parents[2] / 'FINAL_READER/FINAL_v1'
archive = base / 'PROOF_WEAK/propositions/P-SELECTED-ONE-001/EVIDENCE_ARCHIVE_v2.tar'
names = ['wave19_catalog_probe_v3.cpp', 'wave19_uniform_edge_cover_v2.cpp',
         'wave19_independent_outer_check_v1.cpp', 'wave7_four_sharp_skeleton_v1.cpp',
         'wave6_five_sharp_skeleton_v1.cpp', 'wave6_six_sharp_skeleton_v1.cpp',
         'wave5_seven_sharp_skeleton_v2.cpp', 'wave5_seven_sharp_skeleton_v1.cpp',
         'wave19_uniform_edge_cover_v3_filter.pl', 'wave19_independent_outer_check_v2_filter.pl']
with tarfile.open(archive) as tf:
    for name in names:
        member = tf.getmember('EVIDENCE/R-WALSH-MAX/' + name)
        assert member.isfile()
        data = tf.extractfile(member).read().decode()
        print('\nFILE', name)
        for n, line in enumerate(data.splitlines(), 1):
            if name.endswith('.pl') or re.search(r'#include|ifstream|ofstream|freopen|alarm|base ?=|cert|witness|status=|result=', line):
                print(n, line)
