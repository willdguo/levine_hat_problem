import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74211 : moveTest 74211 = true := by kernel_check_true
private theorem target74211 : target (flat 74211) = 27721 := of_decide_eq_true (by kernel_check_true)

private theorem move74212 : moveTest 74212 = true := by kernel_check_true
private theorem target74212 : target (flat 74212) = 27727 := of_decide_eq_true (by kernel_check_true)

private theorem move74213 : moveTest 74213 = true := by kernel_check_true
private theorem target74213 : target (flat 74213) = 27717 := of_decide_eq_true (by kernel_check_true)

private theorem move74214 : moveTest 74214 = true := by kernel_check_true
private theorem target74214 : target (flat 74214) = 27726 := of_decide_eq_true (by kernel_check_true)

private theorem move74215 : moveTest 74215 = true := by kernel_check_true
private theorem target74215 : target (flat 74215) = 27714 := of_decide_eq_true (by kernel_check_true)

private theorem move74216 : moveTest 74216 = true := by kernel_check_true
private theorem target74216 : target (flat 74216) = 27712 := of_decide_eq_true (by kernel_check_true)

private theorem move74217 : moveTest 74217 = true := by kernel_check_true
private theorem target74217 : target (flat 74217) = 27715 := of_decide_eq_true (by kernel_check_true)

private theorem move74218 : moveTest 74218 = true := by kernel_check_true
private theorem target74218 : target (flat 74218) = 27713 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 74211 ≤ a) (hi : a < 74219) :
    CheckedAddress a := by
  have choice : a = 74211 ∨ a = 74212 ∨ a = 74213 ∨ a = 74214 ∨ a = 74215 ∨ a = 74216 ∨ a = 74217 ∨ a = 74218 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74211]
    exact ⟨move74211, price27721⟩
  · unfold CheckedAddress
    rw [target74212]
    exact ⟨move74212, price27727⟩
  · unfold CheckedAddress
    rw [target74213]
    exact ⟨move74213, price27717⟩
  · unfold CheckedAddress
    rw [target74214]
    exact ⟨move74214, price27726⟩
  · unfold CheckedAddress
    rw [target74215]
    exact ⟨move74215, price27714⟩
  · unfold CheckedAddress
    rw [target74216]
    exact ⟨move74216, price27712⟩
  · unfold CheckedAddress
    rw [target74217]
    exact ⟨move74217, price27715⟩
  · unfold CheckedAddress
    rw [target74218]
    exact ⟨move74218, price27713⟩

end Levine.RankThreeLowCharts.Chart462
