import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30911 : moveTest 30911 = true := by kernel_check_true
private theorem target30911 : target (flat 30911) = 9310 := of_decide_eq_true (by kernel_check_true)

private theorem move30912 : moveTest 30912 = true := by kernel_check_true
private theorem target30912 : target (flat 30912) = 9335 := of_decide_eq_true (by kernel_check_true)

private theorem move30913 : moveTest 30913 = true := by kernel_check_true
private theorem target30913 : target (flat 30913) = 9339 := of_decide_eq_true (by kernel_check_true)

private theorem move30914 : moveTest 30914 = true := by kernel_check_true
private theorem target30914 : target (flat 30914) = 9331 := of_decide_eq_true (by kernel_check_true)

private theorem move30915 : moveTest 30915 = true := by kernel_check_true
private theorem target30915 : target (flat 30915) = 9317 := of_decide_eq_true (by kernel_check_true)

private theorem move30916 : moveTest 30916 = true := by kernel_check_true
private theorem target30916 : target (flat 30916) = 9330 := of_decide_eq_true (by kernel_check_true)

private theorem move30917 : moveTest 30917 = true := by kernel_check_true
private theorem target30917 : target (flat 30917) = 9324 := of_decide_eq_true (by kernel_check_true)

private theorem move30918 : moveTest 30918 = true := by kernel_check_true
private theorem target30918 : target (flat 30918) = 9316 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 30911 ≤ a) (hi : a < 30919) :
    CheckedAddress a := by
  have choice : a = 30911 ∨ a = 30912 ∨ a = 30913 ∨ a = 30914 ∨ a = 30915 ∨ a = 30916 ∨ a = 30917 ∨ a = 30918 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30911]
    exact ⟨move30911, price9310⟩
  · unfold CheckedAddress
    rw [target30912]
    exact ⟨move30912, price9335⟩
  · unfold CheckedAddress
    rw [target30913]
    exact ⟨move30913, price9339⟩
  · unfold CheckedAddress
    rw [target30914]
    exact ⟨move30914, price9331⟩
  · unfold CheckedAddress
    rw [target30915]
    exact ⟨move30915, price9317⟩
  · unfold CheckedAddress
    rw [target30916]
    exact ⟨move30916, price9330⟩
  · unfold CheckedAddress
    rw [target30917]
    exact ⟨move30917, price9324⟩
  · unfold CheckedAddress
    rw [target30918]
    exact ⟨move30918, price9316⟩

end Levine.RankThreeLowCharts.Chart85
