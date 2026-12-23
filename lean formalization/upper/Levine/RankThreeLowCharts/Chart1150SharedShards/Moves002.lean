import Levine.RankThreeLowCharts.Chart1150SharedShards.Input
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109910 : moveTest 109910 = true := by kernel_check_true
private theorem target109910 : target (flat 109910) = 46354 := of_decide_eq_true (by kernel_check_true)

private theorem move109911 : moveTest 109911 = true := by kernel_check_true
private theorem target109911 : target (flat 109911) = 46379 := of_decide_eq_true (by kernel_check_true)

private theorem move109912 : moveTest 109912 = true := by kernel_check_true
private theorem target109912 : target (flat 109912) = 46357 := of_decide_eq_true (by kernel_check_true)

private theorem move109913 : moveTest 109913 = true := by kernel_check_true
private theorem target109913 : target (flat 109913) = 46352 := of_decide_eq_true (by kernel_check_true)

private theorem move109914 : moveTest 109914 = true := by kernel_check_true
private theorem target109914 : target (flat 109914) = 46343 := of_decide_eq_true (by kernel_check_true)

private theorem move109915 : moveTest 109915 = true := by kernel_check_true
private theorem target109915 : target (flat 109915) = 46341 := of_decide_eq_true (by kernel_check_true)

private theorem move109916 : moveTest 109916 = true := by kernel_check_true
private theorem target109916 : target (flat 109916) = 46378 := of_decide_eq_true (by kernel_check_true)

private theorem move109917 : moveTest 109917 = true := by kernel_check_true
private theorem target109917 : target (flat 109917) = 46373 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 109910 ≤ a) (hi : a < 109918) :
    CheckedAddress a := by
  have choice : a = 109910 ∨ a = 109911 ∨ a = 109912 ∨ a = 109913 ∨ a = 109914 ∨ a = 109915 ∨ a = 109916 ∨ a = 109917 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109910]
    exact ⟨move109910, price46354⟩
  · unfold CheckedAddress
    rw [target109911]
    exact ⟨move109911, price46379⟩
  · unfold CheckedAddress
    rw [target109912]
    exact ⟨move109912, price46357⟩
  · unfold CheckedAddress
    rw [target109913]
    exact ⟨move109913, price46352⟩
  · unfold CheckedAddress
    rw [target109914]
    exact ⟨move109914, price46343⟩
  · unfold CheckedAddress
    rw [target109915]
    exact ⟨move109915, price46341⟩
  · unfold CheckedAddress
    rw [target109916]
    exact ⟨move109916, price46378⟩
  · unfold CheckedAddress
    rw [target109917]
    exact ⟨move109917, price46373⟩

end Levine.RankThreeLowCharts.Chart1150
