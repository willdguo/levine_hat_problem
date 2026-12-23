import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57407 : moveTest 57407 = true := by kernel_check_true
private theorem target57407 : target (flat 57407) = 19012 := of_decide_eq_true (by kernel_check_true)

private theorem move57408 : moveTest 57408 = true := by kernel_check_true
private theorem target57408 : target (flat 57408) = 19025 := of_decide_eq_true (by kernel_check_true)

private theorem move57409 : moveTest 57409 = true := by kernel_check_true
private theorem target57409 : target (flat 57409) = 19025 := of_decide_eq_true (by kernel_check_true)

private theorem move57410 : moveTest 57410 = true := by kernel_check_true
private theorem target57410 : target (flat 57410) = 19012 := of_decide_eq_true (by kernel_check_true)

private theorem move57411 : moveTest 57411 = true := by kernel_check_true
private theorem target57411 : target (flat 57411) = 18997 := of_decide_eq_true (by kernel_check_true)

private theorem move57412 : moveTest 57412 = true := by kernel_check_true
private theorem target57412 : target (flat 57412) = 18997 := of_decide_eq_true (by kernel_check_true)

private theorem move57413 : moveTest 57413 = true := by kernel_check_true
private theorem target57413 : target (flat 57413) = 19020 := of_decide_eq_true (by kernel_check_true)

private theorem move57414 : moveTest 57414 = true := by kernel_check_true
private theorem target57414 : target (flat 57414) = 19020 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 57407 ≤ a) (hi : a < 57415) :
    CheckedAddress a := by
  have choice : a = 57407 ∨ a = 57408 ∨ a = 57409 ∨ a = 57410 ∨ a = 57411 ∨ a = 57412 ∨ a = 57413 ∨ a = 57414 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57407]
    exact ⟨move57407, price19012⟩
  · unfold CheckedAddress
    rw [target57408]
    exact ⟨move57408, price19025⟩
  · unfold CheckedAddress
    rw [target57409]
    exact ⟨move57409, price19025⟩
  · unfold CheckedAddress
    rw [target57410]
    exact ⟨move57410, price19012⟩
  · unfold CheckedAddress
    rw [target57411]
    exact ⟨move57411, price18997⟩
  · unfold CheckedAddress
    rw [target57412]
    exact ⟨move57412, price18997⟩
  · unfold CheckedAddress
    rw [target57413]
    exact ⟨move57413, price19020⟩
  · unfold CheckedAddress
    rw [target57414]
    exact ⟨move57414, price19020⟩

end Levine.RankThreeLowCharts.Chart285
