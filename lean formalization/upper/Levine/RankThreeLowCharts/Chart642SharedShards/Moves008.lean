import Levine.RankThreeLowCharts.Chart642SharedShards.Input
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart642SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart642
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88913 : moveTest 88913 = true := by kernel_check_true
private theorem target88913 : target (flat 88913) = 36233 := of_decide_eq_true (by kernel_check_true)

private theorem move88914 : moveTest 88914 = true := by kernel_check_true
private theorem target88914 : target (flat 88914) = 36246 := of_decide_eq_true (by kernel_check_true)

private theorem move88915 : moveTest 88915 = true := by kernel_check_true
private theorem target88915 : target (flat 88915) = 36248 := of_decide_eq_true (by kernel_check_true)

private theorem move88916 : moveTest 88916 = true := by kernel_check_true
private theorem target88916 : target (flat 88916) = 36256 := of_decide_eq_true (by kernel_check_true)

private theorem move88917 : moveTest 88917 = true := by kernel_check_true
private theorem target88917 : target (flat 88917) = 36259 := of_decide_eq_true (by kernel_check_true)

private theorem move88918 : moveTest 88918 = true := by kernel_check_true
private theorem target88918 : target (flat 88918) = 36270 := of_decide_eq_true (by kernel_check_true)

private theorem move88919 : moveTest 88919 = true := by kernel_check_true
private theorem target88919 : target (flat 88919) = 36274 := of_decide_eq_true (by kernel_check_true)

private theorem move88920 : moveTest 88920 = true := by kernel_check_true
private theorem target88920 : target (flat 88920) = 36277 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 88913 ≤ a) (hi : a < 88921) :
    CheckedAddress a := by
  have choice : a = 88913 ∨ a = 88914 ∨ a = 88915 ∨ a = 88916 ∨ a = 88917 ∨ a = 88918 ∨ a = 88919 ∨ a = 88920 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88913]
    exact ⟨move88913, price36233⟩
  · unfold CheckedAddress
    rw [target88914]
    exact ⟨move88914, price36246⟩
  · unfold CheckedAddress
    rw [target88915]
    exact ⟨move88915, price36248⟩
  · unfold CheckedAddress
    rw [target88916]
    exact ⟨move88916, price36256⟩
  · unfold CheckedAddress
    rw [target88917]
    exact ⟨move88917, price36259⟩
  · unfold CheckedAddress
    rw [target88918]
    exact ⟨move88918, price36270⟩
  · unfold CheckedAddress
    rw [target88919]
    exact ⟨move88919, price36274⟩
  · unfold CheckedAddress
    rw [target88920]
    exact ⟨move88920, price36277⟩

end Levine.RankThreeLowCharts.Chart642
