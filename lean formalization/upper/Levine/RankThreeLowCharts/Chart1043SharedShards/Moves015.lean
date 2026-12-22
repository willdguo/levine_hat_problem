import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107163 : moveTest 107163 = true := by kernel_check_true
private theorem target107163 : target (flat 107163) = 45362 := of_decide_eq_true (by kernel_check_true)

private theorem move107164 : moveTest 107164 = true := by kernel_check_true
private theorem target107164 : target (flat 107164) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107165 : moveTest 107165 = true := by kernel_check_true
private theorem target107165 : target (flat 107165) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107166 : moveTest 107166 = true := by kernel_check_true
private theorem target107166 : target (flat 107166) = 45368 := of_decide_eq_true (by kernel_check_true)

private theorem move107167 : moveTest 107167 = true := by kernel_check_true
private theorem target107167 : target (flat 107167) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107168 : moveTest 107168 = true := by kernel_check_true
private theorem target107168 : target (flat 107168) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107169 : moveTest 107169 = true := by kernel_check_true
private theorem target107169 : target (flat 107169) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107170 : moveTest 107170 = true := by kernel_check_true
private theorem target107170 : target (flat 107170) = 45379 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 107163 ≤ a) (hi : a < 107171) :
    CheckedAddress a := by
  have choice : a = 107163 ∨ a = 107164 ∨ a = 107165 ∨ a = 107166 ∨ a = 107167 ∨ a = 107168 ∨ a = 107169 ∨ a = 107170 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107163]
    exact ⟨move107163, price45362⟩
  · unfold CheckedAddress
    rw [target107164]
    exact ⟨move107164, price45363⟩
  · unfold CheckedAddress
    rw [target107165]
    exact ⟨move107165, price45364⟩
  · unfold CheckedAddress
    rw [target107166]
    exact ⟨move107166, price45368⟩
  · unfold CheckedAddress
    rw [target107167]
    exact ⟨move107167, price45365⟩
  · unfold CheckedAddress
    rw [target107168]
    exact ⟨move107168, price45366⟩
  · unfold CheckedAddress
    rw [target107169]
    exact ⟨move107169, price45378⟩
  · unfold CheckedAddress
    rw [target107170]
    exact ⟨move107170, price45379⟩

end Levine.RankThreeLowCharts.Chart1043
