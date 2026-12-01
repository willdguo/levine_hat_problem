"""Select this stage's scan module before importing the previous stage's helper."""
import importlib.util
from pathlib import Path
import sys

here=Path(__file__).resolve().parent
import model
spec=importlib.util.spec_from_file_location("scan",here/"scan.py")
scan=importlib.util.module_from_spec(spec)
sys.modules["scan"]=scan
spec.loader.exec_module(scan)
import lexrun

if __name__=="__main__":
    import fcntl
    with (here/"lex.log").open("a") as stream:
        fcntl.flock(stream,fcntl.LOCK_EX|fcntl.LOCK_NB)
        lexrun.main()
