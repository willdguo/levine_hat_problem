import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114707 : moveTest 114707 = true := by kernel_check_true
private theorem target114707 : target (flat 114707) = 50103 := of_decide_eq_true (by kernel_check_true)

private theorem move114708 : moveTest 114708 = true := by kernel_check_true
private theorem target114708 : target (flat 114708) = 50101 := of_decide_eq_true (by kernel_check_true)

private theorem move114709 : moveTest 114709 = true := by kernel_check_true
private theorem target114709 : target (flat 114709) = 50103 := of_decide_eq_true (by kernel_check_true)

private theorem move114710 : moveTest 114710 = true := by kernel_check_true
private theorem target114710 : target (flat 114710) = 50101 := of_decide_eq_true (by kernel_check_true)

private theorem move114711 : moveTest 114711 = true := by kernel_check_true
private theorem target114711 : target (flat 114711) = 50105 := of_decide_eq_true (by kernel_check_true)

private theorem move114712 : moveTest 114712 = true := by kernel_check_true
private theorem target114712 : target (flat 114712) = 50107 := of_decide_eq_true (by kernel_check_true)

private theorem move114713 : moveTest 114713 = true := by kernel_check_true
private theorem target114713 : target (flat 114713) = 50120 := of_decide_eq_true (by kernel_check_true)

private theorem move114714 : moveTest 114714 = true := by kernel_check_true
private theorem target114714 : target (flat 114714) = 50116 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 114707 ≤ a) (hi : a < 114715) :
    CheckedAddress a := by
  have choice : a = 114707 ∨ a = 114708 ∨ a = 114709 ∨ a = 114710 ∨ a = 114711 ∨ a = 114712 ∨ a = 114713 ∨ a = 114714 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114707]
    exact ⟨move114707, price50103⟩
  · unfold CheckedAddress
    rw [target114708]
    exact ⟨move114708, price50101⟩
  · unfold CheckedAddress
    rw [target114709]
    exact ⟨move114709, price50103⟩
  · unfold CheckedAddress
    rw [target114710]
    exact ⟨move114710, price50101⟩
  · unfold CheckedAddress
    rw [target114711]
    exact ⟨move114711, price50105⟩
  · unfold CheckedAddress
    rw [target114712]
    exact ⟨move114712, price50107⟩
  · unfold CheckedAddress
    rw [target114713]
    exact ⟨move114713, price50120⟩
  · unfold CheckedAddress
    rw [target114714]
    exact ⟨move114714, price50116⟩

end Levine.RankThreeLowCharts.Chart1471
