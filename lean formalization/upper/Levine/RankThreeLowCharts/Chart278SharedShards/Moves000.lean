import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56767 : moveTest 56767 = true := by kernel_check_true
private theorem target56767 : target (flat 56767) = 18833 := of_decide_eq_true (by kernel_check_true)

private theorem move56768 : moveTest 56768 = true := by kernel_check_true
private theorem target56768 : target (flat 56768) = 18833 := of_decide_eq_true (by kernel_check_true)

private theorem move56769 : moveTest 56769 = true := by kernel_check_true
private theorem target56769 : target (flat 56769) = 18833 := of_decide_eq_true (by kernel_check_true)

private theorem move56770 : moveTest 56770 = true := by kernel_check_true
private theorem target56770 : target (flat 56770) = 18833 := of_decide_eq_true (by kernel_check_true)

private theorem move56771 : moveTest 56771 = true := by kernel_check_true
private theorem target56771 : target (flat 56771) = 18833 := of_decide_eq_true (by kernel_check_true)

private theorem move56772 : moveTest 56772 = true := by kernel_check_true
private theorem target56772 : target (flat 56772) = 18833 := of_decide_eq_true (by kernel_check_true)

private theorem move56773 : moveTest 56773 = true := by kernel_check_true
private theorem target56773 : target (flat 56773) = 18832 := of_decide_eq_true (by kernel_check_true)

private theorem move56774 : moveTest 56774 = true := by kernel_check_true
private theorem target56774 : target (flat 56774) = 18832 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 56767 ≤ a) (hi : a < 56775) :
    CheckedAddress a := by
  have choice : a = 56767 ∨ a = 56768 ∨ a = 56769 ∨ a = 56770 ∨ a = 56771 ∨ a = 56772 ∨ a = 56773 ∨ a = 56774 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56767]
    exact ⟨move56767, price18833⟩
  · unfold CheckedAddress
    rw [target56768]
    exact ⟨move56768, price18833⟩
  · unfold CheckedAddress
    rw [target56769]
    exact ⟨move56769, price18833⟩
  · unfold CheckedAddress
    rw [target56770]
    exact ⟨move56770, price18833⟩
  · unfold CheckedAddress
    rw [target56771]
    exact ⟨move56771, price18833⟩
  · unfold CheckedAddress
    rw [target56772]
    exact ⟨move56772, price18833⟩
  · unfold CheckedAddress
    rw [target56773]
    exact ⟨move56773, price18832⟩
  · unfold CheckedAddress
    rw [target56774]
    exact ⟨move56774, price18832⟩

end Levine.RankThreeLowCharts.Chart278
