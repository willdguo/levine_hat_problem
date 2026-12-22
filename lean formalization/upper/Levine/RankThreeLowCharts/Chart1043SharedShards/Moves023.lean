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

private theorem move107227 : moveTest 107227 = true := by kernel_check_true
private theorem target107227 : target (flat 107227) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107228 : moveTest 107228 = true := by kernel_check_true
private theorem target107228 : target (flat 107228) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107229 : moveTest 107229 = true := by kernel_check_true
private theorem target107229 : target (flat 107229) = 45368 := of_decide_eq_true (by kernel_check_true)

private theorem move107230 : moveTest 107230 = true := by kernel_check_true
private theorem target107230 : target (flat 107230) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107231 : moveTest 107231 = true := by kernel_check_true
private theorem target107231 : target (flat 107231) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107232 : moveTest 107232 = true := by kernel_check_true
private theorem target107232 : target (flat 107232) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107233 : moveTest 107233 = true := by kernel_check_true
private theorem target107233 : target (flat 107233) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107234 : moveTest 107234 = true := by kernel_check_true
private theorem target107234 : target (flat 107234) = 45362 := of_decide_eq_true (by kernel_check_true)


theorem moves23 (a : ℕ) (lo : 107227 ≤ a) (hi : a < 107235) :
    CheckedAddress a := by
  have choice : a = 107227 ∨ a = 107228 ∨ a = 107229 ∨ a = 107230 ∨ a = 107231 ∨ a = 107232 ∨ a = 107233 ∨ a = 107234 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107227]
    exact ⟨move107227, price45366⟩
  · unfold CheckedAddress
    rw [target107228]
    exact ⟨move107228, price45365⟩
  · unfold CheckedAddress
    rw [target107229]
    exact ⟨move107229, price45368⟩
  · unfold CheckedAddress
    rw [target107230]
    exact ⟨move107230, price45363⟩
  · unfold CheckedAddress
    rw [target107231]
    exact ⟨move107231, price45370⟩
  · unfold CheckedAddress
    rw [target107232]
    exact ⟨move107232, price45366⟩
  · unfold CheckedAddress
    rw [target107233]
    exact ⟨move107233, price45364⟩
  · unfold CheckedAddress
    rw [target107234]
    exact ⟨move107234, price45362⟩

end Levine.RankThreeLowCharts.Chart1043
