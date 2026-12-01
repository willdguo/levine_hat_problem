"""Package the exact far-band bridge for independent extraction."""
from hashlib import sha256
import io,json
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED,ZIP_STORED

ROOT=Path(__file__).resolve().parent
FILES=("certificates.json.gz","matched_rows.py","verify.py")


def build():
    result=io.BytesIO();pins={}
    with ZipFile(result,"w") as out:
        for name in FILES:
            path=ROOT/"far_bands"/name;data=path.read_bytes()
            pins[name]=dict(sha256=sha256(data).hexdigest(),bytes=len(data))
            entry=ZipInfo("far_bands/"+name,date_time=(1980,1,1,0,0,0))
            entry.external_attr=0o100644<<16
            entry.compress_type=ZIP_STORED if name.endswith(".gz") else ZIP_DEFLATED
            out.writestr(entry,data)
    return result.getvalue(),pins


if __name__=="__main__":
    packed,pins=build();assert build()==(packed,pins)
    payload=pins["certificates.json.gz"]["sha256"]
    assert payload in (ROOT/"far_bands/verify.py").read_text()
    (ROOT/"far_bands.zip").write_bytes(packed)
    m=dict(target="62839999/100000000",pin="51b697fce5d26401c8dc0ab347434a75cc94a484",
           closed_coefficient_domain=["89/100","1"],numeric_hi="9457/10000",component="far_bands",
           function="verify(experiments,profiles)",files=pins,zip_bytes=len(packed),zip_sha256=sha256(packed).hexdigest())
    (ROOT/"manifest.json").write_text(json.dumps(m,indent=2,sort_keys=True)+'\n')
    print(json.dumps(m,sort_keys=True))
