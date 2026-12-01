"""Record the executed component results and bind them to the delivered manuscript."""
import argparse
import base64
from fractions import Fraction
from hashlib import sha256
from io import BytesIO
import json
from pathlib import Path
from zipfile import ZipFile


ROUTE = Path(__file__).resolve().parent.parent
DEST = ROUTE / "MILESTONE_04"
NAMES = ("central_bands", "low_bands", "high_bands", "far_bands")
TARGET = Fraction(628391, 1000000)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("replay", type=Path)
    parser.add_argument("profiles", type=Path)
    args = parser.parse_args()
    checked = {}
    for name in NAMES:
        last = (args.replay / (name + ".log")).read_text().strip().splitlines()[-1]
        assert last.startswith(name + " ")
        checked[name] = json.loads(last[len(name) + 1:])
        assert Fraction(checked[name]["target"]) == TARGET
    assert checked["central_bands"]["domain"] == ["17/20", "173/200"]
    assert checked["low_bands"]["closed_domain"][:2] == ["173/200", "351/400"]
    assert checked["high_bands"]["domain"] == ["351/400", "89/100"]
    assert checked["far_bands"]["domain"] == ["89/100", "1"]
    c = checked["central_bands"]["bands"]["central"]["leaf_count"]
    a = checked["low_bands"]["leaf_count"]
    b = checked["high_bands"]["leaf_count"]
    f = checked["far_bands"]["bands"]
    counts = [c, a, b, f["middle"]["rows"], f["far"]["rows"]]
    assert counts == [620, 402, 331, 247, 325]
    assert Fraction(checked["far_bands"]["analytic_start"]) >= 1 - 16*(TARGET - Fraction(5,8))

    source = (DEST / "levine-bound.tex").read_text().splitlines()
    i, j = source.index("%<certificates>"), source.index("%</certificates>")
    data = base64.b64decode("".join(x[2:] for x in source[i+1:j]), validate=True)
    digest = sha256(data).hexdigest()
    assert digest == source[i-1].split()[-1]
    with ZipFile(BytesIO(data)) as archive:
        entries = archive.namelist()
        assert len(entries) == len(set(entries))
        for name in entries:
            assert archive.read(name) == (args.replay / name).read_bytes(), name
    value = (5 + TARGET) / 16
    review = ROUTE / "MILESTONE_04_BUILD/REVIEW.md"
    receipt = {
        "date_utc": "2026-11-27",
        "goal_id": "01a20977-964b-70e2-ad51-7545c422d7ae",
        "goal_status": "active; unrestricted equality remains open",
        "unrestricted_lower": "7/20", "unrestricted_upper": str(value),
        "signed_threshold": str(TARGET), "gap_to_attainer": str(value-Fraction(7,20)),
        "gain_vs_pinned_source": str(Fraction(11257,32000)-value),
        "gain_vs_previous_release": str(Fraction(562839999,1600000000)-value),
        "main_pin": "51b697fce5d26401c8dc0ab347434a75cc94a484",
        "pinned_manifest_entries": 357, "profiles_sha256": sha256(args.profiles.read_bytes()).hexdigest(),
        "scope": "Uses the self-audited chart and physical support lemmas of the pinned November 19 packet; replay requires access to its Git object.",
        "verification": "All four relocated proof-only comparators exited zero; each packaged file was checked byte for byte against the tested copy. Native profiles were rebuilt from the verified pinned object.",
        "replay_bundle_sha256": digest, "replay_bundle_bytes": len(data),
        "packed_files_including_manifest": len(entries), "selected_leaves": sum(counts),
        "mixed_premise_policy": "Numeric systems use the actual signed lower premise, 201/320 or 628391/1000000; accepted upper bound is at most 628391/1000000.",
        "manuscript_review_sha256": sha256(review.read_bytes()).hexdigest(),
        "five_output_value": "179/512", "five_block_value": "7/20",
        "forest_pair_value": "(1+V_2)/4",
        "five_verification": "PDF attachment matched the audited source and its integer replay returned four exceptional split configurations in 41,720,816 sign assignments.",
        "layout": "16 pages, all rendered and inspected. No undefined references or overflowing text boxes.",
        "bands": checked,
        "files": {name: sha256((DEST/name).read_bytes()).hexdigest()
                  for name in ("levine-bound.tex", "levine-bound.pdf")},
    }
    (DEST/"RELEASE.json").write_text(json.dumps(receipt, indent=2)+"\n")
    print(value, sum(counts), digest)


if __name__ == "__main__":
    main()
