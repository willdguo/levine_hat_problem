import Levine.RankThreeLowCharts.Chart561SharedShards.Input
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices024

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84170 : moveTest 84170 = true := by kernel_check_true
private theorem target84170 : target (flat 84170) = 33243 := of_decide_eq_true (by kernel_check_true)

private theorem move84171 : moveTest 84171 = true := by kernel_check_true
private theorem target84171 : target (flat 84171) = 33261 := of_decide_eq_true (by kernel_check_true)

private theorem move84172 : moveTest 84172 = true := by kernel_check_true
private theorem target84172 : target (flat 84172) = 33236 := of_decide_eq_true (by kernel_check_true)

private theorem move84173 : moveTest 84173 = true := by kernel_check_true
private theorem target84173 : target (flat 84173) = 33266 := of_decide_eq_true (by kernel_check_true)

private theorem move84174 : moveTest 84174 = true := by kernel_check_true
private theorem target84174 : target (flat 84174) = 33265 := of_decide_eq_true (by kernel_check_true)

private theorem move84175 : moveTest 84175 = true := by kernel_check_true
private theorem target84175 : target (flat 84175) = 33264 := of_decide_eq_true (by kernel_check_true)

private theorem move84176 : moveTest 84176 = true := by kernel_check_true
private theorem target84176 : target (flat 84176) = 33259 := of_decide_eq_true (by kernel_check_true)

private theorem move84177 : moveTest 84177 = true := by kernel_check_true
private theorem target84177 : target (flat 84177) = 33282 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 84170 ≤ a) (hi : a < 84178) :
    CheckedAddress a := by
  have choice : a = 84170 ∨ a = 84171 ∨ a = 84172 ∨ a = 84173 ∨ a = 84174 ∨ a = 84175 ∨ a = 84176 ∨ a = 84177 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84170]
    exact ⟨move84170, price33243⟩
  · unfold CheckedAddress
    rw [target84171]
    exact ⟨move84171, price33261⟩
  · unfold CheckedAddress
    rw [target84172]
    exact ⟨move84172, price33236⟩
  · unfold CheckedAddress
    rw [target84173]
    exact ⟨move84173, price33266⟩
  · unfold CheckedAddress
    rw [target84174]
    exact ⟨move84174, price33265⟩
  · unfold CheckedAddress
    rw [target84175]
    exact ⟨move84175, price33264⟩
  · unfold CheckedAddress
    rw [target84176]
    exact ⟨move84176, price33259⟩
  · unfold CheckedAddress
    rw [target84177]
    exact ⟨move84177, price33282⟩

end Levine.RankThreeLowCharts.Chart561
