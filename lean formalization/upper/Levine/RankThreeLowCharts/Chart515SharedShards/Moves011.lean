import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80906 : moveTest 80906 = true := by kernel_check_true
private theorem target80906 : target (flat 80906) = 30914 := of_decide_eq_true (by kernel_check_true)

private theorem move80907 : moveTest 80907 = true := by kernel_check_true
private theorem target80907 : target (flat 80907) = 30915 := of_decide_eq_true (by kernel_check_true)

private theorem move80908 : moveTest 80908 = true := by kernel_check_true
private theorem target80908 : target (flat 80908) = 30927 := of_decide_eq_true (by kernel_check_true)

private theorem move80909 : moveTest 80909 = true := by kernel_check_true
private theorem target80909 : target (flat 80909) = 30925 := of_decide_eq_true (by kernel_check_true)

private theorem move80910 : moveTest 80910 = true := by kernel_check_true
private theorem target80910 : target (flat 80910) = 30921 := of_decide_eq_true (by kernel_check_true)

private theorem move80911 : moveTest 80911 = true := by kernel_check_true
private theorem target80911 : target (flat 80911) = 30930 := of_decide_eq_true (by kernel_check_true)

private theorem move80912 : moveTest 80912 = true := by kernel_check_true
private theorem target80912 : target (flat 80912) = 30931 := of_decide_eq_true (by kernel_check_true)

private theorem move80913 : moveTest 80913 = true := by kernel_check_true
private theorem target80913 : target (flat 80913) = 30918 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 80906 ≤ a) (hi : a < 80914) :
    CheckedAddress a := by
  have choice : a = 80906 ∨ a = 80907 ∨ a = 80908 ∨ a = 80909 ∨ a = 80910 ∨ a = 80911 ∨ a = 80912 ∨ a = 80913 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80906]
    exact ⟨move80906, price30914⟩
  · unfold CheckedAddress
    rw [target80907]
    exact ⟨move80907, price30915⟩
  · unfold CheckedAddress
    rw [target80908]
    exact ⟨move80908, price30927⟩
  · unfold CheckedAddress
    rw [target80909]
    exact ⟨move80909, price30925⟩
  · unfold CheckedAddress
    rw [target80910]
    exact ⟨move80910, price30921⟩
  · unfold CheckedAddress
    rw [target80911]
    exact ⟨move80911, price30930⟩
  · unfold CheckedAddress
    rw [target80912]
    exact ⟨move80912, price30931⟩
  · unfold CheckedAddress
    rw [target80913]
    exact ⟨move80913, price30918⟩

end Levine.RankThreeLowCharts.Chart515
