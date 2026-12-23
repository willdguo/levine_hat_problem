import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48166 : moveTest 48166 = true := by kernel_check_true
private theorem target48166 : target (flat 48166) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48167 : moveTest 48167 = true := by kernel_check_true
private theorem target48167 : target (flat 48167) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48168 : moveTest 48168 = true := by kernel_check_true
private theorem target48168 : target (flat 48168) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48169 : moveTest 48169 = true := by kernel_check_true
private theorem target48169 : target (flat 48169) = 16916 := of_decide_eq_true (by kernel_check_true)

private theorem move48170 : moveTest 48170 = true := by kernel_check_true
private theorem target48170 : target (flat 48170) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48171 : moveTest 48171 = true := by kernel_check_true
private theorem target48171 : target (flat 48171) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48172 : moveTest 48172 = true := by kernel_check_true
private theorem target48172 : target (flat 48172) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48173 : moveTest 48173 = true := by kernel_check_true
private theorem target48173 : target (flat 48173) = 16925 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 48166 ≤ a) (hi : a < 48174) :
    CheckedAddress a := by
  have choice : a = 48166 ∨ a = 48167 ∨ a = 48168 ∨ a = 48169 ∨ a = 48170 ∨ a = 48171 ∨ a = 48172 ∨ a = 48173 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48166]
    exact ⟨move48166, price16909⟩
  · unfold CheckedAddress
    rw [target48167]
    exact ⟨move48167, price16909⟩
  · unfold CheckedAddress
    rw [target48168]
    exact ⟨move48168, price16916⟩
  · unfold CheckedAddress
    rw [target48169]
    exact ⟨move48169, price16916⟩
  · unfold CheckedAddress
    rw [target48170]
    exact ⟨move48170, price16913⟩
  · unfold CheckedAddress
    rw [target48171]
    exact ⟨move48171, price16919⟩
  · unfold CheckedAddress
    rw [target48172]
    exact ⟨move48172, price16922⟩
  · unfold CheckedAddress
    rw [target48173]
    exact ⟨move48173, price16925⟩

end Levine.RankThreeLowCharts.Chart236
