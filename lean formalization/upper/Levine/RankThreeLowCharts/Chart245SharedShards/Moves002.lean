import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50043 : moveTest 50043 = true := by kernel_check_true
private theorem target50043 : target (flat 50043) = 17115 := of_decide_eq_true (by kernel_check_true)

private theorem move50044 : moveTest 50044 = true := by kernel_check_true
private theorem target50044 : target (flat 50044) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50045 : moveTest 50045 = true := by kernel_check_true
private theorem target50045 : target (flat 50045) = 17126 := of_decide_eq_true (by kernel_check_true)

private theorem move50046 : moveTest 50046 = true := by kernel_check_true
private theorem target50046 : target (flat 50046) = 17128 := of_decide_eq_true (by kernel_check_true)

private theorem move50047 : moveTest 50047 = true := by kernel_check_true
private theorem target50047 : target (flat 50047) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50048 : moveTest 50048 = true := by kernel_check_true
private theorem target50048 : target (flat 50048) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50049 : moveTest 50049 = true := by kernel_check_true
private theorem target50049 : target (flat 50049) = 17111 := of_decide_eq_true (by kernel_check_true)

private theorem move50050 : moveTest 50050 = true := by kernel_check_true
private theorem target50050 : target (flat 50050) = 17116 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 50043 ≤ a) (hi : a < 50051) :
    CheckedAddress a := by
  have choice : a = 50043 ∨ a = 50044 ∨ a = 50045 ∨ a = 50046 ∨ a = 50047 ∨ a = 50048 ∨ a = 50049 ∨ a = 50050 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50043]
    exact ⟨move50043, price17115⟩
  · unfold CheckedAddress
    rw [target50044]
    exact ⟨move50044, price17127⟩
  · unfold CheckedAddress
    rw [target50045]
    exact ⟨move50045, price17126⟩
  · unfold CheckedAddress
    rw [target50046]
    exact ⟨move50046, price17128⟩
  · unfold CheckedAddress
    rw [target50047]
    exact ⟨move50047, price17127⟩
  · unfold CheckedAddress
    rw [target50048]
    exact ⟨move50048, price17116⟩
  · unfold CheckedAddress
    rw [target50049]
    exact ⟨move50049, price17111⟩
  · unfold CheckedAddress
    rw [target50050]
    exact ⟨move50050, price17116⟩

end Levine.RankThreeLowCharts.Chart245
