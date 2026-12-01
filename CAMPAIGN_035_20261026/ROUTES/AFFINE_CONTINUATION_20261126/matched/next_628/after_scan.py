"""Start the following serial repair only after the entire 602-tile seed scan."""
import fcntl
import sys
from pathlib import Path
import json
HERE=Path(__file__).resolve().parent
with (HERE/'worker.lock').open('a') as lk:
    fcntl.flock(lk,fcntl.LOCK_EX)
    assert json.loads((HERE/'progress.json').read_bytes())['originals_scanned']==602
    import repair
    from types import SimpleNamespace
    args=SimpleNamespace(work=Path(sys.argv[1]),method='window',search='full',plan=HERE/'first-plan.json',
                         box=None,mstep=25,pstep=repair.F(1,64),limit=None,seconds=40,rounds=5,retry=False,elastic=False)
    repair.run(args)
