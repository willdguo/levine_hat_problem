import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45625 : moveTest 45625 = true := by kernel_check_true
private theorem target45625 : target (flat 45625) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45626 : moveTest 45626 = true := by kernel_check_true
private theorem target45626 : target (flat 45626) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45627 : moveTest 45627 = true := by kernel_check_true
private theorem target45627 : target (flat 45627) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45628 : moveTest 45628 = true := by kernel_check_true
private theorem target45628 : target (flat 45628) = 16627 := of_decide_eq_true (by kernel_check_true)

private theorem move45629 : moveTest 45629 = true := by kernel_check_true
private theorem target45629 : target (flat 45629) = 16630 := of_decide_eq_true (by kernel_check_true)

private theorem move45630 : moveTest 45630 = true := by kernel_check_true
private theorem target45630 : target (flat 45630) = 16632 := of_decide_eq_true (by kernel_check_true)

private theorem move45631 : moveTest 45631 = true := by kernel_check_true
private theorem target45631 : target (flat 45631) = 16631 := of_decide_eq_true (by kernel_check_true)

private theorem move45632 : moveTest 45632 = true := by kernel_check_true
private theorem target45632 : target (flat 45632) = 16621 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 45625 ≤ a) (hi : a < 45633) :
    CheckedAddress a := by
  have choice : a = 45625 ∨ a = 45626 ∨ a = 45627 ∨ a = 45628 ∨ a = 45629 ∨ a = 45630 ∨ a = 45631 ∨ a = 45632 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45625]
    exact ⟨move45625, price16627⟩
  · unfold CheckedAddress
    rw [target45626]
    exact ⟨move45626, price16627⟩
  · unfold CheckedAddress
    rw [target45627]
    exact ⟨move45627, price16627⟩
  · unfold CheckedAddress
    rw [target45628]
    exact ⟨move45628, price16627⟩
  · unfold CheckedAddress
    rw [target45629]
    exact ⟨move45629, price16630⟩
  · unfold CheckedAddress
    rw [target45630]
    exact ⟨move45630, price16632⟩
  · unfold CheckedAddress
    rw [target45631]
    exact ⟨move45631, price16631⟩
  · unfold CheckedAddress
    rw [target45632]
    exact ⟨move45632, price16621⟩

end Levine.RankThreeLowCharts.Chart219
