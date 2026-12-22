import Levine.RankThreeLowCharts.Chart1044SharedShards.Input
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1044SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1044
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107387 : moveTest 107387 = true := by kernel_check_true
private theorem target107387 : target (flat 107387) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107388 : moveTest 107388 = true := by kernel_check_true
private theorem target107388 : target (flat 107388) = 45387 := of_decide_eq_true (by kernel_check_true)

private theorem move107389 : moveTest 107389 = true := by kernel_check_true
private theorem target107389 : target (flat 107389) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107390 : moveTest 107390 = true := by kernel_check_true
private theorem target107390 : target (flat 107390) = 45386 := of_decide_eq_true (by kernel_check_true)

private theorem move107391 : moveTest 107391 = true := by kernel_check_true
private theorem target107391 : target (flat 107391) = 45385 := of_decide_eq_true (by kernel_check_true)

private theorem move107392 : moveTest 107392 = true := by kernel_check_true
private theorem target107392 : target (flat 107392) = 45383 := of_decide_eq_true (by kernel_check_true)

private theorem move107393 : moveTest 107393 = true := by kernel_check_true
private theorem target107393 : target (flat 107393) = 45382 := of_decide_eq_true (by kernel_check_true)

private theorem move107394 : moveTest 107394 = true := by kernel_check_true
private theorem target107394 : target (flat 107394) = 45386 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 107387 ≤ a) (hi : a < 107395) :
    CheckedAddress a := by
  have choice : a = 107387 ∨ a = 107388 ∨ a = 107389 ∨ a = 107390 ∨ a = 107391 ∨ a = 107392 ∨ a = 107393 ∨ a = 107394 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107387]
    exact ⟨move107387, price45387⟩
  · unfold CheckedAddress
    rw [target107388]
    exact ⟨move107388, price45387⟩
  · unfold CheckedAddress
    rw [target107389]
    exact ⟨move107389, price45382⟩
  · unfold CheckedAddress
    rw [target107390]
    exact ⟨move107390, price45386⟩
  · unfold CheckedAddress
    rw [target107391]
    exact ⟨move107391, price45385⟩
  · unfold CheckedAddress
    rw [target107392]
    exact ⟨move107392, price45383⟩
  · unfold CheckedAddress
    rw [target107393]
    exact ⟨move107393, price45382⟩
  · unfold CheckedAddress
    rw [target107394]
    exact ⟨move107394, price45386⟩

end Levine.RankThreeLowCharts.Chart1044
