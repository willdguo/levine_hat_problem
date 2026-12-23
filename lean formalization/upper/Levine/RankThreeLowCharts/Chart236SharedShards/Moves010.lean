import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48238 : moveTest 48238 = true := by kernel_check_true
private theorem target48238 : target (flat 48238) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48239 : moveTest 48239 = true := by kernel_check_true
private theorem target48239 : target (flat 48239) = 16925 := of_decide_eq_true (by kernel_check_true)

private theorem move48240 : moveTest 48240 = true := by kernel_check_true
private theorem target48240 : target (flat 48240) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48241 : moveTest 48241 = true := by kernel_check_true
private theorem target48241 : target (flat 48241) = 16904 := of_decide_eq_true (by kernel_check_true)

private theorem move48242 : moveTest 48242 = true := by kernel_check_true
private theorem target48242 : target (flat 48242) = 16905 := of_decide_eq_true (by kernel_check_true)

private theorem move48243 : moveTest 48243 = true := by kernel_check_true
private theorem target48243 : target (flat 48243) = 16903 := of_decide_eq_true (by kernel_check_true)

private theorem move48244 : moveTest 48244 = true := by kernel_check_true
private theorem target48244 : target (flat 48244) = 16929 := of_decide_eq_true (by kernel_check_true)

private theorem move48245 : moveTest 48245 = true := by kernel_check_true
private theorem target48245 : target (flat 48245) = 16913 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 48238 ≤ a) (hi : a < 48246) :
    CheckedAddress a := by
  have choice : a = 48238 ∨ a = 48239 ∨ a = 48240 ∨ a = 48241 ∨ a = 48242 ∨ a = 48243 ∨ a = 48244 ∨ a = 48245 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48238]
    exact ⟨move48238, price16919⟩
  · unfold CheckedAddress
    rw [target48239]
    exact ⟨move48239, price16925⟩
  · unfold CheckedAddress
    rw [target48240]
    exact ⟨move48240, price16922⟩
  · unfold CheckedAddress
    rw [target48241]
    exact ⟨move48241, price16904⟩
  · unfold CheckedAddress
    rw [target48242]
    exact ⟨move48242, price16905⟩
  · unfold CheckedAddress
    rw [target48243]
    exact ⟨move48243, price16903⟩
  · unfold CheckedAddress
    rw [target48244]
    exact ⟨move48244, price16929⟩
  · unfold CheckedAddress
    rw [target48245]
    exact ⟨move48245, price16913⟩

end Levine.RankThreeLowCharts.Chart236
