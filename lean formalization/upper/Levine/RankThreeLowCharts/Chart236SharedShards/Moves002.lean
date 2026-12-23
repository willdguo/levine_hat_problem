import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48174 : moveTest 48174 = true := by kernel_check_true
private theorem target48174 : target (flat 48174) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48175 : moveTest 48175 = true := by kernel_check_true
private theorem target48175 : target (flat 48175) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48176 : moveTest 48176 = true := by kernel_check_true
private theorem target48176 : target (flat 48176) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48177 : moveTest 48177 = true := by kernel_check_true
private theorem target48177 : target (flat 48177) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48178 : moveTest 48178 = true := by kernel_check_true
private theorem target48178 : target (flat 48178) = 16910 := of_decide_eq_true (by kernel_check_true)

private theorem move48179 : moveTest 48179 = true := by kernel_check_true
private theorem target48179 : target (flat 48179) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48180 : moveTest 48180 = true := by kernel_check_true
private theorem target48180 : target (flat 48180) = 16905 := of_decide_eq_true (by kernel_check_true)

private theorem move48181 : moveTest 48181 = true := by kernel_check_true
private theorem target48181 : target (flat 48181) = 16903 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 48174 ≤ a) (hi : a < 48182) :
    CheckedAddress a := by
  have choice : a = 48174 ∨ a = 48175 ∨ a = 48176 ∨ a = 48177 ∨ a = 48178 ∨ a = 48179 ∨ a = 48180 ∨ a = 48181 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48174]
    exact ⟨move48174, price16913⟩
  · unfold CheckedAddress
    rw [target48175]
    exact ⟨move48175, price16919⟩
  · unfold CheckedAddress
    rw [target48176]
    exact ⟨move48176, price16925⟩
  · unfold CheckedAddress
    rw [target48177]
    exact ⟨move48177, price16922⟩
  · unfold CheckedAddress
    rw [target48178]
    exact ⟨move48178, price16910⟩
  · unfold CheckedAddress
    rw [target48179]
    exact ⟨move48179, price16909⟩
  · unfold CheckedAddress
    rw [target48180]
    exact ⟨move48180, price16905⟩
  · unfold CheckedAddress
    rw [target48181]
    exact ⟨move48181, price16903⟩

end Levine.RankThreeLowCharts.Chart236
