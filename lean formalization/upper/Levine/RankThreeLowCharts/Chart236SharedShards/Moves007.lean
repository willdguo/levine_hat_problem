import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48214 : moveTest 48214 = true := by kernel_check_true
private theorem target48214 : target (flat 48214) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48215 : moveTest 48215 = true := by kernel_check_true
private theorem target48215 : target (flat 48215) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48216 : moveTest 48216 = true := by kernel_check_true
private theorem target48216 : target (flat 48216) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48217 : moveTest 48217 = true := by kernel_check_true
private theorem target48217 : target (flat 48217) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48218 : moveTest 48218 = true := by kernel_check_true
private theorem target48218 : target (flat 48218) = 16910 := of_decide_eq_true (by kernel_check_true)

private theorem move48219 : moveTest 48219 = true := by kernel_check_true
private theorem target48219 : target (flat 48219) = 16910 := of_decide_eq_true (by kernel_check_true)

private theorem move48220 : moveTest 48220 = true := by kernel_check_true
private theorem target48220 : target (flat 48220) = 16917 := of_decide_eq_true (by kernel_check_true)

private theorem move48221 : moveTest 48221 = true := by kernel_check_true
private theorem target48221 : target (flat 48221) = 16917 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 48214 ≤ a) (hi : a < 48222) :
    CheckedAddress a := by
  have choice : a = 48214 ∨ a = 48215 ∨ a = 48216 ∨ a = 48217 ∨ a = 48218 ∨ a = 48219 ∨ a = 48220 ∨ a = 48221 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48214]
    exact ⟨move48214, price16922⟩
  · unfold CheckedAddress
    rw [target48215]
    exact ⟨move48215, price16919⟩
  · unfold CheckedAddress
    rw [target48216]
    exact ⟨move48216, price16913⟩
  · unfold CheckedAddress
    rw [target48217]
    exact ⟨move48217, price16925⟩
  · unfold CheckedAddress
    rw [target48218]
    exact ⟨move48218, price16910⟩
  · unfold CheckedAddress
    rw [target48219]
    exact ⟨move48219, price16910⟩
  · unfold CheckedAddress
    rw [target48220]
    exact ⟨move48220, price16917⟩
  · unfold CheckedAddress
    rw [target48221]
    exact ⟨move48221, price16917⟩

end Levine.RankThreeLowCharts.Chart236
