import Levine.RankThreeLowCharts.Chart391SharedShards.Input
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart391SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart391
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66331 : moveTest 66331 = true := by kernel_check_true
private theorem target66331 : target (flat 66331) = 23284 := of_decide_eq_true (by kernel_check_true)

private theorem move66332 : moveTest 66332 = true := by kernel_check_true
private theorem target66332 : target (flat 66332) = 23282 := of_decide_eq_true (by kernel_check_true)

private theorem move66333 : moveTest 66333 = true := by kernel_check_true
private theorem target66333 : target (flat 66333) = 23260 := of_decide_eq_true (by kernel_check_true)

private theorem move66334 : moveTest 66334 = true := by kernel_check_true
private theorem target66334 : target (flat 66334) = 23288 := of_decide_eq_true (by kernel_check_true)

private theorem move66335 : moveTest 66335 = true := by kernel_check_true
private theorem target66335 : target (flat 66335) = 23298 := of_decide_eq_true (by kernel_check_true)

private theorem move66336 : moveTest 66336 = true := by kernel_check_true
private theorem target66336 : target (flat 66336) = 23300 := of_decide_eq_true (by kernel_check_true)

private theorem move66337 : moveTest 66337 = true := by kernel_check_true
private theorem target66337 : target (flat 66337) = 23286 := of_decide_eq_true (by kernel_check_true)

private theorem move66338 : moveTest 66338 = true := by kernel_check_true
private theorem target66338 : target (flat 66338) = 23281 := of_decide_eq_true (by kernel_check_true)

private theorem move66339 : moveTest 66339 = true := by kernel_check_true
private theorem target66339 : target (flat 66339) = 23290 := of_decide_eq_true (by kernel_check_true)

private theorem move66340 : moveTest 66340 = true := by kernel_check_true
private theorem target66340 : target (flat 66340) = 23266 := of_decide_eq_true (by kernel_check_true)

private theorem move66341 : moveTest 66341 = true := by kernel_check_true
private theorem target66341 : target (flat 66341) = 23315 := of_decide_eq_true (by kernel_check_true)

private theorem move66342 : moveTest 66342 = true := by kernel_check_true
private theorem target66342 : target (flat 66342) = 23313 := of_decide_eq_true (by kernel_check_true)

private theorem move66343 : moveTest 66343 = true := by kernel_check_true
private theorem target66343 : target (flat 66343) = 23272 := of_decide_eq_true (by kernel_check_true)

private theorem move66344 : moveTest 66344 = true := by kernel_check_true
private theorem target66344 : target (flat 66344) = 23270 := of_decide_eq_true (by kernel_check_true)

private theorem move66345 : moveTest 66345 = true := by kernel_check_true
private theorem target66345 : target (flat 66345) = 23276 := of_decide_eq_true (by kernel_check_true)

private theorem move66346 : moveTest 66346 = true := by kernel_check_true
private theorem target66346 : target (flat 66346) = 23258 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 66331 ≤ a) (hi : a < 66347) :
    CheckedAddress a := by
  have choice : a = 66331 ∨ a = 66332 ∨ a = 66333 ∨ a = 66334 ∨ a = 66335 ∨ a = 66336 ∨ a = 66337 ∨ a = 66338 ∨ a = 66339 ∨ a = 66340 ∨ a = 66341 ∨ a = 66342 ∨ a = 66343 ∨ a = 66344 ∨ a = 66345 ∨ a = 66346 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66331]
    exact ⟨move66331, price23284⟩
  · unfold CheckedAddress
    rw [target66332]
    exact ⟨move66332, price23282⟩
  · unfold CheckedAddress
    rw [target66333]
    exact ⟨move66333, price23260⟩
  · unfold CheckedAddress
    rw [target66334]
    exact ⟨move66334, price23288⟩
  · unfold CheckedAddress
    rw [target66335]
    exact ⟨move66335, price23298⟩
  · unfold CheckedAddress
    rw [target66336]
    exact ⟨move66336, price23300⟩
  · unfold CheckedAddress
    rw [target66337]
    exact ⟨move66337, price23286⟩
  · unfold CheckedAddress
    rw [target66338]
    exact ⟨move66338, price23281⟩
  · unfold CheckedAddress
    rw [target66339]
    exact ⟨move66339, price23290⟩
  · unfold CheckedAddress
    rw [target66340]
    exact ⟨move66340, price23266⟩
  · unfold CheckedAddress
    rw [target66341]
    exact ⟨move66341, price23315⟩
  · unfold CheckedAddress
    rw [target66342]
    exact ⟨move66342, price23313⟩
  · unfold CheckedAddress
    rw [target66343]
    exact ⟨move66343, price23272⟩
  · unfold CheckedAddress
    rw [target66344]
    exact ⟨move66344, price23270⟩
  · unfold CheckedAddress
    rw [target66345]
    exact ⟨move66345, price23276⟩
  · unfold CheckedAddress
    rw [target66346]
    exact ⟨move66346, price23258⟩

end Levine.RankThreeLowCharts.Chart391
