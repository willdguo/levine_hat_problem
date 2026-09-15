#!/usr/bin/env python3
"""Compile the supplied LaTeX manuscript; no mathematical search is run.
Expected runtime: under 60 seconds per pass. Timeout: 120 seconds per pass.
Intermediate files are kept outside PROOF unless an explicit directory is given.
"""
import argparse,hashlib,json,os,shutil,subprocess,tempfile,time
from pathlib import Path

def main():
    base=Path(__file__).resolve().parent
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--build-dir",type=Path,help="new directory for all logs and intermediate files")
    parser.add_argument("--output",type=Path,help="PDF destination; default main.pdf next to main.tex")
    args=parser.parse_args()
    exe=shutil.which("pdflatex")
    if not exe:
        raise SystemExit("pdflatex is required (TeX Live or MacTeX with the packages listed in main.tex).")
    if args.build_dir:
        work=args.build_dir.resolve()
        work.mkdir(parents=True,exist_ok=False)
    else:
        work=Path(tempfile.mkdtemp(prefix="levine-proof-build-"))
    output=args.output.resolve() if args.output else base/"main.pdf"
    report={"operation":"LaTeX compilation","source":"main.tex","build_directory":str(work),"passes":[]}
    started=time.monotonic()
    try:
        for index in range(1,4):
            log=work/f"pass-{index}.txt"
            command=[exe,"-interaction=nonstopmode","-halt-on-error","-file-line-error","-no-shell-escape",
                     "-output-directory",str(work),"main.tex"]
            step=time.monotonic()
            with log.open("xb") as stream:
                result=subprocess.run(command,cwd=base,stdin=subprocess.DEVNULL,stdout=stream,
                                      stderr=subprocess.STDOUT,timeout=120)
            report["passes"].append({"number":index,"returncode":result.returncode,
                                     "elapsed_seconds":time.monotonic()-step,"log":str(log)})
            if result.returncode:
                raise RuntimeError(f"LaTeX failed; inspect {log}")
        text=(work/"main.log").read_text(errors="replace")
        fatal=["There were undefined references","There were multiply-defined labels",
               "Missing character:","! LaTeX Error","! Package"]
        problems=[x for x in fatal if x in text]
        if problems:
            raise RuntimeError("Unresolved final build problems: "+", ".join(problems))
        generated=work/"main.pdf"
        output.parent.mkdir(parents=True,exist_ok=True)
        shutil.copyfile(generated,output)
        report.update(status="COMPILED",pdf=str(output),pdf_sha256=hashlib.sha256(output.read_bytes()).hexdigest(),
                      pdf_bytes=output.stat().st_size,
                      overfull_boxes=[line for line in text.splitlines() if "Overfull " in line])
        print(json.dumps(report,indent=2))
    except BaseException as exc:
        report.update(status="FAILED",error=repr(exc))
        raise
    finally:
        report["elapsed_seconds"]=time.monotonic()-started
        (work/"build_report.json").write_text(json.dumps(report,indent=2)+"\n")
if __name__=="__main__":
    main()
