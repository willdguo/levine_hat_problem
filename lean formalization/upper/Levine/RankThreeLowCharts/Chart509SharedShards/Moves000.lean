import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80216 : moveTest 80216 = true := by kernel_check_true
private theorem target80216 : target (flat 80216) = 30758 := of_decide_eq_true (by kernel_check_true)

private theorem move80217 : moveTest 80217 = true := by kernel_check_true
private theorem target80217 : target (flat 80217) = 30744 := of_decide_eq_true (by kernel_check_true)

private theorem move80218 : moveTest 80218 = true := by kernel_check_true
private theorem target80218 : target (flat 80218) = 30744 := of_decide_eq_true (by kernel_check_true)

private theorem move80219 : moveTest 80219 = true := by kernel_check_true
private theorem target80219 : target (flat 80219) = 30758 := of_decide_eq_true (by kernel_check_true)

private theorem move80220 : moveTest 80220 = true := by kernel_check_true
private theorem target80220 : target (flat 80220) = 30736 := of_decide_eq_true (by kernel_check_true)

private theorem move80221 : moveTest 80221 = true := by kernel_check_true
private theorem target80221 : target (flat 80221) = 30734 := of_decide_eq_true (by kernel_check_true)

private theorem move80222 : moveTest 80222 = true := by kernel_check_true
private theorem target80222 : target (flat 80222) = 30734 := of_decide_eq_true (by kernel_check_true)

private theorem move80223 : moveTest 80223 = true := by kernel_check_true
private theorem target80223 : target (flat 80223) = 30736 := of_decide_eq_true (by kernel_check_true)

private theorem move80224 : moveTest 80224 = true := by kernel_check_true
private theorem target80224 : target (flat 80224) = 30759 := of_decide_eq_true (by kernel_check_true)

private theorem move80225 : moveTest 80225 = true := by kernel_check_true
private theorem target80225 : target (flat 80225) = 30745 := of_decide_eq_true (by kernel_check_true)

private theorem move80226 : moveTest 80226 = true := by kernel_check_true
private theorem target80226 : target (flat 80226) = 30745 := of_decide_eq_true (by kernel_check_true)

private theorem move80227 : moveTest 80227 = true := by kernel_check_true
private theorem target80227 : target (flat 80227) = 30759 := of_decide_eq_true (by kernel_check_true)

private theorem move80228 : moveTest 80228 = true := by kernel_check_true
private theorem target80228 : target (flat 80228) = 30739 := of_decide_eq_true (by kernel_check_true)

private theorem move80229 : moveTest 80229 = true := by kernel_check_true
private theorem target80229 : target (flat 80229) = 30738 := of_decide_eq_true (by kernel_check_true)

private theorem move80230 : moveTest 80230 = true := by kernel_check_true
private theorem target80230 : target (flat 80230) = 30732 := of_decide_eq_true (by kernel_check_true)

private theorem move80231 : moveTest 80231 = true := by kernel_check_true
private theorem target80231 : target (flat 80231) = 30737 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 80216 ≤ a) (hi : a < 80232) :
    CheckedAddress a := by
  have choice : a = 80216 ∨ a = 80217 ∨ a = 80218 ∨ a = 80219 ∨ a = 80220 ∨ a = 80221 ∨ a = 80222 ∨ a = 80223 ∨ a = 80224 ∨ a = 80225 ∨ a = 80226 ∨ a = 80227 ∨ a = 80228 ∨ a = 80229 ∨ a = 80230 ∨ a = 80231 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80216]
    exact ⟨move80216, price30758⟩
  · unfold CheckedAddress
    rw [target80217]
    exact ⟨move80217, price30744⟩
  · unfold CheckedAddress
    rw [target80218]
    exact ⟨move80218, price30744⟩
  · unfold CheckedAddress
    rw [target80219]
    exact ⟨move80219, price30758⟩
  · unfold CheckedAddress
    rw [target80220]
    exact ⟨move80220, price30736⟩
  · unfold CheckedAddress
    rw [target80221]
    exact ⟨move80221, price30734⟩
  · unfold CheckedAddress
    rw [target80222]
    exact ⟨move80222, price30734⟩
  · unfold CheckedAddress
    rw [target80223]
    exact ⟨move80223, price30736⟩
  · unfold CheckedAddress
    rw [target80224]
    exact ⟨move80224, price30759⟩
  · unfold CheckedAddress
    rw [target80225]
    exact ⟨move80225, price30745⟩
  · unfold CheckedAddress
    rw [target80226]
    exact ⟨move80226, price30745⟩
  · unfold CheckedAddress
    rw [target80227]
    exact ⟨move80227, price30759⟩
  · unfold CheckedAddress
    rw [target80228]
    exact ⟨move80228, price30739⟩
  · unfold CheckedAddress
    rw [target80229]
    exact ⟨move80229, price30738⟩
  · unfold CheckedAddress
    rw [target80230]
    exact ⟨move80230, price30732⟩
  · unfold CheckedAddress
    rw [target80231]
    exact ⟨move80231, price30737⟩

end Levine.RankThreeLowCharts.Chart509
