import Levine.RankFiveSigned.Bank
import Levine.RankFiveSigned.ExtraCuts000
import Levine.RankFiveSigned.ExtraCuts001
import Levine.RankFiveSigned.ExtraCuts002
import Levine.RankFiveSigned.ExtraCuts003
import Levine.RankFiveSigned.ExtraCuts004
import Levine.RankFiveSigned.ExtraCuts005
import Levine.RankFiveSigned.ExtraCuts006
import Levine.RankFiveSigned.ExtraCuts007
import Levine.RankFiveSigned.ExtraCuts008
import Levine.RankFiveSigned.ExtraCuts009
import Levine.RankFiveSigned.ExtraCuts010
import Levine.RankFiveSigned.ExtraCuts011
import Levine.RankFiveSigned.ExtraCuts012
import Levine.RankFiveSigned.ExtraCuts013
import Levine.RankFiveSigned.ExtraCuts014
import Levine.RankFiveSigned.ExtraCuts015
import Levine.RankFiveSigned.ExtraCuts016
import Levine.RankFiveSigned.ExtraCuts017
import Levine.RankFiveSigned.ExtraCuts018
import Levine.RankFiveSigned.ExtraCuts019
import Levine.RankFiveSigned.ExtraCuts020
import Levine.RankFiveSigned.ExtraCuts021
import Levine.RankFiveSigned.ExtraCuts022
import Levine.RankFiveSigned.ExtraCuts023
import Levine.RankFiveSigned.ExtraCuts024
import Levine.RankFiveSigned.ExtraCuts025
import Levine.RankFiveSigned.ExtraCuts026
import Levine.RankFiveSigned.ExtraCuts027
import Levine.RankFiveSigned.ExtraCuts028
import Levine.RankFiveSigned.ExtraCuts029
import Levine.RankFiveSigned.ExtraCuts030

namespace Levine.RankFiveSigned

private def more : Array (Array LowSigned.Sheets.Bracket) := #[extraCuts0, extraCuts1, extraCuts2, extraCuts3, extraCuts4, extraCuts5, extraCuts6, extraCuts7, extraCuts8, extraCuts9, extraCuts10, extraCuts11, extraCuts12, extraCuts13, extraCuts14, extraCuts15, extraCuts16, extraCuts17, extraCuts18, extraCuts19, extraCuts20, extraCuts21, extraCuts22, extraCuts23, extraCuts24, extraCuts25, extraCuts26, extraCuts27, extraCuts28, extraCuts29, extraCuts30]

def expandedBank (i : ℕ) : LowSigned.Profile :=
  if i < 8192 then bank i else
    let k := i-8192
    let row := do
      let block ← more[k / 48]?
      block[k % 48]?
    (row.map LowSigned.Sheets.Bracket.profile).getD (bank 0)

end Levine.RankFiveSigned
