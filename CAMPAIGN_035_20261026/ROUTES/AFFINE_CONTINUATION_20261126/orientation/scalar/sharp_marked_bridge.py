"""Replay the saved large-head argument with its lower beta extended to 27/40."""
import hashlib
import json
from pathlib import Path
from shutil import copyfile
import subprocess
import sys
import tempfile


def verify():
    here = Path(__file__).resolve()
    with tempfile.TemporaryDirectory(prefix='scalar-sharp-bridge-') as temp:
        working = Path(temp)
        for filename in ('large_stoploss.py', 'sharp_marked_large.py'):
            copyfile(here.with_name(filename), working / filename)
        subprocess.run([sys.executable, '-c',
            'import sharp_marked_large as m; m.MINIMUM_B=m.F(27,40); m.verify()'],
            cwd=working, check=True)
        result=json.loads((working/'sharp_marked_large_receipt.json').read_text())
    assert result['minimum_b']=='27/40' and result['K_squared']=='32/45'
    assert result['hinge']=='23/10' and result['mark_weight']=='3/5'
    result['bridge_runner_sha256']=hashlib.sha256(here.read_bytes()).hexdigest()
    here.with_name('sharp_marked_bridge_receipt.json').write_text(
        json.dumps(result, indent=2)+'\n')


if __name__=='__main__':
    verify()
