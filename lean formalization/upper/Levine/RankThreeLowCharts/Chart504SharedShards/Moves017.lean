import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79816 : moveTest 79816 = true := by kernel_check_true
private theorem target79816 : target (flat 79816) = 30601 := of_decide_eq_true (by kernel_check_true)

private theorem move79817 : moveTest 79817 = true := by kernel_check_true
private theorem target79817 : target (flat 79817) = 30611 := of_decide_eq_true (by kernel_check_true)

private theorem move79818 : moveTest 79818 = true := by kernel_check_true
private theorem target79818 : target (flat 79818) = 30637 := of_decide_eq_true (by kernel_check_true)

private theorem move79819 : moveTest 79819 = true := by kernel_check_true
private theorem target79819 : target (flat 79819) = 30623 := of_decide_eq_true (by kernel_check_true)

private theorem move79820 : moveTest 79820 = true := by kernel_check_true
private theorem target79820 : target (flat 79820) = 30601 := of_decide_eq_true (by kernel_check_true)

private theorem move79821 : moveTest 79821 = true := by kernel_check_true
private theorem target79821 : target (flat 79821) = 30611 := of_decide_eq_true (by kernel_check_true)

private theorem move79822 : moveTest 79822 = true := by kernel_check_true
private theorem target79822 : target (flat 79822) = 30637 := of_decide_eq_true (by kernel_check_true)

private theorem move79823 : moveTest 79823 = true := by kernel_check_true
private theorem target79823 : target (flat 79823) = 30623 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 79816 ≤ a) (hi : a < 79824) :
    CheckedAddress a := by
  have choice : a = 79816 ∨ a = 79817 ∨ a = 79818 ∨ a = 79819 ∨ a = 79820 ∨ a = 79821 ∨ a = 79822 ∨ a = 79823 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79816]
    exact ⟨move79816, price30601⟩
  · unfold CheckedAddress
    rw [target79817]
    exact ⟨move79817, price30611⟩
  · unfold CheckedAddress
    rw [target79818]
    exact ⟨move79818, price30637⟩
  · unfold CheckedAddress
    rw [target79819]
    exact ⟨move79819, price30623⟩
  · unfold CheckedAddress
    rw [target79820]
    exact ⟨move79820, price30601⟩
  · unfold CheckedAddress
    rw [target79821]
    exact ⟨move79821, price30611⟩
  · unfold CheckedAddress
    rw [target79822]
    exact ⟨move79822, price30637⟩
  · unfold CheckedAddress
    rw [target79823]
    exact ⟨move79823, price30623⟩

end Levine.RankThreeLowCharts.Chart504
