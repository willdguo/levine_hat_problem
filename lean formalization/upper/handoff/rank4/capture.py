"""Regenerate and label the published rank-four physical census in a scratch folder."""
from io import BytesIO
from pathlib import Path
from zipfile import ZipFile
import hashlib
import os
import shutil
import subprocess
import tempfile

repo = Path(__file__).resolve().parents[4]
handoff = Path(__file__).resolve().parents[1]
work = Path(os.environ.get("LEVINE_RANK4_WORK", Path(tempfile.gettempdir()) / "levine-r4-signed")).resolve()
work.mkdir(parents=True, exist_ok=True)
with ZipFile(repo / "paper/certificates.zip") as supplement:
    with ZipFile(BytesIO(supplement.read("certificates/census/raw-16-5.zip"))) as census:
        (work / "quotients.data").write_bytes(census.read("catalogue_16_5/quotients/quotient-rank-4.data"))
shutil.copyfile(handoff / "raw_weights.txt", work / "raw_weights.txt")
subprocess.run(["c++", "-O3", "-std=c++17", "-DLEVINE_RANK4_UNPRUNED",
                str(handoff / "rank5/capture.cpp"), "-o", str(work / "capture")], check=True)
with (work / "physical.tsv").open("w") as out, (work / "rank4.log").open("w") as err:
    result = subprocess.run([str(work / "capture"), "quotients.data", "raw_weights.txt", "0", "5951", "15"],
                            cwd=work, stdout=out, stderr=err)
# The canonical scanner returns 1 when it prints surviving candidate layouts.
assert result.returncode == 1
digest = hashlib.sha256((work / "physical.tsv").read_bytes()).hexdigest()
assert digest == "77dca0baad0eb8a57a365611c62f5f233580f298c79a21f1defe7043dbe219f0"
print(work, digest)
