import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114699 : moveTest 114699 = true := by kernel_check_true
private theorem target114699 : target (flat 114699) = 50105 := of_decide_eq_true (by kernel_check_true)

private theorem move114700 : moveTest 114700 = true := by kernel_check_true
private theorem target114700 : target (flat 114700) = 50107 := of_decide_eq_true (by kernel_check_true)

private theorem move114701 : moveTest 114701 = true := by kernel_check_true
private theorem target114701 : target (flat 114701) = 50118 := of_decide_eq_true (by kernel_check_true)

private theorem move114702 : moveTest 114702 = true := by kernel_check_true
private theorem target114702 : target (flat 114702) = 50122 := of_decide_eq_true (by kernel_check_true)

private theorem move114703 : moveTest 114703 = true := by kernel_check_true
private theorem target114703 : target (flat 114703) = 50120 := of_decide_eq_true (by kernel_check_true)

private theorem move114704 : moveTest 114704 = true := by kernel_check_true
private theorem target114704 : target (flat 114704) = 50116 := of_decide_eq_true (by kernel_check_true)

private theorem move114705 : moveTest 114705 = true := by kernel_check_true
private theorem target114705 : target (flat 114705) = 50094 := of_decide_eq_true (by kernel_check_true)

private theorem move114706 : moveTest 114706 = true := by kernel_check_true
private theorem target114706 : target (flat 114706) = 50099 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 114699 ≤ a) (hi : a < 114707) :
    CheckedAddress a := by
  have choice : a = 114699 ∨ a = 114700 ∨ a = 114701 ∨ a = 114702 ∨ a = 114703 ∨ a = 114704 ∨ a = 114705 ∨ a = 114706 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114699]
    exact ⟨move114699, price50105⟩
  · unfold CheckedAddress
    rw [target114700]
    exact ⟨move114700, price50107⟩
  · unfold CheckedAddress
    rw [target114701]
    exact ⟨move114701, price50118⟩
  · unfold CheckedAddress
    rw [target114702]
    exact ⟨move114702, price50122⟩
  · unfold CheckedAddress
    rw [target114703]
    exact ⟨move114703, price50120⟩
  · unfold CheckedAddress
    rw [target114704]
    exact ⟨move114704, price50116⟩
  · unfold CheckedAddress
    rw [target114705]
    exact ⟨move114705, price50094⟩
  · unfold CheckedAddress
    rw [target114706]
    exact ⟨move114706, price50099⟩

end Levine.RankThreeLowCharts.Chart1471
