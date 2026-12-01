"""Bind the fifth manuscript to the exact copies used in its four independent replays."""
import argparse
import base64
from fractions import Fraction as F
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
from zipfile import ZipFile


HERE=Path(__file__).resolve().parent
ROUTE=HERE.parent
TARGET=F(201,320)
BANDS=("central_bands","low_bands","high_bands","far_bands")


def checksum(data):
    return sha256(data).hexdigest()


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("output",type=Path)
    ap.add_argument("checked",type=Path)
    ap.add_argument("--pages",type=int,required=True)
    args=ap.parse_args()
    result={}
    for name in BANDS:
        rec=json.loads((args.checked/(name+".result.json")).read_bytes())
        assert rec["profiles"]=="b9c77b6a419648cae1547962332be7630c6e2772e3d0f603964148911e78b74f"
        for file,h in rec["files"].items():
            assert checksum((args.checked/file).read_bytes())==h, file
        result[name]=rec["result"]
        assert F(result[name]["target"])==TARGET
    expected=[602,375,752,396,370]
    actual=[result["central_bands"]["bands"]["central"]["leaf_count"],result["low_bands"]["leaf_count"],
            result["high_bands"]["leaf_count"],result["far_bands"]["bands"]["middle"]["rows"],
            result["far_bands"]["bands"]["far"]["rows"]]
    assert expected==actual
    assert result["low_bands"]["closed_domain"]==["173/200","351/400","1/2","1"]
    assert result["high_bands"]["closed_domain"]==["351/400","89/100","1/2","1"]
    assert result["far_bands"]["analytic_tail"]=="19/20"
    assert F(5,8)+(1-F(19,20))/16==TARGET
    upper=(5+TARGET)/16
    tex=args.output/"levine-bound.tex"
    lines=tex.read_text().splitlines()
    i,j=lines.index("%<certificates>"),lines.index("%</certificates>")
    data=base64.b64decode("".join(line[2:] for line in lines[i+1:j]),validate=True)
    assert checksum(data)==lines[i-1].split()[-1]
    with ZipFile(BytesIO(data)) as archive:
        members=archive.namelist()
        for name in members:
            assert archive.read(name)==(args.checked/name).read_bytes(),name
    record=dict(date_utc="2026-11-27",goal_id="01a20977-964b-70e2-ad51-7545c422d7ae",
        goal_status="active; the unrestricted 7/20 upper bound is open",unrestricted_lower="7/20",
        unrestricted_upper=str(upper),signed_ceiling=str(TARGET),gap=str(upper-F(7,20)),
        gain_vs_november19=str(F(11257,32000)-upper),gain_vs_preceding_release=str(F(5628391,16000000)-upper),
        main_pin="51b697fce5d26401c8dc0ab347434a75cc94a484",
        inherited_inputs="The numerical proof uses the self-audited physical chart and support lemmas of the November 19 checkpoint. Its Git object is required for numerical replay.",
        fresh_source_files=357,profiles_sha256=rec["profiles"],selected_leaves=sum(actual),
        numerical_scope="Closed coefficient-density cover; signed lower premise 201/320 throughout, with the independently justified even-coin normalization on the selected common-window leaves.",
        replay="The four public package comparators ran on relocated files and freshly reconstructed native profiles. All embedded files, multipliers and test programs were compared byte for byte to the tested copies.",
        physical_C5_upper="89/256",C5_local_max="25/8",
        C5_checker_sha256="bde015bd33af24fd36265e4112c8f0f355982b73cd24c146f2a0cee420f1db6c",
        embedded_zip_sha256=checksum(data),embedded_zip_bytes=len(data),embedded_files=len(members),
        pages=args.pages,bands=result,
        files={p.name:checksum(p.read_bytes()) for p in [tex,args.output/"levine-bound.pdf"]})
    (args.output/"RELEASE.json").write_text(json.dumps(record,indent=2)+"\n")
    print(upper,sum(actual),checksum(data))


if __name__=="__main__":
    main()
