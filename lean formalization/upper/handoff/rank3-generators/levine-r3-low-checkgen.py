from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

from ast import literal_eval
from pathlib import Path
P=Path('lean formalization/upper/Levine')
def join(words):
    if len(words)==1:return words[0]
    m=len(words)//2;return f'(join {join(words[:m])} {join(words[m:])})'
def price_sizes():
    # The low four bits of each 288-bit target count its vertices.
    sizes=[]
    for page in sorted((P/'RankThreeLowTargets').glob('Page*.lean')):
        words=literal_eval(page.read_text().split('#',1)[1].split('end',1)[0].strip())
        sizes.extend(1 << ((word >> (288*i)) & 15) for word in words for i in range(64))
    assert 50489 <= len(sizes) < 50489 + 64
    return sizes[:50489]

def intervals(start,stop,lines,sizes):
    for x in range(start,stop,lines):
        end=min(x+lines,stop)
        # Keep each kernel reduction within the largest single layout.
        if sizes and sum(sizes[x:end])>1024:
            for j in range(x,end):
                yield j,j+1
        else:
            yield x,end

def write_changed(path,lines):
    text='\n'.join(lines)
    if not path.exists() or path.read_text()!=text:
        path.write_text(text)

# Direct regression checks include light, typical and heavy representatives.
DIRECT = {0, 256, 512, 7424, 27392, 50432}


def emit(dir,ns,base,pred,count,lines,span,sizes=None):
    (P/dir).mkdir(exist_ok=True)
    parts=[]
    imports=['import Levine.RankThreePriceBridge'] if sizes else []
    for start in range(0,count,span):
        stop=min(count,start+span);name=f'rows{start}'
        p=(P/dir/f'From{start:06d}.lean')
        imports.append(f'import Levine.{dir}.From{start:06d}')
        if sizes and start not in DIRECT:
            libraries=['import Levine.RankThreePriceMachine']
            scope=['open RankThreePriceMachine (test)',
                   'open GraphCutSpan.Kernel renaming Segment → Holds, segment → tile, combine → join']
            parts.append(f'(RankThreePriceBridge.lift {name})')
        else:
            libraries=[f'import Levine.{base}','import Levine.Quotient.CensusTable']
            scope=['open SpaceCensus.CensusTable']
            parts.append(name)
        out=[*libraries,'import Levine.Quotient.CensusBoolean','',f'namespace Levine.{ns}',*scope,'',
             'set_option Elab.async false','set_option maxHeartbeats 0','set_option maxRecDepth 65536','set_option exponentiation.threshold 65536','']
        shards=[]
        for x,end in intervals(start,stop,lines,sizes):
            label=f'tile{x}';shards.append(label)
            out +=[f'private theorem {label} : Holds {pred} {x} {end} :=',f'  @tile {pred} {x} {end-x} (by kernel_check_true)','']
        out +=[f'theorem {name} : Holds {pred} {start} {stop} :=', '  '+join(shards),'',f'end Levine.{ns}','']
        write_changed(p,out)
    entry=P/(dir+'.lean')
    out=[*imports,'',f'namespace Levine.{ns}','open SpaceCensus.CensusTable','',f'theorem allRows : Holds {pred} 0 {count} :=','  '+join(parts),'',f'end Levine.{ns}','']
    write_changed(entry,out)
emit('RankThreeLowMoveChecks','RankThreeLowData','RankThreeLowMoves','moveTest',116067,32,2048)
emit('RankThreeLowPriceChecks','RankThreeLowModel','RankThreeLowModel','test',50489,4,256,price_sizes())
