"""Portable-style adapter for the additional edge-orientation rows on a canonical system.

Call augment on the output of wings/third/strengthen.make(..., 'oriented').
The caller supplies the four small standard row helper modules as arguments.
All helper paths below are relative to this file, no cache or solver is used.
"""
from fractions import Fraction as F
import hashlib
import importlib.util
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
CONT=HERE.parents[1]

def load_at(name,path,expected=None):
    if expected is not None:
        assert hashlib.sha256(path.read_bytes()).hexdigest()==expected
    spec=importlib.util.spec_from_file_location('high_third_'+name,path)
    obj=importlib.util.module_from_spec(spec)
    prev=sys.dont_write_bytecode
    try:
        sys.dont_write_bytecode=True;spec.loader.exec_module(obj)
    finally:
        sys.dont_write_bytecode=prev
    return obj

joint=load_at('joint',HERE.parent/'middle_third/oriented_rows.py',
              'b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57')
pd=load_at('pd',HERE/'pd_kernel.py')
cuts=load_at('both',HERE/'matched_cut_rows.py')
raw=load_at('mixed',HERE/'raw_signed_cut.py')
window=load_at('score',HERE/'common_score.py')
localize=load_at('localize',CONT/'matched/third/experimental/common_local.py')
LEVELS=('oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window')

def augment(system,kind,mode,m,n,p,q,t,count_rows,lex_rows,density_rows,tail_rows):
    assert kind in LEVELS
    if kind=='oriented':return system
    system=joint.augment(system,mode,m,n,p,q,count_rows,lex_rows,density_rows,tail_rows)
    if kind=='joint-oriented':return system
    system=pd.augment(system,m,n,p,q,count_rows)
    if kind=='pd-joint':return system
    system=cuts.augment(system,mode,m,n,joint)
    if kind=='matched-cut':return system
    system=raw.augment(system,mode,m,n,joint)
    if kind=='raw-signed':return system
    return window.augment(system,m,n,t,F(1,10**8),localize)
