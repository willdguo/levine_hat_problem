import Levine.RankThreeLowCharts.Chart561SharedShards.Input
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84146 : moveTest 84146 = true := by kernel_check_true
private theorem target84146 : target (flat 84146) = 33275 := of_decide_eq_true (by kernel_check_true)

private theorem move84147 : moveTest 84147 = true := by kernel_check_true
private theorem target84147 : target (flat 84147) = 33278 := of_decide_eq_true (by kernel_check_true)

private theorem move84148 : moveTest 84148 = true := by kernel_check_true
private theorem target84148 : target (flat 84148) = 33254 := of_decide_eq_true (by kernel_check_true)

private theorem move84149 : moveTest 84149 = true := by kernel_check_true
private theorem target84149 : target (flat 84149) = 33256 := of_decide_eq_true (by kernel_check_true)

private theorem move84150 : moveTest 84150 = true := by kernel_check_true
private theorem target84150 : target (flat 84150) = 33276 := of_decide_eq_true (by kernel_check_true)

private theorem move84151 : moveTest 84151 = true := by kernel_check_true
private theorem target84151 : target (flat 84151) = 33244 := of_decide_eq_true (by kernel_check_true)

private theorem move84152 : moveTest 84152 = true := by kernel_check_true
private theorem target84152 : target (flat 84152) = 33262 := of_decide_eq_true (by kernel_check_true)

private theorem move84153 : moveTest 84153 = true := by kernel_check_true
private theorem target84153 : target (flat 84153) = 33242 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 84146 ≤ a) (hi : a < 84154) :
    CheckedAddress a := by
  have choice : a = 84146 ∨ a = 84147 ∨ a = 84148 ∨ a = 84149 ∨ a = 84150 ∨ a = 84151 ∨ a = 84152 ∨ a = 84153 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84146]
    exact ⟨move84146, price33275⟩
  · unfold CheckedAddress
    rw [target84147]
    exact ⟨move84147, price33278⟩
  · unfold CheckedAddress
    rw [target84148]
    exact ⟨move84148, price33254⟩
  · unfold CheckedAddress
    rw [target84149]
    exact ⟨move84149, price33256⟩
  · unfold CheckedAddress
    rw [target84150]
    exact ⟨move84150, price33276⟩
  · unfold CheckedAddress
    rw [target84151]
    exact ⟨move84151, price33244⟩
  · unfold CheckedAddress
    rw [target84152]
    exact ⟨move84152, price33262⟩
  · unfold CheckedAddress
    rw [target84153]
    exact ⟨move84153, price33242⟩

end Levine.RankThreeLowCharts.Chart561
