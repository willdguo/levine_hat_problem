import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79736 : moveTest 79736 = true := by kernel_check_true
private theorem target79736 : target (flat 79736) = 30628 := of_decide_eq_true (by kernel_check_true)

private theorem move79737 : moveTest 79737 = true := by kernel_check_true
private theorem target79737 : target (flat 79737) = 30602 := of_decide_eq_true (by kernel_check_true)

private theorem move79738 : moveTest 79738 = true := by kernel_check_true
private theorem target79738 : target (flat 79738) = 30612 := of_decide_eq_true (by kernel_check_true)

private theorem move79739 : moveTest 79739 = true := by kernel_check_true
private theorem target79739 : target (flat 79739) = 30638 := of_decide_eq_true (by kernel_check_true)

private theorem move79740 : moveTest 79740 = true := by kernel_check_true
private theorem target79740 : target (flat 79740) = 30624 := of_decide_eq_true (by kernel_check_true)

private theorem move79741 : moveTest 79741 = true := by kernel_check_true
private theorem target79741 : target (flat 79741) = 30602 := of_decide_eq_true (by kernel_check_true)

private theorem move79742 : moveTest 79742 = true := by kernel_check_true
private theorem target79742 : target (flat 79742) = 30638 := of_decide_eq_true (by kernel_check_true)

private theorem move79743 : moveTest 79743 = true := by kernel_check_true
private theorem target79743 : target (flat 79743) = 30628 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 79736 ≤ a) (hi : a < 79744) :
    CheckedAddress a := by
  have choice : a = 79736 ∨ a = 79737 ∨ a = 79738 ∨ a = 79739 ∨ a = 79740 ∨ a = 79741 ∨ a = 79742 ∨ a = 79743 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79736]
    exact ⟨move79736, price30628⟩
  · unfold CheckedAddress
    rw [target79737]
    exact ⟨move79737, price30602⟩
  · unfold CheckedAddress
    rw [target79738]
    exact ⟨move79738, price30612⟩
  · unfold CheckedAddress
    rw [target79739]
    exact ⟨move79739, price30638⟩
  · unfold CheckedAddress
    rw [target79740]
    exact ⟨move79740, price30624⟩
  · unfold CheckedAddress
    rw [target79741]
    exact ⟨move79741, price30602⟩
  · unfold CheckedAddress
    rw [target79742]
    exact ⟨move79742, price30638⟩
  · unfold CheckedAddress
    rw [target79743]
    exact ⟨move79743, price30628⟩

end Levine.RankThreeLowCharts.Chart504
