"""Materialize the pinned Git inputs for an offline proof replay."""
from hashlib import sha1, sha256
from pathlib import Path
from zipfile import ZipFile
import argparse
import json
import subprocess

PIN = "5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4"
HERE = Path(__file__).resolve().parent


def materialize(workdir):
    """Return a bare, read-only-source repository in the caller's work directory."""
    repo = Path(workdir).resolve() / "pinned-source.git"
    repo.parent.mkdir(parents=True, exist_ok=True)
    if repo.exists():
        raise FileExistsError(f"Select a fresh proof work directory: {repo}")
    subprocess.run(["git", "init", "-q", "--bare", "--template=",
                    "--object-format=sha1", str(repo)], check=True)
    with ZipFile(HERE / "upstream.zip") as archive:
        manifest = json.loads(archive.read("manifest.json"))
        if manifest["pin"] != PIN:
            raise ValueError("Wrong upstream commit")
        for name in archive.namelist():
            if name == "manifest.json":
                continue
            kind, oid = name.split("/")
            content = archive.read(name)
            hdr = f"{kind} {len(content)}".encode() + bytes([0])
            if kind not in {"commit", "tree", "blob"} or sha1(hdr + content).hexdigest() != oid:
                raise ValueError(f"Invalid Git object {name}")
            written = subprocess.check_output(
                ["git", "-C", str(repo), "hash-object", "-w", "-t", kind, "--stdin"],
                input=content)
            if written.decode().strip() != oid:
                raise ValueError(f"Object reconstruction failed for {name}")
        for filename, digest in manifest["files"].items():
            source = subprocess.check_output(["git", "-C", str(repo), "show",
                                             "--no-textconv", f"{PIN}:{filename}"])
            if sha256(source).hexdigest() != digest:
                raise ValueError(f"Pinned file mismatch for {filename}")
    return repo


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("workdir", type=Path)
    print(materialize(parser.parse_args().workdir))
