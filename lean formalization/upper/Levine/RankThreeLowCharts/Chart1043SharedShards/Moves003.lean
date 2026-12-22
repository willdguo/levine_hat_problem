import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107067 : moveTest 107067 = true := by kernel_check_true
private theorem target107067 : target (flat 107067) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107068 : moveTest 107068 = true := by kernel_check_true
private theorem target107068 : target (flat 107068) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107069 : moveTest 107069 = true := by kernel_check_true
private theorem target107069 : target (flat 107069) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107070 : moveTest 107070 = true := by kernel_check_true
private theorem target107070 : target (flat 107070) = 45368 := of_decide_eq_true (by kernel_check_true)

private theorem move107071 : moveTest 107071 = true := by kernel_check_true
private theorem target107071 : target (flat 107071) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107072 : moveTest 107072 = true := by kernel_check_true
private theorem target107072 : target (flat 107072) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107073 : moveTest 107073 = true := by kernel_check_true
private theorem target107073 : target (flat 107073) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107074 : moveTest 107074 = true := by kernel_check_true
private theorem target107074 : target (flat 107074) = 45362 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 107067 ≤ a) (hi : a < 107075) :
    CheckedAddress a := by
  have choice : a = 107067 ∨ a = 107068 ∨ a = 107069 ∨ a = 107070 ∨ a = 107071 ∨ a = 107072 ∨ a = 107073 ∨ a = 107074 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107067]
    exact ⟨move107067, price45363⟩
  · unfold CheckedAddress
    rw [target107068]
    exact ⟨move107068, price45366⟩
  · unfold CheckedAddress
    rw [target107069]
    exact ⟨move107069, price45370⟩
  · unfold CheckedAddress
    rw [target107070]
    exact ⟨move107070, price45368⟩
  · unfold CheckedAddress
    rw [target107071]
    exact ⟨move107071, price45364⟩
  · unfold CheckedAddress
    rw [target107072]
    exact ⟨move107072, price45365⟩
  · unfold CheckedAddress
    rw [target107073]
    exact ⟨move107073, price45366⟩
  · unfold CheckedAddress
    rw [target107074]
    exact ⟨move107074, price45362⟩

end Levine.RankThreeLowCharts.Chart1043
