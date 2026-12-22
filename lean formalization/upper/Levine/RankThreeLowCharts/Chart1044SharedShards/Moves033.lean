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

private theorem move107515 : moveTest 107515 = true := by kernel_check_true
private theorem target107515 : target (flat 107515) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107516 : moveTest 107516 = true := by kernel_check_true
private theorem target107516 : target (flat 107516) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107517 : moveTest 107517 = true := by kernel_check_true
private theorem target107517 : target (flat 107517) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107518 : moveTest 107518 = true := by kernel_check_true
private theorem target107518 : target (flat 107518) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107519 : moveTest 107519 = true := by kernel_check_true
private theorem target107519 : target (flat 107519) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107520 : moveTest 107520 = true := by kernel_check_true
private theorem target107520 : target (flat 107520) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107521 : moveTest 107521 = true := by kernel_check_true
private theorem target107521 : target (flat 107521) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107522 : moveTest 107522 = true := by kernel_check_true
private theorem target107522 : target (flat 107522) = 45382 := of_decide_eq_true (by kernel_check_true)


theorem moves33 (a : ℕ) (lo : 107515 ≤ a) (hi : a < 107523) :
    CheckedAddress a := by
  have choice : a = 107515 ∨ a = 107516 ∨ a = 107517 ∨ a = 107518 ∨ a = 107519 ∨ a = 107520 ∨ a = 107521 ∨ a = 107522 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107515]
    exact ⟨move107515, price45383⟩
  · unfold CheckedAddress
    rw [target107516]
    exact ⟨move107516, price45385⟩
  · unfold CheckedAddress
    rw [target107517]
    exact ⟨move107517, price45386⟩
  · unfold CheckedAddress
    rw [target107518]
    exact ⟨move107518, price45382⟩
  · unfold CheckedAddress
    rw [target107519]
    exact ⟨move107519, price45383⟩
  · unfold CheckedAddress
    rw [target107520]
    exact ⟨move107520, price45385⟩
  · unfold CheckedAddress
    rw [target107521]
    exact ⟨move107521, price45386⟩
  · unfold CheckedAddress
    rw [target107522]
    exact ⟨move107522, price45382⟩

end Levine.RankThreeLowCharts.Chart1044
