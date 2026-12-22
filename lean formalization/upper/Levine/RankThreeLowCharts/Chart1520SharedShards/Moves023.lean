import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move116047 : moveTest 116047 = true := by kernel_check_true
private theorem target116047 : target (flat 116047) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move116048 : moveTest 116048 = true := by kernel_check_true
private theorem target116048 : target (flat 116048) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move116049 : moveTest 116049 = true := by kernel_check_true
private theorem target116049 : target (flat 116049) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move116050 : moveTest 116050 = true := by kernel_check_true
private theorem target116050 : target (flat 116050) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move116051 : moveTest 116051 = true := by kernel_check_true
private theorem target116051 : target (flat 116051) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move116052 : moveTest 116052 = true := by kernel_check_true
private theorem target116052 : target (flat 116052) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move116053 : moveTest 116053 = true := by kernel_check_true
private theorem target116053 : target (flat 116053) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move116054 : moveTest 116054 = true := by kernel_check_true
private theorem target116054 : target (flat 116054) = 50482 := of_decide_eq_true (by kernel_check_true)


theorem moves23 (a : ℕ) (lo : 116047 ≤ a) (hi : a < 116055) :
    CheckedAddress a := by
  have choice : a = 116047 ∨ a = 116048 ∨ a = 116049 ∨ a = 116050 ∨ a = 116051 ∨ a = 116052 ∨ a = 116053 ∨ a = 116054 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target116047]
    exact ⟨move116047, price50487⟩
  · unfold CheckedAddress
    rw [target116048]
    exact ⟨move116048, price50483⟩
  · unfold CheckedAddress
    rw [target116049]
    exact ⟨move116049, price50483⟩
  · unfold CheckedAddress
    rw [target116050]
    exact ⟨move116050, price50483⟩
  · unfold CheckedAddress
    rw [target116051]
    exact ⟨move116051, price50483⟩
  · unfold CheckedAddress
    rw [target116052]
    exact ⟨move116052, price50483⟩
  · unfold CheckedAddress
    rw [target116053]
    exact ⟨move116053, price50483⟩
  · unfold CheckedAddress
    rw [target116054]
    exact ⟨move116054, price50482⟩

end Levine.RankThreeLowCharts.Chart1520
