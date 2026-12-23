import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices003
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

private theorem move80296 : moveTest 80296 = true := by kernel_check_true
private theorem target80296 : target (flat 80296) = 30751 := of_decide_eq_true (by kernel_check_true)

private theorem move80297 : moveTest 80297 = true := by kernel_check_true
private theorem target80297 : target (flat 80297) = 30731 := of_decide_eq_true (by kernel_check_true)

private theorem move80298 : moveTest 80298 = true := by kernel_check_true
private theorem target80298 : target (flat 80298) = 30753 := of_decide_eq_true (by kernel_check_true)

private theorem move80299 : moveTest 80299 = true := by kernel_check_true
private theorem target80299 : target (flat 80299) = 30776 := of_decide_eq_true (by kernel_check_true)

private theorem move80300 : moveTest 80300 = true := by kernel_check_true
private theorem target80300 : target (flat 80300) = 30747 := of_decide_eq_true (by kernel_check_true)

private theorem move80301 : moveTest 80301 = true := by kernel_check_true
private theorem target80301 : target (flat 80301) = 30749 := of_decide_eq_true (by kernel_check_true)

private theorem move80302 : moveTest 80302 = true := by kernel_check_true
private theorem target80302 : target (flat 80302) = 30765 := of_decide_eq_true (by kernel_check_true)

private theorem move80303 : moveTest 80303 = true := by kernel_check_true
private theorem target80303 : target (flat 80303) = 30733 := of_decide_eq_true (by kernel_check_true)

private theorem move80304 : moveTest 80304 = true := by kernel_check_true
private theorem target80304 : target (flat 80304) = 30770 := of_decide_eq_true (by kernel_check_true)

private theorem move80305 : moveTest 80305 = true := by kernel_check_true
private theorem target80305 : target (flat 80305) = 30776 := of_decide_eq_true (by kernel_check_true)

private theorem move80306 : moveTest 80306 = true := by kernel_check_true
private theorem target80306 : target (flat 80306) = 30747 := of_decide_eq_true (by kernel_check_true)

private theorem move80307 : moveTest 80307 = true := by kernel_check_true
private theorem target80307 : target (flat 80307) = 30783 := of_decide_eq_true (by kernel_check_true)

private theorem move80308 : moveTest 80308 = true := by kernel_check_true
private theorem target80308 : target (flat 80308) = 30761 := of_decide_eq_true (by kernel_check_true)

private theorem move80309 : moveTest 80309 = true := by kernel_check_true
private theorem target80309 : target (flat 80309) = 30784 := of_decide_eq_true (by kernel_check_true)

private theorem move80310 : moveTest 80310 = true := by kernel_check_true
private theorem target80310 : target (flat 80310) = 30762 := of_decide_eq_true (by kernel_check_true)

private theorem move80311 : moveTest 80311 = true := by kernel_check_true
private theorem target80311 : target (flat 80311) = 30767 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 80296 ≤ a) (hi : a < 80312) :
    CheckedAddress a := by
  have choice : a = 80296 ∨ a = 80297 ∨ a = 80298 ∨ a = 80299 ∨ a = 80300 ∨ a = 80301 ∨ a = 80302 ∨ a = 80303 ∨ a = 80304 ∨ a = 80305 ∨ a = 80306 ∨ a = 80307 ∨ a = 80308 ∨ a = 80309 ∨ a = 80310 ∨ a = 80311 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80296]
    exact ⟨move80296, price30751⟩
  · unfold CheckedAddress
    rw [target80297]
    exact ⟨move80297, price30731⟩
  · unfold CheckedAddress
    rw [target80298]
    exact ⟨move80298, price30753⟩
  · unfold CheckedAddress
    rw [target80299]
    exact ⟨move80299, price30776⟩
  · unfold CheckedAddress
    rw [target80300]
    exact ⟨move80300, price30747⟩
  · unfold CheckedAddress
    rw [target80301]
    exact ⟨move80301, price30749⟩
  · unfold CheckedAddress
    rw [target80302]
    exact ⟨move80302, price30765⟩
  · unfold CheckedAddress
    rw [target80303]
    exact ⟨move80303, price30733⟩
  · unfold CheckedAddress
    rw [target80304]
    exact ⟨move80304, price30770⟩
  · unfold CheckedAddress
    rw [target80305]
    exact ⟨move80305, price30776⟩
  · unfold CheckedAddress
    rw [target80306]
    exact ⟨move80306, price30747⟩
  · unfold CheckedAddress
    rw [target80307]
    exact ⟨move80307, price30783⟩
  · unfold CheckedAddress
    rw [target80308]
    exact ⟨move80308, price30761⟩
  · unfold CheckedAddress
    rw [target80309]
    exact ⟨move80309, price30784⟩
  · unfold CheckedAddress
    rw [target80310]
    exact ⟨move80310, price30762⟩
  · unfold CheckedAddress
    rw [target80311]
    exact ⟨move80311, price30767⟩

end Levine.RankThreeLowCharts.Chart509
