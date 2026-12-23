import Levine.RankThreeLowCharts.Chart796SharedShards.Input
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart796
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move97326 : moveTest 97326 = true := by kernel_check_true
private theorem target97326 : target (flat 97326) = 41289 := of_decide_eq_true (by kernel_check_true)

private theorem move97327 : moveTest 97327 = true := by kernel_check_true
private theorem target97327 : target (flat 97327) = 41288 := of_decide_eq_true (by kernel_check_true)

private theorem move97328 : moveTest 97328 = true := by kernel_check_true
private theorem target97328 : target (flat 97328) = 41287 := of_decide_eq_true (by kernel_check_true)

private theorem move97329 : moveTest 97329 = true := by kernel_check_true
private theorem target97329 : target (flat 97329) = 41286 := of_decide_eq_true (by kernel_check_true)

private theorem move97330 : moveTest 97330 = true := by kernel_check_true
private theorem target97330 : target (flat 97330) = 41319 := of_decide_eq_true (by kernel_check_true)

private theorem move97331 : moveTest 97331 = true := by kernel_check_true
private theorem target97331 : target (flat 97331) = 41333 := of_decide_eq_true (by kernel_check_true)

private theorem move97332 : moveTest 97332 = true := by kernel_check_true
private theorem target97332 : target (flat 97332) = 41343 := of_decide_eq_true (by kernel_check_true)

private theorem move97333 : moveTest 97333 = true := by kernel_check_true
private theorem target97333 : target (flat 97333) = 41284 := of_decide_eq_true (by kernel_check_true)

private theorem move97334 : moveTest 97334 = true := by kernel_check_true
private theorem target97334 : target (flat 97334) = 41318 := of_decide_eq_true (by kernel_check_true)

private theorem move97335 : moveTest 97335 = true := by kernel_check_true
private theorem target97335 : target (flat 97335) = 41332 := of_decide_eq_true (by kernel_check_true)

private theorem move97336 : moveTest 97336 = true := by kernel_check_true
private theorem target97336 : target (flat 97336) = 41342 := of_decide_eq_true (by kernel_check_true)

private theorem move97337 : moveTest 97337 = true := by kernel_check_true
private theorem target97337 : target (flat 97337) = 41285 := of_decide_eq_true (by kernel_check_true)

private theorem move97338 : moveTest 97338 = true := by kernel_check_true
private theorem target97338 : target (flat 97338) = 41317 := of_decide_eq_true (by kernel_check_true)

private theorem move97339 : moveTest 97339 = true := by kernel_check_true
private theorem target97339 : target (flat 97339) = 41316 := of_decide_eq_true (by kernel_check_true)

private theorem move97340 : moveTest 97340 = true := by kernel_check_true
private theorem target97340 : target (flat 97340) = 41267 := of_decide_eq_true (by kernel_check_true)

private theorem move97341 : moveTest 97341 = true := by kernel_check_true
private theorem target97341 : target (flat 97341) = 41321 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 97326 ≤ a) (hi : a < 97342) :
    CheckedAddress a := by
  have choice : a = 97326 ∨ a = 97327 ∨ a = 97328 ∨ a = 97329 ∨ a = 97330 ∨ a = 97331 ∨ a = 97332 ∨ a = 97333 ∨ a = 97334 ∨ a = 97335 ∨ a = 97336 ∨ a = 97337 ∨ a = 97338 ∨ a = 97339 ∨ a = 97340 ∨ a = 97341 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target97326]
    exact ⟨move97326, price41289⟩
  · unfold CheckedAddress
    rw [target97327]
    exact ⟨move97327, price41288⟩
  · unfold CheckedAddress
    rw [target97328]
    exact ⟨move97328, price41287⟩
  · unfold CheckedAddress
    rw [target97329]
    exact ⟨move97329, price41286⟩
  · unfold CheckedAddress
    rw [target97330]
    exact ⟨move97330, price41319⟩
  · unfold CheckedAddress
    rw [target97331]
    exact ⟨move97331, price41333⟩
  · unfold CheckedAddress
    rw [target97332]
    exact ⟨move97332, price41343⟩
  · unfold CheckedAddress
    rw [target97333]
    exact ⟨move97333, price41284⟩
  · unfold CheckedAddress
    rw [target97334]
    exact ⟨move97334, price41318⟩
  · unfold CheckedAddress
    rw [target97335]
    exact ⟨move97335, price41332⟩
  · unfold CheckedAddress
    rw [target97336]
    exact ⟨move97336, price41342⟩
  · unfold CheckedAddress
    rw [target97337]
    exact ⟨move97337, price41285⟩
  · unfold CheckedAddress
    rw [target97338]
    exact ⟨move97338, price41317⟩
  · unfold CheckedAddress
    rw [target97339]
    exact ⟨move97339, price41316⟩
  · unfold CheckedAddress
    rw [target97340]
    exact ⟨move97340, price41267⟩
  · unfold CheckedAddress
    rw [target97341]
    exact ⟨move97341, price41321⟩

end Levine.RankThreeLowCharts.Chart796
