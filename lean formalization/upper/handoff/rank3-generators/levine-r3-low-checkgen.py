from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

from pathlib import Path
P=Path('lean formalization/upper/Levine')
def join(words):
    if len(words)==1:return words[0]
    m=len(words)//2;return f'(join {join(words[:m])} {join(words[m:])})'
def emit(dir,ns,base,pred,count,lines,span):
    (P/dir).mkdir(exist_ok=True)
    parts=[]
    for start in range(0,count,span):
        stop=min(count,start+span);name=f'rows{start}';parts.append(name)
        p=(P/dir/f'From{start:06d}.lean')
        out=[f'import Levine.{base}','import Levine.Quotient.CensusTable','import Levine.Quotient.CensusBoolean','',f'namespace Levine.{ns}','open SpaceCensus.CensusTable','',
             'set_option Elab.async false','set_option maxHeartbeats 0','set_option maxRecDepth 65536','set_option exponentiation.threshold 65536','']
        shards=[]
        for x in range(start,stop,lines):
            end=min(x+lines,stop);label=f'tile{x}';shards.append(label)
            out +=[f'private theorem {label} : Holds {pred} {x} {end} :=',f'  @tile {pred} {x} {end-x} (by kernel_check_true)','']
        out +=[f'theorem {name} : Holds {pred} {start} {stop} :=', '  '+join(shards),'',f'end Levine.{ns}','']
        p.write_text('\n'.join(out))
    entry=P/(dir+'.lean')
    out=[*[f'import Levine.{dir}.From{start:06d}' for start in range(0,count,span)],'',f'namespace Levine.{ns}','open SpaceCensus.CensusTable','',f'theorem allRows : Holds {pred} 0 {count} :=','  '+join(parts),'',f'end Levine.{ns}','']
    entry.write_text('\n'.join(out))
emit('RankThreeLowMoveChecks','RankThreeLowData','RankThreeLowMoves','moveTest',116067,32,2048)
emit('RankThreeLowPriceChecks','RankThreeLowModel','RankThreeLowModel','test',50489,4,256)
