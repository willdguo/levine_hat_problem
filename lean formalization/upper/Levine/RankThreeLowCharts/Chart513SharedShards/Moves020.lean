import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80640 : moveTest 80640 = true := by kernel_check_true
private theorem target80640 : target (flat 80640) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80641 : moveTest 80641 = true := by kernel_check_true
private theorem target80641 : target (flat 80641) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80642 : moveTest 80642 = true := by kernel_check_true
private theorem target80642 : target (flat 80642) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80643 : moveTest 80643 = true := by kernel_check_true
private theorem target80643 : target (flat 80643) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80644 : moveTest 80644 = true := by kernel_check_true
private theorem target80644 : target (flat 80644) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80645 : moveTest 80645 = true := by kernel_check_true
private theorem target80645 : target (flat 80645) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80646 : moveTest 80646 = true := by kernel_check_true
private theorem target80646 : target (flat 80646) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80647 : moveTest 80647 = true := by kernel_check_true
private theorem target80647 : target (flat 80647) = 30824 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 80640 ≤ a) (hi : a < 80648) :
    CheckedAddress a := by
  have choice : a = 80640 ∨ a = 80641 ∨ a = 80642 ∨ a = 80643 ∨ a = 80644 ∨ a = 80645 ∨ a = 80646 ∨ a = 80647 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80640]
    exact ⟨move80640, price30833⟩
  · unfold CheckedAddress
    rw [target80641]
    exact ⟨move80641, price30820⟩
  · unfold CheckedAddress
    rw [target80642]
    exact ⟨move80642, price30830⟩
  · unfold CheckedAddress
    rw [target80643]
    exact ⟨move80643, price30823⟩
  · unfold CheckedAddress
    rw [target80644]
    exact ⟨move80644, price30824⟩
  · unfold CheckedAddress
    rw [target80645]
    exact ⟨move80645, price30825⟩
  · unfold CheckedAddress
    rw [target80646]
    exact ⟨move80646, price30820⟩
  · unfold CheckedAddress
    rw [target80647]
    exact ⟨move80647, price30824⟩

end Levine.RankThreeLowCharts.Chart513
