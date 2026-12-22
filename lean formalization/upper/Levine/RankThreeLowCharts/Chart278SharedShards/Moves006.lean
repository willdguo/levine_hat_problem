import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56815 : moveTest 56815 = true := by kernel_check_true
private theorem target56815 : target (flat 56815) = 18845 := of_decide_eq_true (by kernel_check_true)

private theorem move56816 : moveTest 56816 = true := by kernel_check_true
private theorem target56816 : target (flat 56816) = 18840 := of_decide_eq_true (by kernel_check_true)

private theorem move56817 : moveTest 56817 = true := by kernel_check_true
private theorem target56817 : target (flat 56817) = 18829 := of_decide_eq_true (by kernel_check_true)

private theorem move56818 : moveTest 56818 = true := by kernel_check_true
private theorem target56818 : target (flat 56818) = 18843 := of_decide_eq_true (by kernel_check_true)

private theorem move56819 : moveTest 56819 = true := by kernel_check_true
private theorem target56819 : target (flat 56819) = 18826 := of_decide_eq_true (by kernel_check_true)

private theorem move56820 : moveTest 56820 = true := by kernel_check_true
private theorem target56820 : target (flat 56820) = 18844 := of_decide_eq_true (by kernel_check_true)

private theorem move56821 : moveTest 56821 = true := by kernel_check_true
private theorem target56821 : target (flat 56821) = 18848 := of_decide_eq_true (by kernel_check_true)

private theorem move56822 : moveTest 56822 = true := by kernel_check_true
private theorem target56822 : target (flat 56822) = 18847 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 56815 ≤ a) (hi : a < 56823) :
    CheckedAddress a := by
  have choice : a = 56815 ∨ a = 56816 ∨ a = 56817 ∨ a = 56818 ∨ a = 56819 ∨ a = 56820 ∨ a = 56821 ∨ a = 56822 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56815]
    exact ⟨move56815, price18845⟩
  · unfold CheckedAddress
    rw [target56816]
    exact ⟨move56816, price18840⟩
  · unfold CheckedAddress
    rw [target56817]
    exact ⟨move56817, price18829⟩
  · unfold CheckedAddress
    rw [target56818]
    exact ⟨move56818, price18843⟩
  · unfold CheckedAddress
    rw [target56819]
    exact ⟨move56819, price18826⟩
  · unfold CheckedAddress
    rw [target56820]
    exact ⟨move56820, price18844⟩
  · unfold CheckedAddress
    rw [target56821]
    exact ⟨move56821, price18848⟩
  · unfold CheckedAddress
    rw [target56822]
    exact ⟨move56822, price18847⟩

end Levine.RankThreeLowCharts.Chart278
