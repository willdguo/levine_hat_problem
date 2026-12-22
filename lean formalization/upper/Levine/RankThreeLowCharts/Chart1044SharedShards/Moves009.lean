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

private theorem move107323 : moveTest 107323 = true := by kernel_check_true
private theorem target107323 : target (flat 107323) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107324 : moveTest 107324 = true := by kernel_check_true
private theorem target107324 : target (flat 107324) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107325 : moveTest 107325 = true := by kernel_check_true
private theorem target107325 : target (flat 107325) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107326 : moveTest 107326 = true := by kernel_check_true
private theorem target107326 : target (flat 107326) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107327 : moveTest 107327 = true := by kernel_check_true
private theorem target107327 : target (flat 107327) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107328 : moveTest 107328 = true := by kernel_check_true
private theorem target107328 : target (flat 107328) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107329 : moveTest 107329 = true := by kernel_check_true
private theorem target107329 : target (flat 107329) = 45380 := of_decide_eq_true (by kernel_check_true)

private theorem move107330 : moveTest 107330 = true := by kernel_check_true
private theorem target107330 : target (flat 107330) = 45384 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 107323 ≤ a) (hi : a < 107331) :
    CheckedAddress a := by
  have choice : a = 107323 ∨ a = 107324 ∨ a = 107325 ∨ a = 107326 ∨ a = 107327 ∨ a = 107328 ∨ a = 107329 ∨ a = 107330 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107323]
    exact ⟨move107323, price45383⟩
  · unfold CheckedAddress
    rw [target107324]
    exact ⟨move107324, price45386⟩
  · unfold CheckedAddress
    rw [target107325]
    exact ⟨move107325, price45382⟩
  · unfold CheckedAddress
    rw [target107326]
    exact ⟨move107326, price45385⟩
  · unfold CheckedAddress
    rw [target107327]
    exact ⟨move107327, price45383⟩
  · unfold CheckedAddress
    rw [target107328]
    exact ⟨move107328, price45386⟩
  · unfold CheckedAddress
    rw [target107329]
    exact ⟨move107329, price45380⟩
  · unfold CheckedAddress
    rw [target107330]
    exact ⟨move107330, price45384⟩

end Levine.RankThreeLowCharts.Chart1044
