"""Regenerate and label the published rank-four physical census in a scratch folder."""
from pathlib import Path
from zipfile import ZipFile
import hashlib
import importlib.util
import os
import subprocess
import tempfile

repo = Path(__file__).resolve().parents[4]
route = repo / "CAMPAIGN_035_20261026/ROUTES/SHARP_20261201"
work = Path(os.environ.get("LEVINE_RANK4_WORK", Path(tempfile.gettempdir()) / "levine-r4-signed"))
work.mkdir(parents=True, exist_ok=True)
spec = importlib.util.spec_from_file_location("sharp_native", route / "catalogue_16_5/native.py")
native = importlib.util.module_from_spec(spec)
spec.loader.exec_module(native)
native.build(work, "catalogue_graphs")
source = (work / "catalogue_graphs.cpp").read_text()
source = source.replace("int current_orbit = 0;", "")
source = source.replace("struct SignedContext {", """int current_orbit = 0;
std::ofstream uniform_layouts, signed_rows;
struct SignedContext {""")
source = source.replace("        int survivors = n;", """        uniform_layouts << current_orbit << ' ' << n;
        for (auto t : inc) uniform_layouts << ' ' << t;
        uniform_layouts << '\\n';
        int survivors = n;""")
source = source.replace("                ++unresolved;", """                signed_rows << current_orbit << ' ' << o;
                for (auto t : inc) signed_rows << ' ' << t;
                signed_rows << '\\n';
                ++unresolved;""")
source = source.replace("    initialize();", """    uniform_layouts.open("uniform.tsv");
    signed_rows.open("signed.tsv");
    initialize();""")
capture = work / "capture.cpp"
capture.write_text(source)
with ZipFile(route / "RELEASE_SHARP_BUILD/contributions/census/raw-16-5.zip") as bundle:
    (work / "quotients.data").write_bytes(bundle.read("catalogue_16_5/quotients/quotient-rank-4.data"))
subprocess.run(["c++", "-O3", "-std=c++17", str(capture), "-o", str(work / "capture")], check=True)
with (work / "physical.tsv").open("w") as out, (work / "rank4.log").open("w") as err:
    result = subprocess.run([str(work / "capture"), "quotients.data", "raw_weights.txt", "0", "5951", "15"],
                            cwd=work, stdout=out, stderr=err)
# The canonical scanner returns 1 when it prints surviving candidate layouts.
assert result.returncode == 1
digest = hashlib.sha256((work / "physical.tsv").read_bytes()).hexdigest()
assert digest == "77dca0baad0eb8a57a365611c62f5f233580f298c79a21f1defe7043dbe219f0"
print(work, digest)
