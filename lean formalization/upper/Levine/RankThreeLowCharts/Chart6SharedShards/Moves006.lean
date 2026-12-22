import Levine.RankThreeLowCharts.Chart6SharedShards.Input
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart6SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart6
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move11102 : moveTest 11102 = true := by kernel_check_true
private theorem target11102 : target (flat 11102) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11103 : moveTest 11103 = true := by kernel_check_true
private theorem target11103 : target (flat 11103) = 1327 := of_decide_eq_true (by kernel_check_true)

private theorem move11104 : moveTest 11104 = true := by kernel_check_true
private theorem target11104 : target (flat 11104) = 1340 := of_decide_eq_true (by kernel_check_true)

private theorem move11105 : moveTest 11105 = true := by kernel_check_true
private theorem target11105 : target (flat 11105) = 1331 := of_decide_eq_true (by kernel_check_true)

private theorem move11106 : moveTest 11106 = true := by kernel_check_true
private theorem target11106 : target (flat 11106) = 1344 := of_decide_eq_true (by kernel_check_true)

private theorem move11107 : moveTest 11107 = true := by kernel_check_true
private theorem target11107 : target (flat 11107) = 1324 := of_decide_eq_true (by kernel_check_true)

private theorem move11108 : moveTest 11108 = true := by kernel_check_true
private theorem target11108 : target (flat 11108) = 1337 := of_decide_eq_true (by kernel_check_true)

private theorem move11109 : moveTest 11109 = true := by kernel_check_true
private theorem target11109 : target (flat 11109) = 1330 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 11102 ≤ a) (hi : a < 11110) :
    CheckedAddress a := by
  have choice : a = 11102 ∨ a = 11103 ∨ a = 11104 ∨ a = 11105 ∨ a = 11106 ∨ a = 11107 ∨ a = 11108 ∨ a = 11109 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target11102]
    exact ⟨move11102, price1337⟩
  · unfold CheckedAddress
    rw [target11103]
    exact ⟨move11103, price1327⟩
  · unfold CheckedAddress
    rw [target11104]
    exact ⟨move11104, price1340⟩
  · unfold CheckedAddress
    rw [target11105]
    exact ⟨move11105, price1331⟩
  · unfold CheckedAddress
    rw [target11106]
    exact ⟨move11106, price1344⟩
  · unfold CheckedAddress
    rw [target11107]
    exact ⟨move11107, price1324⟩
  · unfold CheckedAddress
    rw [target11108]
    exact ⟨move11108, price1337⟩
  · unfold CheckedAddress
    rw [target11109]
    exact ⟨move11109, price1330⟩

end Levine.RankThreeLowCharts.Chart6
