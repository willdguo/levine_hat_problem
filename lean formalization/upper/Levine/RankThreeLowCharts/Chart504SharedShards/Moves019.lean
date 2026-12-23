import Levine.RankThreeLowCharts.Chart504SharedShards.Input
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart504SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart504
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move79832 : moveTest 79832 = true := by kernel_check_true
private theorem target79832 : target (flat 79832) = 30628 := of_decide_eq_true (by kernel_check_true)

private theorem move79833 : moveTest 79833 = true := by kernel_check_true
private theorem target79833 : target (flat 79833) = 30624 := of_decide_eq_true (by kernel_check_true)

private theorem move79834 : moveTest 79834 = true := by kernel_check_true
private theorem target79834 : target (flat 79834) = 30628 := of_decide_eq_true (by kernel_check_true)

private theorem move79835 : moveTest 79835 = true := by kernel_check_true
private theorem target79835 : target (flat 79835) = 30624 := of_decide_eq_true (by kernel_check_true)

private theorem move79836 : moveTest 79836 = true := by kernel_check_true
private theorem target79836 : target (flat 79836) = 30616 := of_decide_eq_true (by kernel_check_true)

private theorem move79837 : moveTest 79837 = true := by kernel_check_true
private theorem target79837 : target (flat 79837) = 30616 := of_decide_eq_true (by kernel_check_true)

private theorem move79838 : moveTest 79838 = true := by kernel_check_true
private theorem target79838 : target (flat 79838) = 30620 := of_decide_eq_true (by kernel_check_true)

private theorem move79839 : moveTest 79839 = true := by kernel_check_true
private theorem target79839 : target (flat 79839) = 30620 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 79832 ≤ a) (hi : a < 79840) :
    CheckedAddress a := by
  have choice : a = 79832 ∨ a = 79833 ∨ a = 79834 ∨ a = 79835 ∨ a = 79836 ∨ a = 79837 ∨ a = 79838 ∨ a = 79839 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target79832]
    exact ⟨move79832, price30628⟩
  · unfold CheckedAddress
    rw [target79833]
    exact ⟨move79833, price30624⟩
  · unfold CheckedAddress
    rw [target79834]
    exact ⟨move79834, price30628⟩
  · unfold CheckedAddress
    rw [target79835]
    exact ⟨move79835, price30624⟩
  · unfold CheckedAddress
    rw [target79836]
    exact ⟨move79836, price30616⟩
  · unfold CheckedAddress
    rw [target79837]
    exact ⟨move79837, price30616⟩
  · unfold CheckedAddress
    rw [target79838]
    exact ⟨move79838, price30620⟩
  · unfold CheckedAddress
    rw [target79839]
    exact ⟨move79839, price30620⟩

end Levine.RankThreeLowCharts.Chart504
