import Levine.RankThreeLowCharts.Chart796SharedShards.Input
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart796
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move97342 : moveTest 97342 = true := by kernel_check_true
private theorem target97342 : target (flat 97342) = 41323 := of_decide_eq_true (by kernel_check_true)

private theorem move97343 : moveTest 97343 = true := by kernel_check_true
private theorem target97343 : target (flat 97343) = 41300 := of_decide_eq_true (by kernel_check_true)

private theorem move97344 : moveTest 97344 = true := by kernel_check_true
private theorem target97344 : target (flat 97344) = 41308 := of_decide_eq_true (by kernel_check_true)

private theorem move97345 : moveTest 97345 = true := by kernel_check_true
private theorem target97345 : target (flat 97345) = 41304 := of_decide_eq_true (by kernel_check_true)

private theorem move97346 : moveTest 97346 = true := by kernel_check_true
private theorem target97346 : target (flat 97346) = 41312 := of_decide_eq_true (by kernel_check_true)

private theorem move97347 : moveTest 97347 = true := by kernel_check_true
private theorem target97347 : target (flat 97347) = 41301 := of_decide_eq_true (by kernel_check_true)

private theorem move97348 : moveTest 97348 = true := by kernel_check_true
private theorem target97348 : target (flat 97348) = 41309 := of_decide_eq_true (by kernel_check_true)

private theorem move97349 : moveTest 97349 = true := by kernel_check_true
private theorem target97349 : target (flat 97349) = 41275 := of_decide_eq_true (by kernel_check_true)

private theorem move97350 : moveTest 97350 = true := by kernel_check_true
private theorem target97350 : target (flat 97350) = 41305 := of_decide_eq_true (by kernel_check_true)

private theorem move97351 : moveTest 97351 = true := by kernel_check_true
private theorem target97351 : target (flat 97351) = 41313 := of_decide_eq_true (by kernel_check_true)

private theorem move97352 : moveTest 97352 = true := by kernel_check_true
private theorem target97352 : target (flat 97352) = 41271 := of_decide_eq_true (by kernel_check_true)

private theorem move97353 : moveTest 97353 = true := by kernel_check_true
private theorem target97353 : target (flat 97353) = 41331 := of_decide_eq_true (by kernel_check_true)

private theorem move97354 : moveTest 97354 = true := by kernel_check_true
private theorem target97354 : target (flat 97354) = 41295 := of_decide_eq_true (by kernel_check_true)

private theorem move97355 : moveTest 97355 = true := by kernel_check_true
private theorem target97355 : target (flat 97355) = 41269 := of_decide_eq_true (by kernel_check_true)

private theorem move97356 : moveTest 97356 = true := by kernel_check_true
private theorem target97356 : target (flat 97356) = 41337 := of_decide_eq_true (by kernel_check_true)

private theorem move97357 : moveTest 97357 = true := by kernel_check_true
private theorem target97357 : target (flat 97357) = 41335 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 97342 ≤ a) (hi : a < 97358) :
    CheckedAddress a := by
  have choice : a = 97342 ∨ a = 97343 ∨ a = 97344 ∨ a = 97345 ∨ a = 97346 ∨ a = 97347 ∨ a = 97348 ∨ a = 97349 ∨ a = 97350 ∨ a = 97351 ∨ a = 97352 ∨ a = 97353 ∨ a = 97354 ∨ a = 97355 ∨ a = 97356 ∨ a = 97357 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target97342]
    exact ⟨move97342, price41323⟩
  · unfold CheckedAddress
    rw [target97343]
    exact ⟨move97343, price41300⟩
  · unfold CheckedAddress
    rw [target97344]
    exact ⟨move97344, price41308⟩
  · unfold CheckedAddress
    rw [target97345]
    exact ⟨move97345, price41304⟩
  · unfold CheckedAddress
    rw [target97346]
    exact ⟨move97346, price41312⟩
  · unfold CheckedAddress
    rw [target97347]
    exact ⟨move97347, price41301⟩
  · unfold CheckedAddress
    rw [target97348]
    exact ⟨move97348, price41309⟩
  · unfold CheckedAddress
    rw [target97349]
    exact ⟨move97349, price41275⟩
  · unfold CheckedAddress
    rw [target97350]
    exact ⟨move97350, price41305⟩
  · unfold CheckedAddress
    rw [target97351]
    exact ⟨move97351, price41313⟩
  · unfold CheckedAddress
    rw [target97352]
    exact ⟨move97352, price41271⟩
  · unfold CheckedAddress
    rw [target97353]
    exact ⟨move97353, price41331⟩
  · unfold CheckedAddress
    rw [target97354]
    exact ⟨move97354, price41295⟩
  · unfold CheckedAddress
    rw [target97355]
    exact ⟨move97355, price41269⟩
  · unfold CheckedAddress
    rw [target97356]
    exact ⟨move97356, price41337⟩
  · unfold CheckedAddress
    rw [target97357]
    exact ⟨move97357, price41335⟩

end Levine.RankThreeLowCharts.Chart796
