import Levine.PhysicalWideMoves
import Levine.RankThreeLowTargetData
import Levine.Quotient.CensusBoolean
import Levine.Quotient.CensusTable

namespace Levine.RankThreeLowData

def moveTest (j : ℕ) :=
  let r := flat j
  decide (target r < 50489) &&
    PhysicalWideMoves.test (word r) 4 (hats r) (unpackStars r) (RankThreeLowModel.stars (target r))

end Levine.RankThreeLowData
