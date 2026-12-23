import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48270 : moveTest 48270 = true := by kernel_check_true
private theorem target48270 : target (flat 48270) = 16903 := of_decide_eq_true (by kernel_check_true)

private theorem move48271 : moveTest 48271 = true := by kernel_check_true
private theorem target48271 : target (flat 48271) = 16913 := of_decide_eq_true (by kernel_check_true)

private theorem move48272 : moveTest 48272 = true := by kernel_check_true
private theorem target48272 : target (flat 48272) = 16919 := of_decide_eq_true (by kernel_check_true)

private theorem move48273 : moveTest 48273 = true := by kernel_check_true
private theorem target48273 : target (flat 48273) = 16904 := of_decide_eq_true (by kernel_check_true)

private theorem move48274 : moveTest 48274 = true := by kernel_check_true
private theorem target48274 : target (flat 48274) = 16904 := of_decide_eq_true (by kernel_check_true)

private theorem move48275 : moveTest 48275 = true := by kernel_check_true
private theorem target48275 : target (flat 48275) = 16922 := of_decide_eq_true (by kernel_check_true)

private theorem move48276 : moveTest 48276 = true := by kernel_check_true
private theorem target48276 : target (flat 48276) = 16909 := of_decide_eq_true (by kernel_check_true)

private theorem move48277 : moveTest 48277 = true := by kernel_check_true
private theorem target48277 : target (flat 48277) = 16905 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 48270 ≤ a) (hi : a < 48278) :
    CheckedAddress a := by
  have choice : a = 48270 ∨ a = 48271 ∨ a = 48272 ∨ a = 48273 ∨ a = 48274 ∨ a = 48275 ∨ a = 48276 ∨ a = 48277 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48270]
    exact ⟨move48270, price16903⟩
  · unfold CheckedAddress
    rw [target48271]
    exact ⟨move48271, price16913⟩
  · unfold CheckedAddress
    rw [target48272]
    exact ⟨move48272, price16919⟩
  · unfold CheckedAddress
    rw [target48273]
    exact ⟨move48273, price16904⟩
  · unfold CheckedAddress
    rw [target48274]
    exact ⟨move48274, price16904⟩
  · unfold CheckedAddress
    rw [target48275]
    exact ⟨move48275, price16922⟩
  · unfold CheckedAddress
    rw [target48276]
    exact ⟨move48276, price16909⟩
  · unfold CheckedAddress
    rw [target48277]
    exact ⟨move48277, price16905⟩

end Levine.RankThreeLowCharts.Chart236
