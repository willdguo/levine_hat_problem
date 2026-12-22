import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50171 : moveTest 50171 = true := by kernel_check_true
private theorem target50171 : target (flat 50171) = 17108 := of_decide_eq_true (by kernel_check_true)

private theorem move50172 : moveTest 50172 = true := by kernel_check_true
private theorem target50172 : target (flat 50172) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50173 : moveTest 50173 = true := by kernel_check_true
private theorem target50173 : target (flat 50173) = 17121 := of_decide_eq_true (by kernel_check_true)

private theorem move50174 : moveTest 50174 = true := by kernel_check_true
private theorem target50174 : target (flat 50174) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50175 : moveTest 50175 = true := by kernel_check_true
private theorem target50175 : target (flat 50175) = 17121 := of_decide_eq_true (by kernel_check_true)

private theorem move50176 : moveTest 50176 = true := by kernel_check_true
private theorem target50176 : target (flat 50176) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50177 : moveTest 50177 = true := by kernel_check_true
private theorem target50177 : target (flat 50177) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50178 : moveTest 50178 = true := by kernel_check_true
private theorem target50178 : target (flat 50178) = 17107 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 50171 ≤ a) (hi : a < 50179) :
    CheckedAddress a := by
  have choice : a = 50171 ∨ a = 50172 ∨ a = 50173 ∨ a = 50174 ∨ a = 50175 ∨ a = 50176 ∨ a = 50177 ∨ a = 50178 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50171]
    exact ⟨move50171, price17108⟩
  · unfold CheckedAddress
    rw [target50172]
    exact ⟨move50172, price17122⟩
  · unfold CheckedAddress
    rw [target50173]
    exact ⟨move50173, price17121⟩
  · unfold CheckedAddress
    rw [target50174]
    exact ⟨move50174, price17122⟩
  · unfold CheckedAddress
    rw [target50175]
    exact ⟨move50175, price17121⟩
  · unfold CheckedAddress
    rw [target50176]
    exact ⟨move50176, price17122⟩
  · unfold CheckedAddress
    rw [target50177]
    exact ⟨move50177, price17122⟩
  · unfold CheckedAddress
    rw [target50178]
    exact ⟨move50178, price17107⟩

end Levine.RankThreeLowCharts.Chart245
