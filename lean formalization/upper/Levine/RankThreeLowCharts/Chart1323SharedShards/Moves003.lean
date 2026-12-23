import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113410 : moveTest 113410 = true := by kernel_check_true
private theorem target113410 : target (flat 113410) = 49196 := of_decide_eq_true (by kernel_check_true)

private theorem move113411 : moveTest 113411 = true := by kernel_check_true
private theorem target113411 : target (flat 113411) = 49218 := of_decide_eq_true (by kernel_check_true)

private theorem move113412 : moveTest 113412 = true := by kernel_check_true
private theorem target113412 : target (flat 113412) = 49188 := of_decide_eq_true (by kernel_check_true)

private theorem move113413 : moveTest 113413 = true := by kernel_check_true
private theorem target113413 : target (flat 113413) = 49195 := of_decide_eq_true (by kernel_check_true)

private theorem move113414 : moveTest 113414 = true := by kernel_check_true
private theorem target113414 : target (flat 113414) = 49190 := of_decide_eq_true (by kernel_check_true)

private theorem move113415 : moveTest 113415 = true := by kernel_check_true
private theorem target113415 : target (flat 113415) = 49192 := of_decide_eq_true (by kernel_check_true)

private theorem move113416 : moveTest 113416 = true := by kernel_check_true
private theorem target113416 : target (flat 113416) = 49210 := of_decide_eq_true (by kernel_check_true)

private theorem move113417 : moveTest 113417 = true := by kernel_check_true
private theorem target113417 : target (flat 113417) = 49194 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 113410 ≤ a) (hi : a < 113418) :
    CheckedAddress a := by
  have choice : a = 113410 ∨ a = 113411 ∨ a = 113412 ∨ a = 113413 ∨ a = 113414 ∨ a = 113415 ∨ a = 113416 ∨ a = 113417 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113410]
    exact ⟨move113410, price49196⟩
  · unfold CheckedAddress
    rw [target113411]
    exact ⟨move113411, price49218⟩
  · unfold CheckedAddress
    rw [target113412]
    exact ⟨move113412, price49188⟩
  · unfold CheckedAddress
    rw [target113413]
    exact ⟨move113413, price49195⟩
  · unfold CheckedAddress
    rw [target113414]
    exact ⟨move113414, price49190⟩
  · unfold CheckedAddress
    rw [target113415]
    exact ⟨move113415, price49192⟩
  · unfold CheckedAddress
    rw [target113416]
    exact ⟨move113416, price49210⟩
  · unfold CheckedAddress
    rw [target113417]
    exact ⟨move113417, price49194⟩

end Levine.RankThreeLowCharts.Chart1323
