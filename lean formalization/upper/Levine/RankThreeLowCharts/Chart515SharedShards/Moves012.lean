import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80914 : moveTest 80914 = true := by kernel_check_true
private theorem target80914 : target (flat 80914) = 30907 := of_decide_eq_true (by kernel_check_true)

private theorem move80915 : moveTest 80915 = true := by kernel_check_true
private theorem target80915 : target (flat 80915) = 30906 := of_decide_eq_true (by kernel_check_true)

private theorem move80916 : moveTest 80916 = true := by kernel_check_true
private theorem target80916 : target (flat 80916) = 30919 := of_decide_eq_true (by kernel_check_true)

private theorem move80917 : moveTest 80917 = true := by kernel_check_true
private theorem target80917 : target (flat 80917) = 30920 := of_decide_eq_true (by kernel_check_true)

private theorem move80918 : moveTest 80918 = true := by kernel_check_true
private theorem target80918 : target (flat 80918) = 30920 := of_decide_eq_true (by kernel_check_true)

private theorem move80919 : moveTest 80919 = true := by kernel_check_true
private theorem target80919 : target (flat 80919) = 30935 := of_decide_eq_true (by kernel_check_true)

private theorem move80920 : moveTest 80920 = true := by kernel_check_true
private theorem target80920 : target (flat 80920) = 30917 := of_decide_eq_true (by kernel_check_true)

private theorem move80921 : moveTest 80921 = true := by kernel_check_true
private theorem target80921 : target (flat 80921) = 30937 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 80914 ≤ a) (hi : a < 80922) :
    CheckedAddress a := by
  have choice : a = 80914 ∨ a = 80915 ∨ a = 80916 ∨ a = 80917 ∨ a = 80918 ∨ a = 80919 ∨ a = 80920 ∨ a = 80921 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80914]
    exact ⟨move80914, price30907⟩
  · unfold CheckedAddress
    rw [target80915]
    exact ⟨move80915, price30906⟩
  · unfold CheckedAddress
    rw [target80916]
    exact ⟨move80916, price30919⟩
  · unfold CheckedAddress
    rw [target80917]
    exact ⟨move80917, price30920⟩
  · unfold CheckedAddress
    rw [target80918]
    exact ⟨move80918, price30920⟩
  · unfold CheckedAddress
    rw [target80919]
    exact ⟨move80919, price30935⟩
  · unfold CheckedAddress
    rw [target80920]
    exact ⟨move80920, price30917⟩
  · unfold CheckedAddress
    rw [target80921]
    exact ⟨move80921, price30937⟩

end Levine.RankThreeLowCharts.Chart515
