import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114635 : moveTest 114635 = true := by kernel_check_true
private theorem target114635 : target (flat 114635) = 50120 := of_decide_eq_true (by kernel_check_true)

private theorem move114636 : moveTest 114636 = true := by kernel_check_true
private theorem target114636 : target (flat 114636) = 50116 := of_decide_eq_true (by kernel_check_true)

private theorem move114637 : moveTest 114637 = true := by kernel_check_true
private theorem target114637 : target (flat 114637) = 50105 := of_decide_eq_true (by kernel_check_true)

private theorem move114638 : moveTest 114638 = true := by kernel_check_true
private theorem target114638 : target (flat 114638) = 50107 := of_decide_eq_true (by kernel_check_true)

private theorem move114639 : moveTest 114639 = true := by kernel_check_true
private theorem target114639 : target (flat 114639) = 50108 := of_decide_eq_true (by kernel_check_true)

private theorem move114640 : moveTest 114640 = true := by kernel_check_true
private theorem target114640 : target (flat 114640) = 50104 := of_decide_eq_true (by kernel_check_true)

private theorem move114641 : moveTest 114641 = true := by kernel_check_true
private theorem target114641 : target (flat 114641) = 50109 := of_decide_eq_true (by kernel_check_true)

private theorem move114642 : moveTest 114642 = true := by kernel_check_true
private theorem target114642 : target (flat 114642) = 50106 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 114635 ≤ a) (hi : a < 114643) :
    CheckedAddress a := by
  have choice : a = 114635 ∨ a = 114636 ∨ a = 114637 ∨ a = 114638 ∨ a = 114639 ∨ a = 114640 ∨ a = 114641 ∨ a = 114642 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114635]
    exact ⟨move114635, price50120⟩
  · unfold CheckedAddress
    rw [target114636]
    exact ⟨move114636, price50116⟩
  · unfold CheckedAddress
    rw [target114637]
    exact ⟨move114637, price50105⟩
  · unfold CheckedAddress
    rw [target114638]
    exact ⟨move114638, price50107⟩
  · unfold CheckedAddress
    rw [target114639]
    exact ⟨move114639, price50108⟩
  · unfold CheckedAddress
    rw [target114640]
    exact ⟨move114640, price50104⟩
  · unfold CheckedAddress
    rw [target114641]
    exact ⟨move114641, price50109⟩
  · unfold CheckedAddress
    rw [target114642]
    exact ⟨move114642, price50106⟩

end Levine.RankThreeLowCharts.Chart1471
