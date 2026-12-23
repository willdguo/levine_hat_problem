import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74203 : moveTest 74203 = true := by kernel_check_true
private theorem target74203 : target (flat 74203) = 27725 := of_decide_eq_true (by kernel_check_true)

private theorem move74204 : moveTest 74204 = true := by kernel_check_true
private theorem target74204 : target (flat 74204) = 27729 := of_decide_eq_true (by kernel_check_true)

private theorem move74205 : moveTest 74205 = true := by kernel_check_true
private theorem target74205 : target (flat 74205) = 27732 := of_decide_eq_true (by kernel_check_true)

private theorem move74206 : moveTest 74206 = true := by kernel_check_true
private theorem target74206 : target (flat 74206) = 27709 := of_decide_eq_true (by kernel_check_true)

private theorem move74207 : moveTest 74207 = true := by kernel_check_true
private theorem target74207 : target (flat 74207) = 27738 := of_decide_eq_true (by kernel_check_true)

private theorem move74208 : moveTest 74208 = true := by kernel_check_true
private theorem target74208 : target (flat 74208) = 27732 := of_decide_eq_true (by kernel_check_true)

private theorem move74209 : moveTest 74209 = true := by kernel_check_true
private theorem target74209 : target (flat 74209) = 27725 := of_decide_eq_true (by kernel_check_true)

private theorem move74210 : moveTest 74210 = true := by kernel_check_true
private theorem target74210 : target (flat 74210) = 27729 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 74203 ≤ a) (hi : a < 74211) :
    CheckedAddress a := by
  have choice : a = 74203 ∨ a = 74204 ∨ a = 74205 ∨ a = 74206 ∨ a = 74207 ∨ a = 74208 ∨ a = 74209 ∨ a = 74210 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74203]
    exact ⟨move74203, price27725⟩
  · unfold CheckedAddress
    rw [target74204]
    exact ⟨move74204, price27729⟩
  · unfold CheckedAddress
    rw [target74205]
    exact ⟨move74205, price27732⟩
  · unfold CheckedAddress
    rw [target74206]
    exact ⟨move74206, price27709⟩
  · unfold CheckedAddress
    rw [target74207]
    exact ⟨move74207, price27738⟩
  · unfold CheckedAddress
    rw [target74208]
    exact ⟨move74208, price27732⟩
  · unfold CheckedAddress
    rw [target74209]
    exact ⟨move74209, price27725⟩
  · unfold CheckedAddress
    rw [target74210]
    exact ⟨move74210, price27729⟩

end Levine.RankThreeLowCharts.Chart462
