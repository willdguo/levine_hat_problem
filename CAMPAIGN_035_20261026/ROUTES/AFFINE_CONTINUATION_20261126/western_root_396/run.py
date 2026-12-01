"""Direct superhigh certificate search for the re-delegated original box 396."""
import argparse
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
ROUTE=HERE.parent
sys.dont_write_bytecode=True
sys.path[:0]=[str(ROUTE/"western_root"),str(ROUTE/"western_root_second")]
import cover
import direct40

if __name__=="__main__":
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--work",type=Path,required=True)
    args=ap.parse_args()
    file=ROUTE/"upper_delegated_cut_range_201/transfer_396.json"
    raw=file.read_bytes()
    assert sha256(raw).hexdigest()=="b0da083270242f94e47013c4f2c0333733c136de47a28878426a3b0a04441358"
    assert json.loads(raw)["box"]==[8725,8775,"37/64","19/32"]
    cover.HERE=HERE
    direct40.run(args,cover,folder=HERE,domain=(8725,8775,F(37,64),F(19,32)),
                 stages=((25,64),(6,128),(4,256),(2,512),(1,1024)))
