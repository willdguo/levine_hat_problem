import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68315 : moveTest 68315 = true := by kernel_check_true
private theorem target68315 : target (flat 68315) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68316 : moveTest 68316 = true := by kernel_check_true
private theorem target68316 : target (flat 68316) = 24110 := of_decide_eq_true (by kernel_check_true)

private theorem move68317 : moveTest 68317 = true := by kernel_check_true
private theorem target68317 : target (flat 68317) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68318 : moveTest 68318 = true := by kernel_check_true
private theorem target68318 : target (flat 68318) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68319 : moveTest 68319 = true := by kernel_check_true
private theorem target68319 : target (flat 68319) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68320 : moveTest 68320 = true := by kernel_check_true
private theorem target68320 : target (flat 68320) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68321 : moveTest 68321 = true := by kernel_check_true
private theorem target68321 : target (flat 68321) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68322 : moveTest 68322 = true := by kernel_check_true
private theorem target68322 : target (flat 68322) = 24102 := of_decide_eq_true (by kernel_check_true)

theorem moves40 (a : ℕ) (lo : 68315 ≤ a) (hi : a < 68323) :
    CheckedAddress a := by
  have choice : a = 68315 ∨ a = 68316 ∨ a = 68317 ∨ a = 68318 ∨ a = 68319 ∨ a = 68320 ∨ a = 68321 ∨ a = 68322 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68315]
    exact ⟨move68315, price24110⟩
  · unfold CheckedAddress
    rw [target68316]
    exact ⟨move68316, price24110⟩
  · unfold CheckedAddress
    rw [target68317]
    exact ⟨move68317, price24109⟩
  · unfold CheckedAddress
    rw [target68318]
    exact ⟨move68318, price24109⟩
  · unfold CheckedAddress
    rw [target68319]
    exact ⟨move68319, price24102⟩
  · unfold CheckedAddress
    rw [target68320]
    exact ⟨move68320, price24102⟩
  · unfold CheckedAddress
    rw [target68321]
    exact ⟨move68321, price24102⟩
  · unfold CheckedAddress
    rw [target68322]
    exact ⟨move68322, price24102⟩

end Levine.RankThreeLowCharts.Chart428
