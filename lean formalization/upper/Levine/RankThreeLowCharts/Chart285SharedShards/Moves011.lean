import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57415 : moveTest 57415 = true := by kernel_check_true
private theorem target57415 : target (flat 57415) = 18989 := of_decide_eq_true (by kernel_check_true)

private theorem move57416 : moveTest 57416 = true := by kernel_check_true
private theorem target57416 : target (flat 57416) = 18989 := of_decide_eq_true (by kernel_check_true)

private theorem move57417 : moveTest 57417 = true := by kernel_check_true
private theorem target57417 : target (flat 57417) = 18987 := of_decide_eq_true (by kernel_check_true)

private theorem move57418 : moveTest 57418 = true := by kernel_check_true
private theorem target57418 : target (flat 57418) = 19001 := of_decide_eq_true (by kernel_check_true)

private theorem move57419 : moveTest 57419 = true := by kernel_check_true
private theorem target57419 : target (flat 57419) = 19001 := of_decide_eq_true (by kernel_check_true)

private theorem move57420 : moveTest 57420 = true := by kernel_check_true
private theorem target57420 : target (flat 57420) = 18989 := of_decide_eq_true (by kernel_check_true)

private theorem move57421 : moveTest 57421 = true := by kernel_check_true
private theorem target57421 : target (flat 57421) = 18993 := of_decide_eq_true (by kernel_check_true)

private theorem move57422 : moveTest 57422 = true := by kernel_check_true
private theorem target57422 : target (flat 57422) = 18989 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 57415 ≤ a) (hi : a < 57423) :
    CheckedAddress a := by
  have choice : a = 57415 ∨ a = 57416 ∨ a = 57417 ∨ a = 57418 ∨ a = 57419 ∨ a = 57420 ∨ a = 57421 ∨ a = 57422 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57415]
    exact ⟨move57415, price18989⟩
  · unfold CheckedAddress
    rw [target57416]
    exact ⟨move57416, price18989⟩
  · unfold CheckedAddress
    rw [target57417]
    exact ⟨move57417, price18987⟩
  · unfold CheckedAddress
    rw [target57418]
    exact ⟨move57418, price19001⟩
  · unfold CheckedAddress
    rw [target57419]
    exact ⟨move57419, price19001⟩
  · unfold CheckedAddress
    rw [target57420]
    exact ⟨move57420, price18989⟩
  · unfold CheckedAddress
    rw [target57421]
    exact ⟨move57421, price18993⟩
  · unfold CheckedAddress
    rw [target57422]
    exact ⟨move57422, price18989⟩

end Levine.RankThreeLowCharts.Chart285
