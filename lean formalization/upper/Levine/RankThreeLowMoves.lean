import Levine.RankThreePackedMoves
import Levine.Quotient.CensusBoolean
import Levine.Quotient.CensusTable

namespace Levine.RankThreeLowData

def moveTest (j : ℕ) :=
  let r := flat j
  decide (target r < 50489) &&
    PackedMoves.check r (RankThreeLowModel.code (target r))

end Levine.RankThreeLowData
