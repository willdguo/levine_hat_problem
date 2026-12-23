import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45609 : moveTest 45609 = true := by kernel_check_true
private theorem target45609 : target (flat 45609) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45610 : moveTest 45610 = true := by kernel_check_true
private theorem target45610 : target (flat 45610) = 16631 := of_decide_eq_true (by kernel_check_true)

private theorem move45611 : moveTest 45611 = true := by kernel_check_true
private theorem target45611 : target (flat 45611) = 16621 := of_decide_eq_true (by kernel_check_true)

private theorem move45612 : moveTest 45612 = true := by kernel_check_true
private theorem target45612 : target (flat 45612) = 16622 := of_decide_eq_true (by kernel_check_true)

private theorem move45613 : moveTest 45613 = true := by kernel_check_true
private theorem target45613 : target (flat 45613) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45614 : moveTest 45614 = true := by kernel_check_true
private theorem target45614 : target (flat 45614) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45615 : moveTest 45615 = true := by kernel_check_true
private theorem target45615 : target (flat 45615) = 16640 := of_decide_eq_true (by kernel_check_true)

private theorem move45616 : moveTest 45616 = true := by kernel_check_true
private theorem target45616 : target (flat 45616) = 16640 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 45609 ≤ a) (hi : a < 45617) :
    CheckedAddress a := by
  have choice : a = 45609 ∨ a = 45610 ∨ a = 45611 ∨ a = 45612 ∨ a = 45613 ∨ a = 45614 ∨ a = 45615 ∨ a = 45616 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45609]
    exact ⟨move45609, price16638⟩
  · unfold CheckedAddress
    rw [target45610]
    exact ⟨move45610, price16631⟩
  · unfold CheckedAddress
    rw [target45611]
    exact ⟨move45611, price16621⟩
  · unfold CheckedAddress
    rw [target45612]
    exact ⟨move45612, price16622⟩
  · unfold CheckedAddress
    rw [target45613]
    exact ⟨move45613, price16639⟩
  · unfold CheckedAddress
    rw [target45614]
    exact ⟨move45614, price16639⟩
  · unfold CheckedAddress
    rw [target45615]
    exact ⟨move45615, price16640⟩
  · unfold CheckedAddress
    rw [target45616]
    exact ⟨move45616, price16640⟩

end Levine.RankThreeLowCharts.Chart219
