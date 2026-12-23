import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57359 : moveTest 57359 = true := by kernel_check_true
private theorem target57359 : target (flat 57359) = 18988 := of_decide_eq_true (by kernel_check_true)

private theorem move57360 : moveTest 57360 = true := by kernel_check_true
private theorem target57360 : target (flat 57360) = 18992 := of_decide_eq_true (by kernel_check_true)

private theorem move57361 : moveTest 57361 = true := by kernel_check_true
private theorem target57361 : target (flat 57361) = 19010 := of_decide_eq_true (by kernel_check_true)

private theorem move57362 : moveTest 57362 = true := by kernel_check_true
private theorem target57362 : target (flat 57362) = 19010 := of_decide_eq_true (by kernel_check_true)

private theorem move57363 : moveTest 57363 = true := by kernel_check_true
private theorem target57363 : target (flat 57363) = 19022 := of_decide_eq_true (by kernel_check_true)

private theorem move57364 : moveTest 57364 = true := by kernel_check_true
private theorem target57364 : target (flat 57364) = 19014 := of_decide_eq_true (by kernel_check_true)

private theorem move57365 : moveTest 57365 = true := by kernel_check_true
private theorem target57365 : target (flat 57365) = 19014 := of_decide_eq_true (by kernel_check_true)

private theorem move57366 : moveTest 57366 = true := by kernel_check_true
private theorem target57366 : target (flat 57366) = 19013 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 57359 ≤ a) (hi : a < 57367) :
    CheckedAddress a := by
  have choice : a = 57359 ∨ a = 57360 ∨ a = 57361 ∨ a = 57362 ∨ a = 57363 ∨ a = 57364 ∨ a = 57365 ∨ a = 57366 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57359]
    exact ⟨move57359, price18988⟩
  · unfold CheckedAddress
    rw [target57360]
    exact ⟨move57360, price18992⟩
  · unfold CheckedAddress
    rw [target57361]
    exact ⟨move57361, price19010⟩
  · unfold CheckedAddress
    rw [target57362]
    exact ⟨move57362, price19010⟩
  · unfold CheckedAddress
    rw [target57363]
    exact ⟨move57363, price19022⟩
  · unfold CheckedAddress
    rw [target57364]
    exact ⟨move57364, price19014⟩
  · unfold CheckedAddress
    rw [target57365]
    exact ⟨move57365, price19014⟩
  · unfold CheckedAddress
    rw [target57366]
    exact ⟨move57366, price19013⟩

end Levine.RankThreeLowCharts.Chart285
