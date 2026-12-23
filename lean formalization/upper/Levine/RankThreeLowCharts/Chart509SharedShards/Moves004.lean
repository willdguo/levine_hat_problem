import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80280 : moveTest 80280 = true := by kernel_check_true
private theorem target80280 : target (flat 80280) = 30749 := of_decide_eq_true (by kernel_check_true)

private theorem move80281 : moveTest 80281 = true := by kernel_check_true
private theorem target80281 : target (flat 80281) = 30776 := of_decide_eq_true (by kernel_check_true)

private theorem move80282 : moveTest 80282 = true := by kernel_check_true
private theorem target80282 : target (flat 80282) = 30747 := of_decide_eq_true (by kernel_check_true)

private theorem move80283 : moveTest 80283 = true := by kernel_check_true
private theorem target80283 : target (flat 80283) = 30783 := of_decide_eq_true (by kernel_check_true)

private theorem move80284 : moveTest 80284 = true := by kernel_check_true
private theorem target80284 : target (flat 80284) = 30761 := of_decide_eq_true (by kernel_check_true)

private theorem move80285 : moveTest 80285 = true := by kernel_check_true
private theorem target80285 : target (flat 80285) = 30753 := of_decide_eq_true (by kernel_check_true)

private theorem move80286 : moveTest 80286 = true := by kernel_check_true
private theorem target80286 : target (flat 80286) = 30764 := of_decide_eq_true (by kernel_check_true)

private theorem move80287 : moveTest 80287 = true := by kernel_check_true
private theorem target80287 : target (flat 80287) = 30748 := of_decide_eq_true (by kernel_check_true)

private theorem move80288 : moveTest 80288 = true := by kernel_check_true
private theorem target80288 : target (flat 80288) = 30763 := of_decide_eq_true (by kernel_check_true)

private theorem move80289 : moveTest 80289 = true := by kernel_check_true
private theorem target80289 : target (flat 80289) = 30748 := of_decide_eq_true (by kernel_check_true)

private theorem move80290 : moveTest 80290 = true := by kernel_check_true
private theorem target80290 : target (flat 80290) = 30750 := of_decide_eq_true (by kernel_check_true)

private theorem move80291 : moveTest 80291 = true := by kernel_check_true
private theorem target80291 : target (flat 80291) = 30764 := of_decide_eq_true (by kernel_check_true)

private theorem move80292 : moveTest 80292 = true := by kernel_check_true
private theorem target80292 : target (flat 80292) = 30752 := of_decide_eq_true (by kernel_check_true)

private theorem move80293 : moveTest 80293 = true := by kernel_check_true
private theorem target80293 : target (flat 80293) = 30766 := of_decide_eq_true (by kernel_check_true)

private theorem move80294 : moveTest 80294 = true := by kernel_check_true
private theorem target80294 : target (flat 80294) = 30783 := of_decide_eq_true (by kernel_check_true)

private theorem move80295 : moveTest 80295 = true := by kernel_check_true
private theorem target80295 : target (flat 80295) = 30761 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 80280 ≤ a) (hi : a < 80296) :
    CheckedAddress a := by
  have choice : a = 80280 ∨ a = 80281 ∨ a = 80282 ∨ a = 80283 ∨ a = 80284 ∨ a = 80285 ∨ a = 80286 ∨ a = 80287 ∨ a = 80288 ∨ a = 80289 ∨ a = 80290 ∨ a = 80291 ∨ a = 80292 ∨ a = 80293 ∨ a = 80294 ∨ a = 80295 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80280]
    exact ⟨move80280, price30749⟩
  · unfold CheckedAddress
    rw [target80281]
    exact ⟨move80281, price30776⟩
  · unfold CheckedAddress
    rw [target80282]
    exact ⟨move80282, price30747⟩
  · unfold CheckedAddress
    rw [target80283]
    exact ⟨move80283, price30783⟩
  · unfold CheckedAddress
    rw [target80284]
    exact ⟨move80284, price30761⟩
  · unfold CheckedAddress
    rw [target80285]
    exact ⟨move80285, price30753⟩
  · unfold CheckedAddress
    rw [target80286]
    exact ⟨move80286, price30764⟩
  · unfold CheckedAddress
    rw [target80287]
    exact ⟨move80287, price30748⟩
  · unfold CheckedAddress
    rw [target80288]
    exact ⟨move80288, price30763⟩
  · unfold CheckedAddress
    rw [target80289]
    exact ⟨move80289, price30748⟩
  · unfold CheckedAddress
    rw [target80290]
    exact ⟨move80290, price30750⟩
  · unfold CheckedAddress
    rw [target80291]
    exact ⟨move80291, price30764⟩
  · unfold CheckedAddress
    rw [target80292]
    exact ⟨move80292, price30752⟩
  · unfold CheckedAddress
    rw [target80293]
    exact ⟨move80293, price30766⟩
  · unfold CheckedAddress
    rw [target80294]
    exact ⟨move80294, price30783⟩
  · unfold CheckedAddress
    rw [target80295]
    exact ⟨move80295, price30761⟩

end Levine.RankThreeLowCharts.Chart509
