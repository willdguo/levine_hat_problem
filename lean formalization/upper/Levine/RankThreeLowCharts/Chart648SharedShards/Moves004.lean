import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89160 : moveTest 89160 = true := by kernel_check_true
private theorem target89160 : target (flat 89160) = 36407 := of_decide_eq_true (by kernel_check_true)

private theorem move89161 : moveTest 89161 = true := by kernel_check_true
private theorem target89161 : target (flat 89161) = 36411 := of_decide_eq_true (by kernel_check_true)

private theorem move89162 : moveTest 89162 = true := by kernel_check_true
private theorem target89162 : target (flat 89162) = 36414 := of_decide_eq_true (by kernel_check_true)

private theorem move89163 : moveTest 89163 = true := by kernel_check_true
private theorem target89163 : target (flat 89163) = 36417 := of_decide_eq_true (by kernel_check_true)

private theorem move89164 : moveTest 89164 = true := by kernel_check_true
private theorem target89164 : target (flat 89164) = 36394 := of_decide_eq_true (by kernel_check_true)

private theorem move89165 : moveTest 89165 = true := by kernel_check_true
private theorem target89165 : target (flat 89165) = 36395 := of_decide_eq_true (by kernel_check_true)

private theorem move89166 : moveTest 89166 = true := by kernel_check_true
private theorem target89166 : target (flat 89166) = 36382 := of_decide_eq_true (by kernel_check_true)

private theorem move89167 : moveTest 89167 = true := by kernel_check_true
private theorem target89167 : target (flat 89167) = 36401 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 89160 ≤ a) (hi : a < 89168) :
    CheckedAddress a := by
  have choice : a = 89160 ∨ a = 89161 ∨ a = 89162 ∨ a = 89163 ∨ a = 89164 ∨ a = 89165 ∨ a = 89166 ∨ a = 89167 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89160]
    exact ⟨move89160, price36407⟩
  · unfold CheckedAddress
    rw [target89161]
    exact ⟨move89161, price36411⟩
  · unfold CheckedAddress
    rw [target89162]
    exact ⟨move89162, price36414⟩
  · unfold CheckedAddress
    rw [target89163]
    exact ⟨move89163, price36417⟩
  · unfold CheckedAddress
    rw [target89164]
    exact ⟨move89164, price36394⟩
  · unfold CheckedAddress
    rw [target89165]
    exact ⟨move89165, price36395⟩
  · unfold CheckedAddress
    rw [target89166]
    exact ⟨move89166, price36382⟩
  · unfold CheckedAddress
    rw [target89167]
    exact ⟨move89167, price36401⟩

end Levine.RankThreeLowCharts.Chart648
