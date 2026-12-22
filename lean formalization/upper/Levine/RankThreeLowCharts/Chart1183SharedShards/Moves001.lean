import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110312 : moveTest 110312 = true := by kernel_check_true
private theorem target110312 : target (flat 110312) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110313 : moveTest 110313 = true := by kernel_check_true
private theorem target110313 : target (flat 110313) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110314 : moveTest 110314 = true := by kernel_check_true
private theorem target110314 : target (flat 110314) = 46712 := of_decide_eq_true (by kernel_check_true)

private theorem move110315 : moveTest 110315 = true := by kernel_check_true
private theorem target110315 : target (flat 110315) = 46715 := of_decide_eq_true (by kernel_check_true)

private theorem move110316 : moveTest 110316 = true := by kernel_check_true
private theorem target110316 : target (flat 110316) = 46715 := of_decide_eq_true (by kernel_check_true)

private theorem move110317 : moveTest 110317 = true := by kernel_check_true
private theorem target110317 : target (flat 110317) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110318 : moveTest 110318 = true := by kernel_check_true
private theorem target110318 : target (flat 110318) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110319 : moveTest 110319 = true := by kernel_check_true
private theorem target110319 : target (flat 110319) = 46714 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 110312 ≤ a) (hi : a < 110320) :
    CheckedAddress a := by
  have choice : a = 110312 ∨ a = 110313 ∨ a = 110314 ∨ a = 110315 ∨ a = 110316 ∨ a = 110317 ∨ a = 110318 ∨ a = 110319 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110312]
    exact ⟨move110312, price46714⟩
  · unfold CheckedAddress
    rw [target110313]
    exact ⟨move110313, price46714⟩
  · unfold CheckedAddress
    rw [target110314]
    exact ⟨move110314, price46712⟩
  · unfold CheckedAddress
    rw [target110315]
    exact ⟨move110315, price46715⟩
  · unfold CheckedAddress
    rw [target110316]
    exact ⟨move110316, price46715⟩
  · unfold CheckedAddress
    rw [target110317]
    exact ⟨move110317, price46713⟩
  · unfold CheckedAddress
    rw [target110318]
    exact ⟨move110318, price46713⟩
  · unfold CheckedAddress
    rw [target110319]
    exact ⟨move110319, price46714⟩

end Levine.RankThreeLowCharts.Chart1183
