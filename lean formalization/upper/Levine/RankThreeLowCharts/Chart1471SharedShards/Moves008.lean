import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114683 : moveTest 114683 = true := by kernel_check_true
private theorem target114683 : target (flat 114683) = 50104 := of_decide_eq_true (by kernel_check_true)

private theorem move114684 : moveTest 114684 = true := by kernel_check_true
private theorem target114684 : target (flat 114684) = 50106 := of_decide_eq_true (by kernel_check_true)

private theorem move114685 : moveTest 114685 = true := by kernel_check_true
private theorem target114685 : target (flat 114685) = 50095 := of_decide_eq_true (by kernel_check_true)

private theorem move114686 : moveTest 114686 = true := by kernel_check_true
private theorem target114686 : target (flat 114686) = 50097 := of_decide_eq_true (by kernel_check_true)

private theorem move114687 : moveTest 114687 = true := by kernel_check_true
private theorem target114687 : target (flat 114687) = 50102 := of_decide_eq_true (by kernel_check_true)

private theorem move114688 : moveTest 114688 = true := by kernel_check_true
private theorem target114688 : target (flat 114688) = 50100 := of_decide_eq_true (by kernel_check_true)

private theorem move114689 : moveTest 114689 = true := by kernel_check_true
private theorem target114689 : target (flat 114689) = 50102 := of_decide_eq_true (by kernel_check_true)

private theorem move114690 : moveTest 114690 = true := by kernel_check_true
private theorem target114690 : target (flat 114690) = 50100 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 114683 ≤ a) (hi : a < 114691) :
    CheckedAddress a := by
  have choice : a = 114683 ∨ a = 114684 ∨ a = 114685 ∨ a = 114686 ∨ a = 114687 ∨ a = 114688 ∨ a = 114689 ∨ a = 114690 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114683]
    exact ⟨move114683, price50104⟩
  · unfold CheckedAddress
    rw [target114684]
    exact ⟨move114684, price50106⟩
  · unfold CheckedAddress
    rw [target114685]
    exact ⟨move114685, price50095⟩
  · unfold CheckedAddress
    rw [target114686]
    exact ⟨move114686, price50097⟩
  · unfold CheckedAddress
    rw [target114687]
    exact ⟨move114687, price50102⟩
  · unfold CheckedAddress
    rw [target114688]
    exact ⟨move114688, price50100⟩
  · unfold CheckedAddress
    rw [target114689]
    exact ⟨move114689, price50102⟩
  · unfold CheckedAddress
    rw [target114690]
    exact ⟨move114690, price50100⟩

end Levine.RankThreeLowCharts.Chart1471
