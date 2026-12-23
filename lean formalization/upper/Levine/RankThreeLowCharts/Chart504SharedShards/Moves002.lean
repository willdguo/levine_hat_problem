import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79696 : moveTest 79696 = true := by kernel_check_true
private theorem target79696 : target (flat 79696) = 30611 := of_decide_eq_true (by kernel_check_true)

private theorem move79697 : moveTest 79697 = true := by kernel_check_true
private theorem target79697 : target (flat 79697) = 30611 := of_decide_eq_true (by kernel_check_true)

private theorem move79698 : moveTest 79698 = true := by kernel_check_true
private theorem target79698 : target (flat 79698) = 30613 := of_decide_eq_true (by kernel_check_true)

private theorem move79699 : moveTest 79699 = true := by kernel_check_true
private theorem target79699 : target (flat 79699) = 30613 := of_decide_eq_true (by kernel_check_true)

private theorem move79700 : moveTest 79700 = true := by kernel_check_true
private theorem target79700 : target (flat 79700) = 30606 := of_decide_eq_true (by kernel_check_true)

private theorem move79701 : moveTest 79701 = true := by kernel_check_true
private theorem target79701 : target (flat 79701) = 30606 := of_decide_eq_true (by kernel_check_true)

private theorem move79702 : moveTest 79702 = true := by kernel_check_true
private theorem target79702 : target (flat 79702) = 30610 := of_decide_eq_true (by kernel_check_true)

private theorem move79703 : moveTest 79703 = true := by kernel_check_true
private theorem target79703 : target (flat 79703) = 30610 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 79696 ≤ a) (hi : a < 79704) :
    CheckedAddress a := by
  have choice : a = 79696 ∨ a = 79697 ∨ a = 79698 ∨ a = 79699 ∨ a = 79700 ∨ a = 79701 ∨ a = 79702 ∨ a = 79703 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79696]
    exact ⟨move79696, price30611⟩
  · unfold CheckedAddress
    rw [target79697]
    exact ⟨move79697, price30611⟩
  · unfold CheckedAddress
    rw [target79698]
    exact ⟨move79698, price30613⟩
  · unfold CheckedAddress
    rw [target79699]
    exact ⟨move79699, price30613⟩
  · unfold CheckedAddress
    rw [target79700]
    exact ⟨move79700, price30606⟩
  · unfold CheckedAddress
    rw [target79701]
    exact ⟨move79701, price30606⟩
  · unfold CheckedAddress
    rw [target79702]
    exact ⟨move79702, price30610⟩
  · unfold CheckedAddress
    rw [target79703]
    exact ⟨move79703, price30610⟩

end Levine.RankThreeLowCharts.Chart504
