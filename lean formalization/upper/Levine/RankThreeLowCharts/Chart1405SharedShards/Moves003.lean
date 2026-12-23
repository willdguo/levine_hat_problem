import Levine.RankThreeLowCharts.Chart1405SharedShards.Input
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1405SharedShards.Prices028

namespace Levine.RankThreeLowCharts.Chart1405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114139 : moveTest 114139 = true := by kernel_check_true
private theorem target114139 : target (flat 114139) = 49809 := of_decide_eq_true (by kernel_check_true)

private theorem move114140 : moveTest 114140 = true := by kernel_check_true
private theorem target114140 : target (flat 114140) = 49783 := of_decide_eq_true (by kernel_check_true)

private theorem move114141 : moveTest 114141 = true := by kernel_check_true
private theorem target114141 : target (flat 114141) = 49801 := of_decide_eq_true (by kernel_check_true)

private theorem move114142 : moveTest 114142 = true := by kernel_check_true
private theorem target114142 : target (flat 114142) = 49797 := of_decide_eq_true (by kernel_check_true)

private theorem move114143 : moveTest 114143 = true := by kernel_check_true
private theorem target114143 : target (flat 114143) = 49757 := of_decide_eq_true (by kernel_check_true)

private theorem move114144 : moveTest 114144 = true := by kernel_check_true
private theorem target114144 : target (flat 114144) = 49799 := of_decide_eq_true (by kernel_check_true)

private theorem move114145 : moveTest 114145 = true := by kernel_check_true
private theorem target114145 : target (flat 114145) = 49795 := of_decide_eq_true (by kernel_check_true)

private theorem move114146 : moveTest 114146 = true := by kernel_check_true
private theorem target114146 : target (flat 114146) = 49794 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 114139 ≤ a) (hi : a < 114147) :
    CheckedAddress a := by
  have choice : a = 114139 ∨ a = 114140 ∨ a = 114141 ∨ a = 114142 ∨ a = 114143 ∨ a = 114144 ∨ a = 114145 ∨ a = 114146 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114139]
    exact ⟨move114139, price49809⟩
  · unfold CheckedAddress
    rw [target114140]
    exact ⟨move114140, price49783⟩
  · unfold CheckedAddress
    rw [target114141]
    exact ⟨move114141, price49801⟩
  · unfold CheckedAddress
    rw [target114142]
    exact ⟨move114142, price49797⟩
  · unfold CheckedAddress
    rw [target114143]
    exact ⟨move114143, price49757⟩
  · unfold CheckedAddress
    rw [target114144]
    exact ⟨move114144, price49799⟩
  · unfold CheckedAddress
    rw [target114145]
    exact ⟨move114145, price49795⟩
  · unfold CheckedAddress
    rw [target114146]
    exact ⟨move114146, price49794⟩

end Levine.RankThreeLowCharts.Chart1405
