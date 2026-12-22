import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107299 : moveTest 107299 = true := by kernel_check_true
private theorem target107299 : target (flat 107299) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107300 : moveTest 107300 = true := by kernel_check_true
private theorem target107300 : target (flat 107300) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107301 : moveTest 107301 = true := by kernel_check_true
private theorem target107301 : target (flat 107301) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107302 : moveTest 107302 = true := by kernel_check_true
private theorem target107302 : target (flat 107302) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107303 : moveTest 107303 = true := by kernel_check_true
private theorem target107303 : target (flat 107303) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107304 : moveTest 107304 = true := by kernel_check_true
private theorem target107304 : target (flat 107304) = 45381 := of_decide_eq_true (by kernel_check_true)

private theorem move107305 : moveTest 107305 = true := by kernel_check_true
private theorem target107305 : target (flat 107305) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107306 : moveTest 107306 = true := by kernel_check_true
private theorem target107306 : target (flat 107306) = 45387 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 107299 ≤ a) (hi : a < 107307) :
    CheckedAddress a := by
  have choice : a = 107299 ∨ a = 107300 ∨ a = 107301 ∨ a = 107302 ∨ a = 107303 ∨ a = 107304 ∨ a = 107305 ∨ a = 107306 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107299]
    exact ⟨move107299, price45387⟩
  · unfold CheckedAddress
    rw [target107300]
    exact ⟨move107300, price45387⟩
  · unfold CheckedAddress
    rw [target107301]
    exact ⟨move107301, price45381⟩
  · unfold CheckedAddress
    rw [target107302]
    exact ⟨move107302, price45387⟩
  · unfold CheckedAddress
    rw [target107303]
    exact ⟨move107303, price45387⟩
  · unfold CheckedAddress
    rw [target107304]
    exact ⟨move107304, price45381⟩
  · unfold CheckedAddress
    rw [target107305]
    exact ⟨move107305, price45387⟩
  · unfold CheckedAddress
    rw [target107306]
    exact ⟨move107306, price45387⟩

end Levine.RankThreeLowCharts.Chart1044
