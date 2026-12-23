import Levine.RankThreeLowCharts.Chart429SharedShards.Input
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart429SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart429
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68779 : moveTest 68779 = true := by kernel_check_true
private theorem target68779 : target (flat 68779) = 24170 := of_decide_eq_true (by kernel_check_true)

private theorem move68780 : moveTest 68780 = true := by kernel_check_true
private theorem target68780 : target (flat 68780) = 24130 := of_decide_eq_true (by kernel_check_true)

private theorem move68781 : moveTest 68781 = true := by kernel_check_true
private theorem target68781 : target (flat 68781) = 24160 := of_decide_eq_true (by kernel_check_true)

private theorem move68782 : moveTest 68782 = true := by kernel_check_true
private theorem target68782 : target (flat 68782) = 24118 := of_decide_eq_true (by kernel_check_true)

private theorem move68783 : moveTest 68783 = true := by kernel_check_true
private theorem target68783 : target (flat 68783) = 24142 := of_decide_eq_true (by kernel_check_true)

private theorem move68784 : moveTest 68784 = true := by kernel_check_true
private theorem target68784 : target (flat 68784) = 24113 := of_decide_eq_true (by kernel_check_true)

private theorem move68785 : moveTest 68785 = true := by kernel_check_true
private theorem target68785 : target (flat 68785) = 24117 := of_decide_eq_true (by kernel_check_true)

private theorem move68786 : moveTest 68786 = true := by kernel_check_true
private theorem target68786 : target (flat 68786) = 24116 := of_decide_eq_true (by kernel_check_true)

private theorem move68787 : moveTest 68787 = true := by kernel_check_true
private theorem target68787 : target (flat 68787) = 24124 := of_decide_eq_true (by kernel_check_true)

private theorem move68788 : moveTest 68788 = true := by kernel_check_true
private theorem target68788 : target (flat 68788) = 24146 := of_decide_eq_true (by kernel_check_true)

private theorem move68789 : moveTest 68789 = true := by kernel_check_true
private theorem target68789 : target (flat 68789) = 24179 := of_decide_eq_true (by kernel_check_true)

private theorem move68790 : moveTest 68790 = true := by kernel_check_true
private theorem target68790 : target (flat 68790) = 24182 := of_decide_eq_true (by kernel_check_true)

private theorem move68791 : moveTest 68791 = true := by kernel_check_true
private theorem target68791 : target (flat 68791) = 24145 := of_decide_eq_true (by kernel_check_true)

private theorem move68792 : moveTest 68792 = true := by kernel_check_true
private theorem target68792 : target (flat 68792) = 24181 := of_decide_eq_true (by kernel_check_true)

private theorem move68793 : moveTest 68793 = true := by kernel_check_true
private theorem target68793 : target (flat 68793) = 24180 := of_decide_eq_true (by kernel_check_true)

private theorem move68794 : moveTest 68794 = true := by kernel_check_true
private theorem target68794 : target (flat 68794) = 24177 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 68779 ≤ a) (hi : a < 68795) :
    CheckedAddress a := by
  have choice : a = 68779 ∨ a = 68780 ∨ a = 68781 ∨ a = 68782 ∨ a = 68783 ∨ a = 68784 ∨ a = 68785 ∨ a = 68786 ∨ a = 68787 ∨ a = 68788 ∨ a = 68789 ∨ a = 68790 ∨ a = 68791 ∨ a = 68792 ∨ a = 68793 ∨ a = 68794 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68779]
    exact ⟨move68779, price24170⟩
  · unfold CheckedAddress
    rw [target68780]
    exact ⟨move68780, price24130⟩
  · unfold CheckedAddress
    rw [target68781]
    exact ⟨move68781, price24160⟩
  · unfold CheckedAddress
    rw [target68782]
    exact ⟨move68782, price24118⟩
  · unfold CheckedAddress
    rw [target68783]
    exact ⟨move68783, price24142⟩
  · unfold CheckedAddress
    rw [target68784]
    exact ⟨move68784, price24113⟩
  · unfold CheckedAddress
    rw [target68785]
    exact ⟨move68785, price24117⟩
  · unfold CheckedAddress
    rw [target68786]
    exact ⟨move68786, price24116⟩
  · unfold CheckedAddress
    rw [target68787]
    exact ⟨move68787, price24124⟩
  · unfold CheckedAddress
    rw [target68788]
    exact ⟨move68788, price24146⟩
  · unfold CheckedAddress
    rw [target68789]
    exact ⟨move68789, price24179⟩
  · unfold CheckedAddress
    rw [target68790]
    exact ⟨move68790, price24182⟩
  · unfold CheckedAddress
    rw [target68791]
    exact ⟨move68791, price24145⟩
  · unfold CheckedAddress
    rw [target68792]
    exact ⟨move68792, price24181⟩
  · unfold CheckedAddress
    rw [target68793]
    exact ⟨move68793, price24180⟩
  · unfold CheckedAddress
    rw [target68794]
    exact ⟨move68794, price24177⟩

end Levine.RankThreeLowCharts.Chart429
