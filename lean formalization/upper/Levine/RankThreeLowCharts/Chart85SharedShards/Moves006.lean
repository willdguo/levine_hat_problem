import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30895 : moveTest 30895 = true := by kernel_check_true
private theorem target30895 : target (flat 30895) = 9332 := of_decide_eq_true (by kernel_check_true)

private theorem move30896 : moveTest 30896 = true := by kernel_check_true
private theorem target30896 : target (flat 30896) = 9325 := of_decide_eq_true (by kernel_check_true)

private theorem move30897 : moveTest 30897 = true := by kernel_check_true
private theorem target30897 : target (flat 30897) = 9318 := of_decide_eq_true (by kernel_check_true)

private theorem move30898 : moveTest 30898 = true := by kernel_check_true
private theorem target30898 : target (flat 30898) = 9309 := of_decide_eq_true (by kernel_check_true)

private theorem move30899 : moveTest 30899 = true := by kernel_check_true
private theorem target30899 : target (flat 30899) = 9338 := of_decide_eq_true (by kernel_check_true)

private theorem move30900 : moveTest 30900 = true := by kernel_check_true
private theorem target30900 : target (flat 30900) = 9329 := of_decide_eq_true (by kernel_check_true)

private theorem move30901 : moveTest 30901 = true := by kernel_check_true
private theorem target30901 : target (flat 30901) = 9334 := of_decide_eq_true (by kernel_check_true)

private theorem move30902 : moveTest 30902 = true := by kernel_check_true
private theorem target30902 : target (flat 30902) = 9305 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 30895 ≤ a) (hi : a < 30903) :
    CheckedAddress a := by
  have choice : a = 30895 ∨ a = 30896 ∨ a = 30897 ∨ a = 30898 ∨ a = 30899 ∨ a = 30900 ∨ a = 30901 ∨ a = 30902 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30895]
    exact ⟨move30895, price9332⟩
  · unfold CheckedAddress
    rw [target30896]
    exact ⟨move30896, price9325⟩
  · unfold CheckedAddress
    rw [target30897]
    exact ⟨move30897, price9318⟩
  · unfold CheckedAddress
    rw [target30898]
    exact ⟨move30898, price9309⟩
  · unfold CheckedAddress
    rw [target30899]
    exact ⟨move30899, price9338⟩
  · unfold CheckedAddress
    rw [target30900]
    exact ⟨move30900, price9329⟩
  · unfold CheckedAddress
    rw [target30901]
    exact ⟨move30901, price9334⟩
  · unfold CheckedAddress
    rw [target30902]
    exact ⟨move30902, price9305⟩

end Levine.RankThreeLowCharts.Chart85
