import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115911 : moveTest 115911 = true := by kernel_check_true
private theorem target115911 : target (flat 115911) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115912 : moveTest 115912 = true := by kernel_check_true
private theorem target115912 : target (flat 115912) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115913 : moveTest 115913 = true := by kernel_check_true
private theorem target115913 : target (flat 115913) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115914 : moveTest 115914 = true := by kernel_check_true
private theorem target115914 : target (flat 115914) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115915 : moveTest 115915 = true := by kernel_check_true
private theorem target115915 : target (flat 115915) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115916 : moveTest 115916 = true := by kernel_check_true
private theorem target115916 : target (flat 115916) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115917 : moveTest 115917 = true := by kernel_check_true
private theorem target115917 : target (flat 115917) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115918 : moveTest 115918 = true := by kernel_check_true
private theorem target115918 : target (flat 115918) = 50488 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 115911 ≤ a) (hi : a < 115919) :
    CheckedAddress a := by
  have choice : a = 115911 ∨ a = 115912 ∨ a = 115913 ∨ a = 115914 ∨ a = 115915 ∨ a = 115916 ∨ a = 115917 ∨ a = 115918 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115911]
    exact ⟨move115911, price50488⟩
  · unfold CheckedAddress
    rw [target115912]
    exact ⟨move115912, price50488⟩
  · unfold CheckedAddress
    rw [target115913]
    exact ⟨move115913, price50486⟩
  · unfold CheckedAddress
    rw [target115914]
    exact ⟨move115914, price50486⟩
  · unfold CheckedAddress
    rw [target115915]
    exact ⟨move115915, price50488⟩
  · unfold CheckedAddress
    rw [target115916]
    exact ⟨move115916, price50488⟩
  · unfold CheckedAddress
    rw [target115917]
    exact ⟨move115917, price50486⟩
  · unfold CheckedAddress
    rw [target115918]
    exact ⟨move115918, price50488⟩

end Levine.RankThreeLowCharts.Chart1520
