import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices011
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

private theorem move80858 : moveTest 80858 = true := by kernel_check_true
private theorem target80858 : target (flat 80858) = 30901 := of_decide_eq_true (by kernel_check_true)

private theorem move80859 : moveTest 80859 = true := by kernel_check_true
private theorem target80859 : target (flat 80859) = 30921 := of_decide_eq_true (by kernel_check_true)

private theorem move80860 : moveTest 80860 = true := by kernel_check_true
private theorem target80860 : target (flat 80860) = 30928 := of_decide_eq_true (by kernel_check_true)

private theorem move80861 : moveTest 80861 = true := by kernel_check_true
private theorem target80861 : target (flat 80861) = 30925 := of_decide_eq_true (by kernel_check_true)

private theorem move80862 : moveTest 80862 = true := by kernel_check_true
private theorem target80862 : target (flat 80862) = 30915 := of_decide_eq_true (by kernel_check_true)

private theorem move80863 : moveTest 80863 = true := by kernel_check_true
private theorem target80863 : target (flat 80863) = 30912 := of_decide_eq_true (by kernel_check_true)

private theorem move80864 : moveTest 80864 = true := by kernel_check_true
private theorem target80864 : target (flat 80864) = 30931 := of_decide_eq_true (by kernel_check_true)

private theorem move80865 : moveTest 80865 = true := by kernel_check_true
private theorem target80865 : target (flat 80865) = 30929 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 80858 ≤ a) (hi : a < 80866) :
    CheckedAddress a := by
  have choice : a = 80858 ∨ a = 80859 ∨ a = 80860 ∨ a = 80861 ∨ a = 80862 ∨ a = 80863 ∨ a = 80864 ∨ a = 80865 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80858]
    exact ⟨move80858, price30901⟩
  · unfold CheckedAddress
    rw [target80859]
    exact ⟨move80859, price30921⟩
  · unfold CheckedAddress
    rw [target80860]
    exact ⟨move80860, price30928⟩
  · unfold CheckedAddress
    rw [target80861]
    exact ⟨move80861, price30925⟩
  · unfold CheckedAddress
    rw [target80862]
    exact ⟨move80862, price30915⟩
  · unfold CheckedAddress
    rw [target80863]
    exact ⟨move80863, price30912⟩
  · unfold CheckedAddress
    rw [target80864]
    exact ⟨move80864, price30931⟩
  · unfold CheckedAddress
    rw [target80865]
    exact ⟨move80865, price30929⟩

end Levine.RankThreeLowCharts.Chart515
