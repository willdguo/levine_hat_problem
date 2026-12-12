import Levine.RankSevenSixteen.Values
import Levine.ChartLinearColumns
import Levine.ChartStarProfit

namespace Levine.RankSeven.Sixteen
open ChartWalshPrice ChartPackedColumns.Linear

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
set_option exponentiation.threshold 66000

theorem columns : column 7 16 = ChartPackedColumns.columns 7 16 :=
  columns_eq 7 16 (by kernel_check_true)

theorem valid0 : shape 7 (ChartPackedColumns.columns 7 16) ext0 = true := by
  rw [← columns]
  kernel_check_true

theorem valid1 : shape 7 (ChartPackedColumns.columns 7 16) ext1 = true := by
  rw [← columns]
  kernel_check_true

def star : WeightedStarBudget.Certificate :=
  ⟨0, 4, ![1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 1, 1, 1]⟩

def equalAt (j : Fin 7) (score : ℕ → ℤ) (x : ℕ) := decide (gain j x = score x)

end Levine.RankSeven.Sixteen
