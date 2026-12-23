import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62358 : moveTest 62358 = true := by kernel_check_true
private theorem target62358 : target (flat 62358) = 21088 := of_decide_eq_true (by kernel_check_true)

private theorem move62359 : moveTest 62359 = true := by kernel_check_true
private theorem target62359 : target (flat 62359) = 21084 := of_decide_eq_true (by kernel_check_true)

private theorem move62360 : moveTest 62360 = true := by kernel_check_true
private theorem target62360 : target (flat 62360) = 21088 := of_decide_eq_true (by kernel_check_true)

private theorem move62361 : moveTest 62361 = true := by kernel_check_true
private theorem target62361 : target (flat 62361) = 21084 := of_decide_eq_true (by kernel_check_true)

private theorem move62362 : moveTest 62362 = true := by kernel_check_true
private theorem target62362 : target (flat 62362) = 21107 := of_decide_eq_true (by kernel_check_true)

private theorem move62363 : moveTest 62363 = true := by kernel_check_true
private theorem target62363 : target (flat 62363) = 21107 := of_decide_eq_true (by kernel_check_true)

private theorem move62364 : moveTest 62364 = true := by kernel_check_true
private theorem target62364 : target (flat 62364) = 21099 := of_decide_eq_true (by kernel_check_true)

private theorem move62365 : moveTest 62365 = true := by kernel_check_true
private theorem target62365 : target (flat 62365) = 21099 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 62358 ≤ a) (hi : a < 62366) :
    CheckedAddress a := by
  have choice : a = 62358 ∨ a = 62359 ∨ a = 62360 ∨ a = 62361 ∨ a = 62362 ∨ a = 62363 ∨ a = 62364 ∨ a = 62365 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62358]
    exact ⟨move62358, price21088⟩
  · unfold CheckedAddress
    rw [target62359]
    exact ⟨move62359, price21084⟩
  · unfold CheckedAddress
    rw [target62360]
    exact ⟨move62360, price21088⟩
  · unfold CheckedAddress
    rw [target62361]
    exact ⟨move62361, price21084⟩
  · unfold CheckedAddress
    rw [target62362]
    exact ⟨move62362, price21107⟩
  · unfold CheckedAddress
    rw [target62363]
    exact ⟨move62363, price21107⟩
  · unfold CheckedAddress
    rw [target62364]
    exact ⟨move62364, price21099⟩
  · unfold CheckedAddress
    rw [target62365]
    exact ⟨move62365, price21099⟩

end Levine.RankThreeLowCharts.Chart349
