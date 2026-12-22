import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56839 : moveTest 56839 = true := by kernel_check_true
private theorem target56839 : target (flat 56839) = 18844 := of_decide_eq_true (by kernel_check_true)

private theorem move56840 : moveTest 56840 = true := by kernel_check_true
private theorem target56840 : target (flat 56840) = 18828 := of_decide_eq_true (by kernel_check_true)

private theorem move56841 : moveTest 56841 = true := by kernel_check_true
private theorem target56841 : target (flat 56841) = 18840 := of_decide_eq_true (by kernel_check_true)

private theorem move56842 : moveTest 56842 = true := by kernel_check_true
private theorem target56842 : target (flat 56842) = 18824 := of_decide_eq_true (by kernel_check_true)

private theorem move56843 : moveTest 56843 = true := by kernel_check_true
private theorem target56843 : target (flat 56843) = 18841 := of_decide_eq_true (by kernel_check_true)

private theorem move56844 : moveTest 56844 = true := by kernel_check_true
private theorem target56844 : target (flat 56844) = 18830 := of_decide_eq_true (by kernel_check_true)

private theorem move56845 : moveTest 56845 = true := by kernel_check_true
private theorem target56845 : target (flat 56845) = 18846 := of_decide_eq_true (by kernel_check_true)

private theorem move56846 : moveTest 56846 = true := by kernel_check_true
private theorem target56846 : target (flat 56846) = 18837 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 56839 ≤ a) (hi : a < 56847) :
    CheckedAddress a := by
  have choice : a = 56839 ∨ a = 56840 ∨ a = 56841 ∨ a = 56842 ∨ a = 56843 ∨ a = 56844 ∨ a = 56845 ∨ a = 56846 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56839]
    exact ⟨move56839, price18844⟩
  · unfold CheckedAddress
    rw [target56840]
    exact ⟨move56840, price18828⟩
  · unfold CheckedAddress
    rw [target56841]
    exact ⟨move56841, price18840⟩
  · unfold CheckedAddress
    rw [target56842]
    exact ⟨move56842, price18824⟩
  · unfold CheckedAddress
    rw [target56843]
    exact ⟨move56843, price18841⟩
  · unfold CheckedAddress
    rw [target56844]
    exact ⟨move56844, price18830⟩
  · unfold CheckedAddress
    rw [target56845]
    exact ⟨move56845, price18846⟩
  · unfold CheckedAddress
    rw [target56846]
    exact ⟨move56846, price18837⟩

end Levine.RankThreeLowCharts.Chart278
