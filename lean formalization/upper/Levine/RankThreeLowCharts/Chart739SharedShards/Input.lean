import Levine.RankThreeLowMoves
import Levine.Quotient.CensusTable
import Levine.Quotient.CensusBoolean

namespace Levine.RankThreeLowCharts.Chart739
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

def moveAndRange (a : ℕ) : Bool :=
  moveTest a && decide (39371 ≤ target (flat a) ∧ target (flat a) < 39721)

end Levine.RankThreeLowCharts.Chart739
