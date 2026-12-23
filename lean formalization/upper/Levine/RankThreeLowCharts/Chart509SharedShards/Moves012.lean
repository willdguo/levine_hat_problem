import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80408 : moveTest 80408 = true := by kernel_check_true
private theorem target80408 : target (flat 80408) = 30737 := of_decide_eq_true (by kernel_check_true)

private theorem move80409 : moveTest 80409 = true := by kernel_check_true
private theorem target80409 : target (flat 80409) = 30772 := of_decide_eq_true (by kernel_check_true)

private theorem move80410 : moveTest 80410 = true := by kernel_check_true
private theorem target80410 : target (flat 80410) = 30778 := of_decide_eq_true (by kernel_check_true)

private theorem move80411 : moveTest 80411 = true := by kernel_check_true
private theorem target80411 : target (flat 80411) = 30780 := of_decide_eq_true (by kernel_check_true)

private theorem move80412 : moveTest 80412 = true := by kernel_check_true
private theorem target80412 : target (flat 80412) = 30757 := of_decide_eq_true (by kernel_check_true)

private theorem move80413 : moveTest 80413 = true := by kernel_check_true
private theorem target80413 : target (flat 80413) = 30743 := of_decide_eq_true (by kernel_check_true)

private theorem move80414 : moveTest 80414 = true := by kernel_check_true
private theorem target80414 : target (flat 80414) = 30741 := of_decide_eq_true (by kernel_check_true)

private theorem move80415 : moveTest 80415 = true := by kernel_check_true
private theorem target80415 : target (flat 80415) = 30756 := of_decide_eq_true (by kernel_check_true)

private theorem move80416 : moveTest 80416 = true := by kernel_check_true
private theorem target80416 : target (flat 80416) = 30741 := of_decide_eq_true (by kernel_check_true)

private theorem move80417 : moveTest 80417 = true := by kernel_check_true
private theorem target80417 : target (flat 80417) = 30757 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 80408 ≤ a) (hi : a < 80418) :
    CheckedAddress a := by
  have choice : a = 80408 ∨ a = 80409 ∨ a = 80410 ∨ a = 80411 ∨ a = 80412 ∨ a = 80413 ∨ a = 80414 ∨ a = 80415 ∨ a = 80416 ∨ a = 80417 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80408]
    exact ⟨move80408, price30737⟩
  · unfold CheckedAddress
    rw [target80409]
    exact ⟨move80409, price30772⟩
  · unfold CheckedAddress
    rw [target80410]
    exact ⟨move80410, price30778⟩
  · unfold CheckedAddress
    rw [target80411]
    exact ⟨move80411, price30780⟩
  · unfold CheckedAddress
    rw [target80412]
    exact ⟨move80412, price30757⟩
  · unfold CheckedAddress
    rw [target80413]
    exact ⟨move80413, price30743⟩
  · unfold CheckedAddress
    rw [target80414]
    exact ⟨move80414, price30741⟩
  · unfold CheckedAddress
    rw [target80415]
    exact ⟨move80415, price30756⟩
  · unfold CheckedAddress
    rw [target80416]
    exact ⟨move80416, price30741⟩
  · unfold CheckedAddress
    rw [target80417]
    exact ⟨move80417, price30757⟩

end Levine.RankThreeLowCharts.Chart509
