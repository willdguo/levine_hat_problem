import Levine.RankThreeLowCharts.Chart560SharedShards.Input
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84139 : moveTest 84139 = true := by kernel_check_true
private theorem target84139 : target (flat 84139) = 33198 := of_decide_eq_true (by kernel_check_true)

private theorem move84140 : moveTest 84140 = true := by kernel_check_true
private theorem target84140 : target (flat 84140) = 33217 := of_decide_eq_true (by kernel_check_true)

private theorem move84141 : moveTest 84141 = true := by kernel_check_true
private theorem target84141 : target (flat 84141) = 33219 := of_decide_eq_true (by kernel_check_true)

private theorem move84142 : moveTest 84142 = true := by kernel_check_true
private theorem target84142 : target (flat 84142) = 33220 := of_decide_eq_true (by kernel_check_true)

private theorem move84143 : moveTest 84143 = true := by kernel_check_true
private theorem target84143 : target (flat 84143) = 33172 := of_decide_eq_true (by kernel_check_true)

private theorem move84144 : moveTest 84144 = true := by kernel_check_true
private theorem target84144 : target (flat 84144) = 33201 := of_decide_eq_true (by kernel_check_true)

private theorem move84145 : moveTest 84145 = true := by kernel_check_true
private theorem target84145 : target (flat 84145) = 33221 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 84139 ≤ a) (hi : a < 84146) :
    CheckedAddress a := by
  have choice : a = 84139 ∨ a = 84140 ∨ a = 84141 ∨ a = 84142 ∨ a = 84143 ∨ a = 84144 ∨ a = 84145 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84139]
    exact ⟨move84139, price33198⟩
  · unfold CheckedAddress
    rw [target84140]
    exact ⟨move84140, price33217⟩
  · unfold CheckedAddress
    rw [target84141]
    exact ⟨move84141, price33219⟩
  · unfold CheckedAddress
    rw [target84142]
    exact ⟨move84142, price33220⟩
  · unfold CheckedAddress
    rw [target84143]
    exact ⟨move84143, price33172⟩
  · unfold CheckedAddress
    rw [target84144]
    exact ⟨move84144, price33201⟩
  · unfold CheckedAddress
    rw [target84145]
    exact ⟨move84145, price33221⟩

end Levine.RankThreeLowCharts.Chart560
