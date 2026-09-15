"""PDF publication QA: render all pages, extract text, make contact sheets.
Bound <=160 pages, expected <90 seconds; renderer timeout180 seconds.
No mathematical code is run. All outputs live outside the publication folder.
"""
from pathlib import Path
import argparse,hashlib,json,math,subprocess,signal,time
import pdfplumber
from PIL import Image,ImageOps,ImageDraw
signal.alarm(240)
p=argparse.ArgumentParser()
p.add_argument("--pdf",type=Path,required=True)
p.add_argument("--out",type=Path,required=True)
a=p.parse_args()
pdf=a.pdf.resolve()
out=a.out.resolve()
out.mkdir(parents=True,exist_ok=False)
start=time.monotonic()
with pdfplumber.open(pdf) as doc:
    assert 1<=len(doc.pages)<=160
    pages=[]
    texts=[]
    for index,page in enumerate(doc.pages,1):
        text=page.extract_text() or ""
        texts.append(f"\n--- PAGE {index} ---\n{text}\n")
        outside=[c.get("text","") for c in page.chars if c["x0"] < -0.5 or c["x1"]>page.width+0.5 or c["top"]<-.5 or c["bottom"]>page.height+.5]
        pages.append({"page":index,"characters":len(page.chars),"width":page.width,"height":page.height,"outside_page_chars":outside})
(out/"extracted_text.txt").write_text("".join(texts))
with (out/"render.log").open("xb") as log:
    subprocess.run(["pdftoppm","-r","96","-png",str(pdf),str(out/"page")],
        stdin=subprocess.DEVNULL,stdout=log,stderr=log,check=True,timeout=180)
images=sorted(out.glob("page-*.png"),key=lambda q:int(q.stem.split("-")[-1]))
assert len(images)==len(pages)
sheets=[]
for offset in range(0,len(images),12):
    batch=images[offset:offset+12]
    canvas=Image.new("RGB",(900,4*444),(230,232,235))
    draw=ImageDraw.Draw(canvas)
    for j,source in enumerate(batch):
        img=Image.open(source).convert("RGB")
        img.thumbnail((280,410))
        x=(j%3)*300+(300-img.width)//2
        y=(j//3)*444+24
        canvas.paste(img,(x,y))
        draw.text(((j%3)*300+12,(j//3)*444+6),f"Page {offset+j+1}",fill=(0,0,0))
    path=out/f"contact-{offset//12+1:02}.png"
    canvas.save(path)
    sheets.append(str(path))
report={"pdf":str(pdf),"pdf_sha256":hashlib.sha256(pdf.read_bytes()).hexdigest(),"pages":pages,
        "contact_sheets":sheets,"rendered_pages":len(images),"elapsed_seconds":time.monotonic()-start,
        "visual_review":"Pending root inspection; rendering alone is not visual acceptance"}
(out/"render_report.json").write_text(json.dumps(report,indent=2)+"\n")
print(json.dumps({"pages":len(pages),"out":str(out),"contact_sheets":sheets,"physical_overflow_pages":[r["page"] for r in pages if r["outside_page_chars"]],"elapsed_seconds":report["elapsed_seconds"]},indent=2))
