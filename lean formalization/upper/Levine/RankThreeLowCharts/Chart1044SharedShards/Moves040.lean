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

private theorem move107571 : moveTest 107571 = true := by kernel_check_true
private theorem target107571 : target (flat 107571) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107572 : moveTest 107572 = true := by kernel_check_true
private theorem target107572 : target (flat 107572) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107573 : moveTest 107573 = true := by kernel_check_true
private theorem target107573 : target (flat 107573) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107574 : moveTest 107574 = true := by kernel_check_true
private theorem target107574 : target (flat 107574) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107575 : moveTest 107575 = true := by kernel_check_true
private theorem target107575 : target (flat 107575) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107576 : moveTest 107576 = true := by kernel_check_true
private theorem target107576 : target (flat 107576) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107577 : moveTest 107577 = true := by kernel_check_true
private theorem target107577 : target (flat 107577) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107578 : moveTest 107578 = true := by kernel_check_true
private theorem target107578 : target (flat 107578) = 45380 := of_decide_eq_true (by kernel_check_true)


theorem moves40 (a : ℕ) (lo : 107571 ≤ a) (hi : a < 107579) :
    CheckedAddress a := by
  have choice : a = 107571 ∨ a = 107572 ∨ a = 107573 ∨ a = 107574 ∨ a = 107575 ∨ a = 107576 ∨ a = 107577 ∨ a = 107578 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107571]
    exact ⟨move107571, price45385⟩
  · unfold CheckedAddress
    rw [target107572]
    exact ⟨move107572, price45386⟩
  · unfold CheckedAddress
    rw [target107573]
    exact ⟨move107573, price45383⟩
  · unfold CheckedAddress
    rw [target107574]
    exact ⟨move107574, price45382⟩
  · unfold CheckedAddress
    rw [target107575]
    exact ⟨move107575, price45385⟩
  · unfold CheckedAddress
    rw [target107576]
    exact ⟨move107576, price45383⟩
  · unfold CheckedAddress
    rw [target107577]
    exact ⟨move107577, price45386⟩
  · unfold CheckedAddress
    rw [target107578]
    exact ⟨move107578, price45380⟩

end Levine.RankThreeLowCharts.Chart1044
