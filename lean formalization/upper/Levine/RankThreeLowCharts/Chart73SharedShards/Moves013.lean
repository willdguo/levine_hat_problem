import Levine.RankThreeLowCharts.Chart73SharedShards.Input
import Levine.RankThreeLowCharts.Chart73SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart73
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27751 : moveTest 27751 = true := by kernel_check_true
private theorem target27751 : target (flat 27751) = 6830 := of_decide_eq_true (by kernel_check_true)

private theorem move27752 : moveTest 27752 = true := by kernel_check_true
private theorem target27752 : target (flat 27752) = 6830 := of_decide_eq_true (by kernel_check_true)

private theorem move27753 : moveTest 27753 = true := by kernel_check_true
private theorem target27753 : target (flat 27753) = 6831 := of_decide_eq_true (by kernel_check_true)

private theorem move27754 : moveTest 27754 = true := by kernel_check_true
private theorem target27754 : target (flat 27754) = 6831 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 27751 ≤ a) (hi : a < 27755) :
    CheckedAddress a := by
  have choice : a = 27751 ∨ a = 27752 ∨ a = 27753 ∨ a = 27754 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27751]
    exact ⟨move27751, price6830⟩
  · unfold CheckedAddress
    rw [target27752]
    exact ⟨move27752, price6830⟩
  · unfold CheckedAddress
    rw [target27753]
    exact ⟨move27753, price6831⟩
  · unfold CheckedAddress
    rw [target27754]
    exact ⟨move27754, price6831⟩

end Levine.RankThreeLowCharts.Chart73
