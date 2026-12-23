import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45697 : moveTest 45697 = true := by kernel_check_true
private theorem target45697 : target (flat 45697) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45698 : moveTest 45698 = true := by kernel_check_true
private theorem target45698 : target (flat 45698) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45699 : moveTest 45699 = true := by kernel_check_true
private theorem target45699 : target (flat 45699) = 16617 := of_decide_eq_true (by kernel_check_true)

private theorem move45700 : moveTest 45700 = true := by kernel_check_true
private theorem target45700 : target (flat 45700) = 16617 := of_decide_eq_true (by kernel_check_true)

private theorem move45701 : moveTest 45701 = true := by kernel_check_true
private theorem target45701 : target (flat 45701) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45702 : moveTest 45702 = true := by kernel_check_true
private theorem target45702 : target (flat 45702) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45703 : moveTest 45703 = true := by kernel_check_true
private theorem target45703 : target (flat 45703) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45704 : moveTest 45704 = true := by kernel_check_true
private theorem target45704 : target (flat 45704) = 16627 := of_decide_eq_true (by kernel_check_true)

theorem moves38 (a : ℕ) (lo : 45697 ≤ a) (hi : a < 45705) :
    CheckedAddress a := by
  have choice : a = 45697 ∨ a = 45698 ∨ a = 45699 ∨ a = 45700 ∨ a = 45701 ∨ a = 45702 ∨ a = 45703 ∨ a = 45704 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45697]
    exact ⟨move45697, price16637⟩
  · unfold CheckedAddress
    rw [target45698]
    exact ⟨move45698, price16637⟩
  · unfold CheckedAddress
    rw [target45699]
    exact ⟨move45699, price16617⟩
  · unfold CheckedAddress
    rw [target45700]
    exact ⟨move45700, price16617⟩
  · unfold CheckedAddress
    rw [target45701]
    exact ⟨move45701, price16627⟩
  · unfold CheckedAddress
    rw [target45702]
    exact ⟨move45702, price16627⟩
  · unfold CheckedAddress
    rw [target45703]
    exact ⟨move45703, price16627⟩
  · unfold CheckedAddress
    rw [target45704]
    exact ⟨move45704, price16627⟩

end Levine.RankThreeLowCharts.Chart219
