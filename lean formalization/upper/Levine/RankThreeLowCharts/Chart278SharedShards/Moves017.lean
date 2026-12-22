import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56903 : moveTest 56903 = true := by kernel_check_true
private theorem target56903 : target (flat 56903) = 18828 := of_decide_eq_true (by kernel_check_true)

private theorem move56904 : moveTest 56904 = true := by kernel_check_true
private theorem target56904 : target (flat 56904) = 18830 := of_decide_eq_true (by kernel_check_true)

private theorem move56905 : moveTest 56905 = true := by kernel_check_true
private theorem target56905 : target (flat 56905) = 18848 := of_decide_eq_true (by kernel_check_true)

private theorem move56906 : moveTest 56906 = true := by kernel_check_true
private theorem target56906 : target (flat 56906) = 18826 := of_decide_eq_true (by kernel_check_true)

private theorem move56907 : moveTest 56907 = true := by kernel_check_true
private theorem target56907 : target (flat 56907) = 18829 := of_decide_eq_true (by kernel_check_true)

private theorem move56908 : moveTest 56908 = true := by kernel_check_true
private theorem target56908 : target (flat 56908) = 18840 := of_decide_eq_true (by kernel_check_true)

private theorem move56909 : moveTest 56909 = true := by kernel_check_true
private theorem target56909 : target (flat 56909) = 18841 := of_decide_eq_true (by kernel_check_true)

private theorem move56910 : moveTest 56910 = true := by kernel_check_true
private theorem target56910 : target (flat 56910) = 18849 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 56903 ≤ a) (hi : a < 56911) :
    CheckedAddress a := by
  have choice : a = 56903 ∨ a = 56904 ∨ a = 56905 ∨ a = 56906 ∨ a = 56907 ∨ a = 56908 ∨ a = 56909 ∨ a = 56910 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56903]
    exact ⟨move56903, price18828⟩
  · unfold CheckedAddress
    rw [target56904]
    exact ⟨move56904, price18830⟩
  · unfold CheckedAddress
    rw [target56905]
    exact ⟨move56905, price18848⟩
  · unfold CheckedAddress
    rw [target56906]
    exact ⟨move56906, price18826⟩
  · unfold CheckedAddress
    rw [target56907]
    exact ⟨move56907, price18829⟩
  · unfold CheckedAddress
    rw [target56908]
    exact ⟨move56908, price18840⟩
  · unfold CheckedAddress
    rw [target56909]
    exact ⟨move56909, price18841⟩
  · unfold CheckedAddress
    rw [target56910]
    exact ⟨move56910, price18849⟩

end Levine.RankThreeLowCharts.Chart278
