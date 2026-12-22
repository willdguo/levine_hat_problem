import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50059 : moveTest 50059 = true := by kernel_check_true
private theorem target50059 : target (flat 50059) = 17115 := of_decide_eq_true (by kernel_check_true)

private theorem move50060 : moveTest 50060 = true := by kernel_check_true
private theorem target50060 : target (flat 50060) = 17128 := of_decide_eq_true (by kernel_check_true)

private theorem move50061 : moveTest 50061 = true := by kernel_check_true
private theorem target50061 : target (flat 50061) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50062 : moveTest 50062 = true := by kernel_check_true
private theorem target50062 : target (flat 50062) = 17126 := of_decide_eq_true (by kernel_check_true)

private theorem move50063 : moveTest 50063 = true := by kernel_check_true
private theorem target50063 : target (flat 50063) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50064 : moveTest 50064 = true := by kernel_check_true
private theorem target50064 : target (flat 50064) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50065 : moveTest 50065 = true := by kernel_check_true
private theorem target50065 : target (flat 50065) = 17108 := of_decide_eq_true (by kernel_check_true)

private theorem move50066 : moveTest 50066 = true := by kernel_check_true
private theorem target50066 : target (flat 50066) = 17122 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 50059 ≤ a) (hi : a < 50067) :
    CheckedAddress a := by
  have choice : a = 50059 ∨ a = 50060 ∨ a = 50061 ∨ a = 50062 ∨ a = 50063 ∨ a = 50064 ∨ a = 50065 ∨ a = 50066 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50059]
    exact ⟨move50059, price17115⟩
  · unfold CheckedAddress
    rw [target50060]
    exact ⟨move50060, price17128⟩
  · unfold CheckedAddress
    rw [target50061]
    exact ⟨move50061, price17127⟩
  · unfold CheckedAddress
    rw [target50062]
    exact ⟨move50062, price17126⟩
  · unfold CheckedAddress
    rw [target50063]
    exact ⟨move50063, price17127⟩
  · unfold CheckedAddress
    rw [target50064]
    exact ⟨move50064, price17116⟩
  · unfold CheckedAddress
    rw [target50065]
    exact ⟨move50065, price17108⟩
  · unfold CheckedAddress
    rw [target50066]
    exact ⟨move50066, price17122⟩

end Levine.RankThreeLowCharts.Chart245
