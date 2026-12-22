import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107427 : moveTest 107427 = true := by kernel_check_true
private theorem target107427 : target (flat 107427) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107428 : moveTest 107428 = true := by kernel_check_true
private theorem target107428 : target (flat 107428) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107429 : moveTest 107429 = true := by kernel_check_true
private theorem target107429 : target (flat 107429) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107430 : moveTest 107430 = true := by kernel_check_true
private theorem target107430 : target (flat 107430) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107431 : moveTest 107431 = true := by kernel_check_true
private theorem target107431 : target (flat 107431) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107432 : moveTest 107432 = true := by kernel_check_true
private theorem target107432 : target (flat 107432) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107433 : moveTest 107433 = true := by kernel_check_true
private theorem target107433 : target (flat 107433) = 45384 := of_decide_eq_true (by kernel_check_true)

private theorem move107434 : moveTest 107434 = true := by kernel_check_true
private theorem target107434 : target (flat 107434) = 45380 := of_decide_eq_true (by kernel_check_true)


theorem moves22 (a : ℕ) (lo : 107427 ≤ a) (hi : a < 107435) :
    CheckedAddress a := by
  have choice : a = 107427 ∨ a = 107428 ∨ a = 107429 ∨ a = 107430 ∨ a = 107431 ∨ a = 107432 ∨ a = 107433 ∨ a = 107434 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107427]
    exact ⟨move107427, price45382⟩
  · unfold CheckedAddress
    rw [target107428]
    exact ⟨move107428, price45385⟩
  · unfold CheckedAddress
    rw [target107429]
    exact ⟨move107429, price45386⟩
  · unfold CheckedAddress
    rw [target107430]
    exact ⟨move107430, price45383⟩
  · unfold CheckedAddress
    rw [target107431]
    exact ⟨move107431, price45380⟩
  · unfold CheckedAddress
    rw [target107432]
    exact ⟨move107432, price45384⟩
  · unfold CheckedAddress
    rw [target107433]
    exact ⟨move107433, price45384⟩
  · unfold CheckedAddress
    rw [target107434]
    exact ⟨move107434, price45380⟩

end Levine.RankThreeLowCharts.Chart1044
