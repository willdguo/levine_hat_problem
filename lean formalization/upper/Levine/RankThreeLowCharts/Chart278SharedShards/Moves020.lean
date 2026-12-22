import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56927 : moveTest 56927 = true := by kernel_check_true
private theorem target56927 : target (flat 56927) = 18834 := of_decide_eq_true (by kernel_check_true)

private theorem move56928 : moveTest 56928 = true := by kernel_check_true
private theorem target56928 : target (flat 56928) = 18834 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 56927 ≤ a) (hi : a < 56929) :
    CheckedAddress a := by
  have choice : a = 56927 ∨ a = 56928 := by omega
  rcases choice with rfl | rfl
  · unfold CheckedAddress
    rw [target56927]
    exact ⟨move56927, price18834⟩
  · unfold CheckedAddress
    rw [target56928]
    exact ⟨move56928, price18834⟩

end Levine.RankThreeLowCharts.Chart278
