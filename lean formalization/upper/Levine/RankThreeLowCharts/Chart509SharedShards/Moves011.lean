import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80392 : moveTest 80392 = true := by kernel_check_true
private theorem target80392 : target (flat 80392) = 30772 := of_decide_eq_true (by kernel_check_true)

private theorem move80393 : moveTest 80393 = true := by kernel_check_true
private theorem target80393 : target (flat 80393) = 30775 := of_decide_eq_true (by kernel_check_true)

private theorem move80394 : moveTest 80394 = true := by kernel_check_true
private theorem target80394 : target (flat 80394) = 30742 := of_decide_eq_true (by kernel_check_true)

private theorem move80395 : moveTest 80395 = true := by kernel_check_true
private theorem target80395 : target (flat 80395) = 30758 := of_decide_eq_true (by kernel_check_true)

private theorem move80396 : moveTest 80396 = true := by kernel_check_true
private theorem target80396 : target (flat 80396) = 30739 := of_decide_eq_true (by kernel_check_true)

private theorem move80397 : moveTest 80397 = true := by kernel_check_true
private theorem target80397 : target (flat 80397) = 30732 := of_decide_eq_true (by kernel_check_true)

private theorem move80398 : moveTest 80398 = true := by kernel_check_true
private theorem target80398 : target (flat 80398) = 30769 := of_decide_eq_true (by kernel_check_true)

private theorem move80399 : moveTest 80399 = true := by kernel_check_true
private theorem target80399 : target (flat 80399) = 30785 := of_decide_eq_true (by kernel_check_true)

private theorem move80400 : moveTest 80400 = true := by kernel_check_true
private theorem target80400 : target (flat 80400) = 30773 := of_decide_eq_true (by kernel_check_true)

private theorem move80401 : moveTest 80401 = true := by kernel_check_true
private theorem target80401 : target (flat 80401) = 30740 := of_decide_eq_true (by kernel_check_true)

private theorem move80402 : moveTest 80402 = true := by kernel_check_true
private theorem target80402 : target (flat 80402) = 30781 := of_decide_eq_true (by kernel_check_true)

private theorem move80403 : moveTest 80403 = true := by kernel_check_true
private theorem target80403 : target (flat 80403) = 30787 := of_decide_eq_true (by kernel_check_true)

private theorem move80404 : moveTest 80404 = true := by kernel_check_true
private theorem target80404 : target (flat 80404) = 30754 := of_decide_eq_true (by kernel_check_true)

private theorem move80405 : moveTest 80405 = true := by kernel_check_true
private theorem target80405 : target (flat 80405) = 30782 := of_decide_eq_true (by kernel_check_true)

private theorem move80406 : moveTest 80406 = true := by kernel_check_true
private theorem target80406 : target (flat 80406) = 30755 := of_decide_eq_true (by kernel_check_true)

private theorem move80407 : moveTest 80407 = true := by kernel_check_true
private theorem target80407 : target (flat 80407) = 30760 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 80392 ≤ a) (hi : a < 80408) :
    CheckedAddress a := by
  have choice : a = 80392 ∨ a = 80393 ∨ a = 80394 ∨ a = 80395 ∨ a = 80396 ∨ a = 80397 ∨ a = 80398 ∨ a = 80399 ∨ a = 80400 ∨ a = 80401 ∨ a = 80402 ∨ a = 80403 ∨ a = 80404 ∨ a = 80405 ∨ a = 80406 ∨ a = 80407 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80392]
    exact ⟨move80392, price30772⟩
  · unfold CheckedAddress
    rw [target80393]
    exact ⟨move80393, price30775⟩
  · unfold CheckedAddress
    rw [target80394]
    exact ⟨move80394, price30742⟩
  · unfold CheckedAddress
    rw [target80395]
    exact ⟨move80395, price30758⟩
  · unfold CheckedAddress
    rw [target80396]
    exact ⟨move80396, price30739⟩
  · unfold CheckedAddress
    rw [target80397]
    exact ⟨move80397, price30732⟩
  · unfold CheckedAddress
    rw [target80398]
    exact ⟨move80398, price30769⟩
  · unfold CheckedAddress
    rw [target80399]
    exact ⟨move80399, price30785⟩
  · unfold CheckedAddress
    rw [target80400]
    exact ⟨move80400, price30773⟩
  · unfold CheckedAddress
    rw [target80401]
    exact ⟨move80401, price30740⟩
  · unfold CheckedAddress
    rw [target80402]
    exact ⟨move80402, price30781⟩
  · unfold CheckedAddress
    rw [target80403]
    exact ⟨move80403, price30787⟩
  · unfold CheckedAddress
    rw [target80404]
    exact ⟨move80404, price30754⟩
  · unfold CheckedAddress
    rw [target80405]
    exact ⟨move80405, price30782⟩
  · unfold CheckedAddress
    rw [target80406]
    exact ⟨move80406, price30755⟩
  · unfold CheckedAddress
    rw [target80407]
    exact ⟨move80407, price30760⟩

end Levine.RankThreeLowCharts.Chart509
