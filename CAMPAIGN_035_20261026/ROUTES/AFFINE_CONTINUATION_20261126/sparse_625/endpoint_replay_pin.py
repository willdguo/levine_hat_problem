"""Rebuild source-only profiles and verify a complete epsilon-scaled sparse cover."""
from hashlib import sha256
from fractions import Fraction
from pathlib import Path
import argparse
import gzip
import json
import subprocess
import sys
import tarfile
import tempfile


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('certificate',type=Path)
    parser.add_argument('--repo',type=Path,default=Path.cwd())
    args=parser.parse_args()
    if not __debug__:raise RuntimeError('Assertions are required.')
    here=Path(__file__).resolve().parent
    pin='51b697fce5d26401c8dc0ab347434a75cc94a484'
    path='research_checkpoints/levine_v2/affine_20261119'
    data=args.certificate.read_bytes()
    cert=json.loads(gzip.decompress(data))
    assert cert['state']['open']==0 and cert['eps_inv']>=3
    with tempfile.TemporaryDirectory(prefix='levine-scaled-625-') as tmp:
        with tempfile.TemporaryFile() as f:
            subprocess.run(['git','-C',str(args.repo),'archive',pin,path],stdout=f,check=True)
            f.seek(0)
            with tarfile.open(fileobj=f) as pack:pack.extractall(tmp,filter='data')
        root=Path(tmp)/path
        manifest=(root/'SHA256SUMS.json').read_bytes()
        sha=sha256(manifest).hexdigest()
        assert sha=='109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0'
        files=json.loads(manifest)
        for n,t in files.items():assert sha256((root/n).read_bytes()).hexdigest()==t
        ex=root/'sources_by_packet/Levine_affine_upper_bound_v1/experiments'
        cmd=[sys.executable,'-B',str(here/'endpoint.py'),str(ex),str(args.certificate.resolve()),
             '--eps-inv',str(cert['eps_inv'])]
        if cert.get('small'):cmd.append('--small')
        if cert.get('physical'):cmd.append('--physical')
        if cert.get('coupled'):cmd.append('--coupled')
        if cert.get('joint'):cmd.append('--joint')
        if cert.get('grid4'):cmd.extend(['--grid4',str(cert['grid4'])])
        if cert.get('density_axis'):cmd.append('--density-axis')
        if cert.get('total_prices'):cmd.append('--total-prices')
        if cert.get('relative'):cmd.append('--relative')
        if cert.get('balanced'):cmd.append('--balanced')
        if cert.get('kernel_zero'):cmd.append('--kernel-zero')
        if cert.get('kernel_all'):cmd.append('--kernel-all')
        if cert.get('band'):cmd.extend(['--band',*cert['band']])
        output=''
        if cert.get('corner'):
            cmd.append('--corner')
            output=subprocess.check_output([sys.executable,'-B',str(here/'corner.py'),str(ex),str(here/'corner_all.json.gz')],
                                           cwd=tmp,text=True)
            print(output,flush=True)
        if cert.get('rare_corner'):
            cmd.append('--rare-corner')
            output+=subprocess.check_output([sys.executable,'-B',str(here/'rare_corner.py'),str(ex),
                                             str(Path(tmp)/'rare_verified.json')],cwd=tmp,text=True)
            check=json.loads((Path(tmp)/'rare_verified.json').read_bytes())
            assert check['misses']==[] and check['gap_cap']=='1/4' and check['density_cap']=='1/36'
        if cert.get('rare_frontier'):
            cmd.append('--rare-frontier')
            output+=subprocess.check_output([sys.executable,'-B',str(here/'rare_corner.py'),str(ex),
                                             str(Path(tmp)/'rare_verified.json'),'--frontier'],cwd=tmp,text=True)
            check=json.loads((Path(tmp)/'rare_verified.json').read_bytes())
            assert len(check)==3 and all(not row['misses'] and Fraction(row['payoff_margin'])>=0 for row in check)
        output+=subprocess.check_output(cmd,text=True,cwd=tmp)
        print(output,flush=True)
    receipt=dict(pin=pin,signed_bound='5/8',coefficient_interval=cert.get('band') or [str(1-Fraction(1,cert['eps_inv'])),'1'],
                 certificate_sha256=sha256(data).hexdigest(),manifest_sha256=sha,source_files=len(files),
                 exit_code=0,worker_limit=1,replay_output=output.strip(),driver_sha256={
                     n:sha256((here/n).read_bytes()).hexdigest() for n in
                     ('endpoint_model.py','endpoint.py','rooted.py','flag_bank.py','endpoint_replay_pin.py',
                      *(('total_line_prices.py','exception_maxline_duals.json.gz') if cert.get('total_prices') else ()),
                      *(('kernel_reuse.py',) if cert.get('kernel_zero') else ()))})
    if cert.get('corner'):
        receipt['driver_sha256'].update({n:sha256((here/n).read_bytes()).hexdigest()
                                       for n in ('corner.py','corner_all.json.gz','kernel_reuse.py','total_line_prices.py')})
    if cert.get('kernel_all'):receipt['driver_sha256']['kernel_rich.py']=sha256((here/'kernel_rich.py').read_bytes()).hexdigest()
    if cert.get('rare_corner') or cert.get('rare_frontier'):
        receipt['driver_sha256'].update({n:sha256((here/n).read_bytes()).hexdigest()
                         for n in ('rare_corner.py','kernel_rich.py','kernel_reuse.py','flag_bank.py')})
    args.certificate.with_suffix('.verified.json').write_text(json.dumps(receipt,indent=2)+'\n')


if __name__=='__main__':main()
