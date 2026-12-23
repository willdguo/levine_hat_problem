import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart284
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

def moveAndRange (a : ℕ) : Bool :=
  moveTest a && decide (18850 ≤ target (flat a) ∧ target (flat a) < 18987)

end Levine.RankThreeLowCharts.Chart284
