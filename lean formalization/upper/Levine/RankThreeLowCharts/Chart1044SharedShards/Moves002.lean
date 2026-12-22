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

private theorem move107267 : moveTest 107267 = true := by kernel_check_true
private theorem target107267 : target (flat 107267) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107268 : moveTest 107268 = true := by kernel_check_true
private theorem target107268 : target (flat 107268) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107269 : moveTest 107269 = true := by kernel_check_true
private theorem target107269 : target (flat 107269) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107270 : moveTest 107270 = true := by kernel_check_true
private theorem target107270 : target (flat 107270) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107271 : moveTest 107271 = true := by kernel_check_true
private theorem target107271 : target (flat 107271) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107272 : moveTest 107272 = true := by kernel_check_true
private theorem target107272 : target (flat 107272) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107273 : moveTest 107273 = true := by kernel_check_true
private theorem target107273 : target (flat 107273) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107274 : moveTest 107274 = true := by kernel_check_true
private theorem target107274 : target (flat 107274) = 45386 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 107267 ≤ a) (hi : a < 107275) :
    CheckedAddress a := by
  have choice : a = 107267 ∨ a = 107268 ∨ a = 107269 ∨ a = 107270 ∨ a = 107271 ∨ a = 107272 ∨ a = 107273 ∨ a = 107274 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107267]
    exact ⟨move107267, price45382⟩
  · unfold CheckedAddress
    rw [target107268]
    exact ⟨move107268, price45385⟩
  · unfold CheckedAddress
    rw [target107269]
    exact ⟨move107269, price45383⟩
  · unfold CheckedAddress
    rw [target107270]
    exact ⟨move107270, price45386⟩
  · unfold CheckedAddress
    rw [target107271]
    exact ⟨move107271, price45382⟩
  · unfold CheckedAddress
    rw [target107272]
    exact ⟨move107272, price45385⟩
  · unfold CheckedAddress
    rw [target107273]
    exact ⟨move107273, price45383⟩
  · unfold CheckedAddress
    rw [target107274]
    exact ⟨move107274, price45386⟩

end Levine.RankThreeLowCharts.Chart1044
