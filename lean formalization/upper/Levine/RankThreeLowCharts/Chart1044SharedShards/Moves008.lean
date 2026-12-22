import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107315 : moveTest 107315 = true := by kernel_check_true
private theorem target107315 : target (flat 107315) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107316 : moveTest 107316 = true := by kernel_check_true
private theorem target107316 : target (flat 107316) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107317 : moveTest 107317 = true := by kernel_check_true
private theorem target107317 : target (flat 107317) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107318 : moveTest 107318 = true := by kernel_check_true
private theorem target107318 : target (flat 107318) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107319 : moveTest 107319 = true := by kernel_check_true
private theorem target107319 : target (flat 107319) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107320 : moveTest 107320 = true := by kernel_check_true
private theorem target107320 : target (flat 107320) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107321 : moveTest 107321 = true := by kernel_check_true
private theorem target107321 : target (flat 107321) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107322 : moveTest 107322 = true := by kernel_check_true
private theorem target107322 : target (flat 107322) = 45385 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 107315 ≤ a) (hi : a < 107323) :
    CheckedAddress a := by
  have choice : a = 107315 ∨ a = 107316 ∨ a = 107317 ∨ a = 107318 ∨ a = 107319 ∨ a = 107320 ∨ a = 107321 ∨ a = 107322 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107315]
    exact ⟨move107315, price45383⟩
  · unfold CheckedAddress
    rw [target107316]
    exact ⟨move107316, price45385⟩
  · unfold CheckedAddress
    rw [target107317]
    exact ⟨move107317, price45382⟩
  · unfold CheckedAddress
    rw [target107318]
    exact ⟨move107318, price45386⟩
  · unfold CheckedAddress
    rw [target107319]
    exact ⟨move107319, price45383⟩
  · unfold CheckedAddress
    rw [target107320]
    exact ⟨move107320, price45385⟩
  · unfold CheckedAddress
    rw [target107321]
    exact ⟨move107321, price45382⟩
  · unfold CheckedAddress
    rw [target107322]
    exact ⟨move107322, price45385⟩

end Levine.RankThreeLowCharts.Chart1044
