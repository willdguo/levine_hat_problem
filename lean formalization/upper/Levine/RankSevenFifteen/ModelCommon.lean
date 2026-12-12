import Levine.RankSevenFifteen.Values
import Levine.ChartWalshPrice
import Levine.ChartLinearColumns
import Levine.ChartStarProfit

namespace Levine.RankSeven.Fifteen.Models

open Anchor CutSpace FiniteGame Quotient QuotientBridge SpaceCensus RankEight.Fourier PhysicalCutMasks
open PhysicalCutMasks.Exterior ChartWalshPrice
open scoped BigOperators Classical

set_option maxRecDepth 65536
set_option maxHeartbeats 12000000
set_option exponentiation.threshold 66000

/-- Build each edge column with eleven doublings and check its bit mask
against the ambient chart. All five exterior prices use the same columns. -/
theorem columns : ChartPackedColumns.Linear.column 7 15 = ChartPackedColumns.columns 7 15 :=
  ChartPackedColumns.Linear.columns_eq 7 15 (by kernel_check_true)

def equalAt (j : Fin 7) (score : ℕ → ℤ) (x : ℕ) := decide (gain j x = score x)

end Levine.RankSeven.Fifteen.Models
