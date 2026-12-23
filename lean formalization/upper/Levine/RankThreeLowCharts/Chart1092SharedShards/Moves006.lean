import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109045 : moveTest 109045 = true := by kernel_check_true
private theorem target109045 : target (flat 109045) = 45791 := of_decide_eq_true (by kernel_check_true)

private theorem move109046 : moveTest 109046 = true := by kernel_check_true
private theorem target109046 : target (flat 109046) = 45827 := of_decide_eq_true (by kernel_check_true)

private theorem move109047 : moveTest 109047 = true := by kernel_check_true
private theorem target109047 : target (flat 109047) = 45790 := of_decide_eq_true (by kernel_check_true)

private theorem move109048 : moveTest 109048 = true := by kernel_check_true
private theorem target109048 : target (flat 109048) = 45789 := of_decide_eq_true (by kernel_check_true)

private theorem move109049 : moveTest 109049 = true := by kernel_check_true
private theorem target109049 : target (flat 109049) = 45808 := of_decide_eq_true (by kernel_check_true)

private theorem move109050 : moveTest 109050 = true := by kernel_check_true
private theorem target109050 : target (flat 109050) = 45807 := of_decide_eq_true (by kernel_check_true)

private theorem move109051 : moveTest 109051 = true := by kernel_check_true
private theorem target109051 : target (flat 109051) = 45794 := of_decide_eq_true (by kernel_check_true)

private theorem move109052 : moveTest 109052 = true := by kernel_check_true
private theorem target109052 : target (flat 109052) = 45809 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 109045 ≤ a) (hi : a < 109053) :
    CheckedAddress a := by
  have choice : a = 109045 ∨ a = 109046 ∨ a = 109047 ∨ a = 109048 ∨ a = 109049 ∨ a = 109050 ∨ a = 109051 ∨ a = 109052 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109045]
    exact ⟨move109045, price45791⟩
  · unfold CheckedAddress
    rw [target109046]
    exact ⟨move109046, price45827⟩
  · unfold CheckedAddress
    rw [target109047]
    exact ⟨move109047, price45790⟩
  · unfold CheckedAddress
    rw [target109048]
    exact ⟨move109048, price45789⟩
  · unfold CheckedAddress
    rw [target109049]
    exact ⟨move109049, price45808⟩
  · unfold CheckedAddress
    rw [target109050]
    exact ⟨move109050, price45807⟩
  · unfold CheckedAddress
    rw [target109051]
    exact ⟨move109051, price45794⟩
  · unfold CheckedAddress
    rw [target109052]
    exact ⟨move109052, price45809⟩

end Levine.RankThreeLowCharts.Chart1092
