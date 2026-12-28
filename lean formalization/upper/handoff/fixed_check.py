"""Audit split target and route ranges before dispatch. Lean proves coverage."""
from collections import Counter,defaultdict
from pathlib import Path
import gzip,re,sys
import ci_grid,recover_check

def require(ok,message):
    if not ok:
        raise ValueError(message)

def groups(source,key):
    pattern=rf'(?ms)^namespace Levine\.FixedSpaces\.(Row4_{key}_[\d_]*)\n(.*?)^end Levine\.FixedSpaces\.\1$'
    for match in re.finditer(pattern,source):
        yield match[1],match[2]

def inventory(parts):
    result=Counter()
    for name,body in parts:
        for heading in re.findall(r'(?m)^(?:private )?(theorem (?:part\d+|block\d+|safe|run|valid) : [^\n]+)',body):
            result[name,heading]+=1
    return result

def audit(path,source,rank,key):
    info=recover_check.audit(path,source,rank,key)
    require(rank==4 and key in (15,39,161),'Wrong chart')
    cfg=ci_grid.details(path)
    with gzip.open(source,'rt') as stream:
        expected=inventory(groups(stream.read(),key))
    rows=defaultdict(list)
    visited=set()
    for module,job in cfg['jobs'].items():
        role=job['role']
        text=(path/'src'/ci_grid.rel(module)).read_text()
        for name,body in groups(text,key):
            require(role.startswith('row'),'Unexpected fixed-space module')
            rows[name].append(body)
            if role=='rowTests':
                require(0<body.count('theorem block')<=6,'Oversized route check')
            if role=='rowData':
                require('Levine.GraphSpanUnsignedSplit' in job['imports'],'Missing split support')
                visited.add(name)
    actual=inventory((name,body) for name,bodies in rows.items() for body in bodies)
    require(visited and expected==actual and len(expected)==sum(expected.values()),'Changed target, route, or conclusion')
    prefixes=blocks=0
    for name in sorted(visited):
        body='\n'.join(rows[name])
        proofs={}
        for j,d,t,n in re.findall(r'theorem startAt(\d+) :[^\n]+\n  table\.target_of_unsigned_prefixes allowed terminal (\d+) (\d+) (\d+)\n',body):
            require(j==t and j not in proofs,'Duplicate prefix proof')
            proofs[j]=(int(d),int(n))
        pieces=defaultdict(list)
        for j,i,d,t,a,b in re.findall(r'theorem suffixAt(\d+)_(\d+) : Segment \(table\.unsignedPrefixSlot allowed terminal (\d+) (\d+)\) (\d+) (\d+) :=',body):
            require(j==t and i==a and j in proofs and int(d)==proofs[j][0],'Incorrect prefix or depth')
            pieces[j].append((int(a),int(b)))
        require(set(proofs)==set(pieces),'Missing prefix evidence')
        for j,ranges in pieces.items():
            next_index=0
            for lo,hi in sorted(ranges):
                require(next_index==lo<hi,'Gap or overlap in prefix range')
                next_index=hi
            require(next_index==proofs[j][1],'Wrong prefix count')
            prefixes+=next_index
            blocks+=len(ranges)
    require(prefixes>0 and blocks>0,'No prefix checks')
    print(f'::notice::4/{key} preserved {len(rows)} fixed-space rows. {len(visited)} rows split, '
          f'{prefixes} prefixes in {blocks} intervals. Lean must check every count, interval and join.',flush=True)
    return info

if __name__=='__main__':
    rank,key,source,path=sys.argv[1:]
    try:
        audit(Path(path),Path(source),int(rank),int(key))
    except Exception as exc:
        print(f'::error::{rank}/{key} planner audit failed: {str(exc)[:420]}',flush=True)
        raise
