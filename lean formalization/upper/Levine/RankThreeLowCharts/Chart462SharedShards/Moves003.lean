import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74195 : moveTest 74195 = true := by kernel_check_true
private theorem target74195 : target (flat 74195) = 27724 := of_decide_eq_true (by kernel_check_true)

private theorem move74196 : moveTest 74196 = true := by kernel_check_true
private theorem target74196 : target (flat 74196) = 27728 := of_decide_eq_true (by kernel_check_true)

private theorem move74197 : moveTest 74197 = true := by kernel_check_true
private theorem target74197 : target (flat 74197) = 27708 := of_decide_eq_true (by kernel_check_true)

private theorem move74198 : moveTest 74198 = true := by kernel_check_true
private theorem target74198 : target (flat 74198) = 27737 := of_decide_eq_true (by kernel_check_true)

private theorem move74199 : moveTest 74199 = true := by kernel_check_true
private theorem target74199 : target (flat 74199) = 27724 := of_decide_eq_true (by kernel_check_true)

private theorem move74200 : moveTest 74200 = true := by kernel_check_true
private theorem target74200 : target (flat 74200) = 27728 := of_decide_eq_true (by kernel_check_true)

private theorem move74201 : moveTest 74201 = true := by kernel_check_true
private theorem target74201 : target (flat 74201) = 27709 := of_decide_eq_true (by kernel_check_true)

private theorem move74202 : moveTest 74202 = true := by kernel_check_true
private theorem target74202 : target (flat 74202) = 27738 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 74195 ≤ a) (hi : a < 74203) :
    CheckedAddress a := by
  have choice : a = 74195 ∨ a = 74196 ∨ a = 74197 ∨ a = 74198 ∨ a = 74199 ∨ a = 74200 ∨ a = 74201 ∨ a = 74202 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74195]
    exact ⟨move74195, price27724⟩
  · unfold CheckedAddress
    rw [target74196]
    exact ⟨move74196, price27728⟩
  · unfold CheckedAddress
    rw [target74197]
    exact ⟨move74197, price27708⟩
  · unfold CheckedAddress
    rw [target74198]
    exact ⟨move74198, price27737⟩
  · unfold CheckedAddress
    rw [target74199]
    exact ⟨move74199, price27724⟩
  · unfold CheckedAddress
    rw [target74200]
    exact ⟨move74200, price27728⟩
  · unfold CheckedAddress
    rw [target74201]
    exact ⟨move74201, price27709⟩
  · unfold CheckedAddress
    rw [target74202]
    exact ⟨move74202, price27738⟩

end Levine.RankThreeLowCharts.Chart462
