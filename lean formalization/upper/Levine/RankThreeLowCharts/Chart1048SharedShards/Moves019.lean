import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107739 : moveTest 107739 = true := by kernel_check_true
private theorem target107739 : target (flat 107739) = 45392 := of_decide_eq_true (by kernel_check_true)

private theorem move107740 : moveTest 107740 = true := by kernel_check_true
private theorem target107740 : target (flat 107740) = 45392 := of_decide_eq_true (by kernel_check_true)

private theorem move107741 : moveTest 107741 = true := by kernel_check_true
private theorem target107741 : target (flat 107741) = 45405 := of_decide_eq_true (by kernel_check_true)

private theorem move107742 : moveTest 107742 = true := by kernel_check_true
private theorem target107742 : target (flat 107742) = 45405 := of_decide_eq_true (by kernel_check_true)

private theorem move107743 : moveTest 107743 = true := by kernel_check_true
private theorem target107743 : target (flat 107743) = 45401 := of_decide_eq_true (by kernel_check_true)

private theorem move107744 : moveTest 107744 = true := by kernel_check_true
private theorem target107744 : target (flat 107744) = 45401 := of_decide_eq_true (by kernel_check_true)

private theorem move107745 : moveTest 107745 = true := by kernel_check_true
private theorem target107745 : target (flat 107745) = 45393 := of_decide_eq_true (by kernel_check_true)

private theorem move107746 : moveTest 107746 = true := by kernel_check_true
private theorem target107746 : target (flat 107746) = 45393 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 107739 ≤ a) (hi : a < 107747) :
    CheckedAddress a := by
  have choice : a = 107739 ∨ a = 107740 ∨ a = 107741 ∨ a = 107742 ∨ a = 107743 ∨ a = 107744 ∨ a = 107745 ∨ a = 107746 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107739]
    exact ⟨move107739, price45392⟩
  · unfold CheckedAddress
    rw [target107740]
    exact ⟨move107740, price45392⟩
  · unfold CheckedAddress
    rw [target107741]
    exact ⟨move107741, price45405⟩
  · unfold CheckedAddress
    rw [target107742]
    exact ⟨move107742, price45405⟩
  · unfold CheckedAddress
    rw [target107743]
    exact ⟨move107743, price45401⟩
  · unfold CheckedAddress
    rw [target107744]
    exact ⟨move107744, price45401⟩
  · unfold CheckedAddress
    rw [target107745]
    exact ⟨move107745, price45393⟩
  · unfold CheckedAddress
    rw [target107746]
    exact ⟨move107746, price45393⟩

end Levine.RankThreeLowCharts.Chart1048
