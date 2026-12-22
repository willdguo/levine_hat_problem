import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107147 : moveTest 107147 = true := by kernel_check_true
private theorem target107147 : target (flat 107147) = 45376 := of_decide_eq_true (by kernel_check_true)

private theorem move107148 : moveTest 107148 = true := by kernel_check_true
private theorem target107148 : target (flat 107148) = 45377 := of_decide_eq_true (by kernel_check_true)

private theorem move107149 : moveTest 107149 = true := by kernel_check_true
private theorem target107149 : target (flat 107149) = 45378 := of_decide_eq_true (by kernel_check_true)

private theorem move107150 : moveTest 107150 = true := by kernel_check_true
private theorem target107150 : target (flat 107150) = 45366 := of_decide_eq_true (by kernel_check_true)

private theorem move107151 : moveTest 107151 = true := by kernel_check_true
private theorem target107151 : target (flat 107151) = 45364 := of_decide_eq_true (by kernel_check_true)

private theorem move107152 : moveTest 107152 = true := by kernel_check_true
private theorem target107152 : target (flat 107152) = 45363 := of_decide_eq_true (by kernel_check_true)

private theorem move107153 : moveTest 107153 = true := by kernel_check_true
private theorem target107153 : target (flat 107153) = 45368 := of_decide_eq_true (by kernel_check_true)

private theorem move107154 : moveTest 107154 = true := by kernel_check_true
private theorem target107154 : target (flat 107154) = 45370 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 107147 ≤ a) (hi : a < 107155) :
    CheckedAddress a := by
  have choice : a = 107147 ∨ a = 107148 ∨ a = 107149 ∨ a = 107150 ∨ a = 107151 ∨ a = 107152 ∨ a = 107153 ∨ a = 107154 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107147]
    exact ⟨move107147, price45376⟩
  · unfold CheckedAddress
    rw [target107148]
    exact ⟨move107148, price45377⟩
  · unfold CheckedAddress
    rw [target107149]
    exact ⟨move107149, price45378⟩
  · unfold CheckedAddress
    rw [target107150]
    exact ⟨move107150, price45366⟩
  · unfold CheckedAddress
    rw [target107151]
    exact ⟨move107151, price45364⟩
  · unfold CheckedAddress
    rw [target107152]
    exact ⟨move107152, price45363⟩
  · unfold CheckedAddress
    rw [target107153]
    exact ⟨move107153, price45368⟩
  · unfold CheckedAddress
    rw [target107154]
    exact ⟨move107154, price45370⟩

end Levine.RankThreeLowCharts.Chart1043
