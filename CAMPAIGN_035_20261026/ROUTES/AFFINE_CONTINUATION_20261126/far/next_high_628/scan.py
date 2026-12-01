"""Restartable changed-premise pricing of every frozen eastern leaf."""
import argparse,sys,time
from pathlib import Path
sys.dont_write_bytecode=True
import model as s

def run(work):
    s.initialize(work)
    ordered=sorted(range(len(s.book['leaves'])),key=lambda i:(s.book['leaves'][i]['method'] not in ('thin','paid'),*s.coordinates(s.book['leaves'][i])[:2],*s.parameters(s.book['leaves'][i]),s.coordinates(s.book['leaves'][i])[2]))
    passes=0
    for n,i in enumerate(ordered,1):
        dest=s.HERE/'scan'/f'{i:04d}.json'
        if dest.is_file():
            row=s.json.loads(dest.read_bytes());assert row['identity']==s.identity and row['index']==i
        else:
            row=s.scan_record(i);s.admin.atomic(dest,s.admin.jsonbytes(row))
        passes+=int(row['accepted'])
        if n%15==0:print(time.strftime('%H:%M:%S'),'repriced',n,'pass',passes,flush=True)
    print('DONE',len(ordered),passes,flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);run(ap.parse_args().work)
