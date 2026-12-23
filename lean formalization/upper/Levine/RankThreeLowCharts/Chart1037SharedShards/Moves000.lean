import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106607 : moveTest 106607 = true := by kernel_check_true
private theorem target106607 : target (flat 106607) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106608 : moveTest 106608 = true := by kernel_check_true
private theorem target106608 : target (flat 106608) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106609 : moveTest 106609 = true := by kernel_check_true
private theorem target106609 : target (flat 106609) = 45352 := of_decide_eq_true (by kernel_check_true)

private theorem move106610 : moveTest 106610 = true := by kernel_check_true
private theorem target106610 : target (flat 106610) = 45352 := of_decide_eq_true (by kernel_check_true)

private theorem move106611 : moveTest 106611 = true := by kernel_check_true
private theorem target106611 : target (flat 106611) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106612 : moveTest 106612 = true := by kernel_check_true
private theorem target106612 : target (flat 106612) = 45354 := of_decide_eq_true (by kernel_check_true)

private theorem move106613 : moveTest 106613 = true := by kernel_check_true
private theorem target106613 : target (flat 106613) = 45353 := of_decide_eq_true (by kernel_check_true)

private theorem move106614 : moveTest 106614 = true := by kernel_check_true
private theorem target106614 : target (flat 106614) = 45355 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 106607 ≤ a) (hi : a < 106615) :
    CheckedAddress a := by
  have choice : a = 106607 ∨ a = 106608 ∨ a = 106609 ∨ a = 106610 ∨ a = 106611 ∨ a = 106612 ∨ a = 106613 ∨ a = 106614 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106607]
    exact ⟨move106607, price45354⟩
  · unfold CheckedAddress
    rw [target106608]
    exact ⟨move106608, price45354⟩
  · unfold CheckedAddress
    rw [target106609]
    exact ⟨move106609, price45352⟩
  · unfold CheckedAddress
    rw [target106610]
    exact ⟨move106610, price45352⟩
  · unfold CheckedAddress
    rw [target106611]
    exact ⟨move106611, price45354⟩
  · unfold CheckedAddress
    rw [target106612]
    exact ⟨move106612, price45354⟩
  · unfold CheckedAddress
    rw [target106613]
    exact ⟨move106613, price45353⟩
  · unfold CheckedAddress
    rw [target106614]
    exact ⟨move106614, price45355⟩

end Levine.RankThreeLowCharts.Chart1037
