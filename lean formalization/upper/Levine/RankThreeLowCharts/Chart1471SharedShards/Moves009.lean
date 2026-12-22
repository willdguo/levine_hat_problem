import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114691 : moveTest 114691 = true := by kernel_check_true
private theorem target114691 : target (flat 114691) = 50117 := of_decide_eq_true (by kernel_check_true)

private theorem move114692 : moveTest 114692 = true := by kernel_check_true
private theorem target114692 : target (flat 114692) = 50115 := of_decide_eq_true (by kernel_check_true)

private theorem move114693 : moveTest 114693 = true := by kernel_check_true
private theorem target114693 : target (flat 114693) = 50119 := of_decide_eq_true (by kernel_check_true)

private theorem move114694 : moveTest 114694 = true := by kernel_check_true
private theorem target114694 : target (flat 114694) = 50121 := of_decide_eq_true (by kernel_check_true)

private theorem move114695 : moveTest 114695 = true := by kernel_check_true
private theorem target114695 : target (flat 114695) = 50108 := of_decide_eq_true (by kernel_check_true)

private theorem move114696 : moveTest 114696 = true := by kernel_check_true
private theorem target114696 : target (flat 114696) = 50109 := of_decide_eq_true (by kernel_check_true)

private theorem move114697 : moveTest 114697 = true := by kernel_check_true
private theorem target114697 : target (flat 114697) = 50104 := of_decide_eq_true (by kernel_check_true)

private theorem move114698 : moveTest 114698 = true := by kernel_check_true
private theorem target114698 : target (flat 114698) = 50106 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 114691 ≤ a) (hi : a < 114699) :
    CheckedAddress a := by
  have choice : a = 114691 ∨ a = 114692 ∨ a = 114693 ∨ a = 114694 ∨ a = 114695 ∨ a = 114696 ∨ a = 114697 ∨ a = 114698 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114691]
    exact ⟨move114691, price50117⟩
  · unfold CheckedAddress
    rw [target114692]
    exact ⟨move114692, price50115⟩
  · unfold CheckedAddress
    rw [target114693]
    exact ⟨move114693, price50119⟩
  · unfold CheckedAddress
    rw [target114694]
    exact ⟨move114694, price50121⟩
  · unfold CheckedAddress
    rw [target114695]
    exact ⟨move114695, price50108⟩
  · unfold CheckedAddress
    rw [target114696]
    exact ⟨move114696, price50109⟩
  · unfold CheckedAddress
    rw [target114697]
    exact ⟨move114697, price50104⟩
  · unfold CheckedAddress
    rw [target114698]
    exact ⟨move114698, price50106⟩

end Levine.RankThreeLowCharts.Chart1471
