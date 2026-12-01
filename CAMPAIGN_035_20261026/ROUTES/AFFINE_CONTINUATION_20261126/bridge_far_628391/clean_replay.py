"""Independently extract, run, and record the frozen portable verifier."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction
import gzip
from hashlib import sha256
import json
from pathlib import Path
import subprocess
import sys
import tempfile
from time import monotonic
from zipfile import ZipFile

HERE=Path(__file__).resolve().parent


def main():
    ap=argparse.ArgumentParser();ap.add_argument("--repo",type=Path,default=Path.cwd());args=ap.parse_args()
    meta=json.loads((HERE/"manifest.json").read_bytes());bundle=HERE/"far_bands.zip"
    assert sha256(bundle.read_bytes()).hexdigest()==meta["zip_sha256"]
    start=monotonic();began=datetime.now(timezone.utc).isoformat(timespec="seconds")
    with tempfile.TemporaryDirectory(prefix="levine-bridge-release-") as temp,ZipFile(bundle) as archive:
        dest=Path(temp)
        expected={"far_bands/"+x for x in meta["files"]};assert set(archive.namelist())==expected and len(archive.namelist())==len(expected)
        archive.extractall(dest)
        for name,info in meta["files"].items():
            assert sha256((dest/"far_bands"/name).read_bytes()).hexdigest()==info["sha256"]
        c=subprocess.run([sys.executable,"-B",str(dest/"far_bands/verify.py"),"--repo",str(args.repo.resolve())],
                         cwd=dest,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        (HERE/"fresh.log").write_text(c.stdout)
        print(c.stdout,end="",flush=True);c.check_returncode()
        result=json.loads(c.stdout.splitlines()[-1])
        payload=json.loads(gzip.decompress((dest/"far_bands/certificates.json.gz").read_bytes()))
        assert result["domain"]==["89/100","1"] and result["target"]==meta["target"]
        assert result["pin"]==meta["pin"] and result["analytic_start"]==meta["numeric_hi"]
        for band,rows in payload["bands"].items():
            summary=result["bands"][band]
            assert summary["rows"]==len(rows) and sum(summary["kinds"].values())==len(rows)
            candidate=max(Fraction(row["upper"]) for row in rows if row["kind"] not in ("paid","thin"))
            assert Fraction(summary["largest_numeric"])==candidate
            assert Fraction(summary["largest_local"])<=Fraction(result["target"])
        rec=dict(began_utc=began,finished_utc=datetime.now(timezone.utc).isoformat(timespec="seconds"),
                 elapsed_seconds=round(monotonic()-start,3),exit_code=c.returncode,source_files_verified=357,
                 profiles="Reconstructed from the published checkpoint in a new directory and fresh Python interpreter.",
                 archive_sha=meta["zip_sha256"],manifest_sha=sha256((HERE/"manifest.json").read_bytes()).hexdigest(),
                 clean_driver_sha256=sha256(Path(__file__).read_bytes()).hexdigest(),result=result)
        (HERE/"fresh.json").write_text(json.dumps(rec,indent=2,sort_keys=True)+'\n')


if __name__=="__main__":main()
