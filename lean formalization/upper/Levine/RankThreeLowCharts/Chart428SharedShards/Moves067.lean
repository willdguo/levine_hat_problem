import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68531 : moveTest 68531 = true := by kernel_check_true
private theorem target68531 : target (flat 68531) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68532 : moveTest 68532 = true := by kernel_check_true
private theorem target68532 : target (flat 68532) = 24102 := of_decide_eq_true (by kernel_check_true)

private theorem move68533 : moveTest 68533 = true := by kernel_check_true
private theorem target68533 : target (flat 68533) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68534 : moveTest 68534 = true := by kernel_check_true
private theorem target68534 : target (flat 68534) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68535 : moveTest 68535 = true := by kernel_check_true
private theorem target68535 : target (flat 68535) = 24105 := of_decide_eq_true (by kernel_check_true)

private theorem move68536 : moveTest 68536 = true := by kernel_check_true
private theorem target68536 : target (flat 68536) = 24101 := of_decide_eq_true (by kernel_check_true)

private theorem move68537 : moveTest 68537 = true := by kernel_check_true
private theorem target68537 : target (flat 68537) = 24080 := of_decide_eq_true (by kernel_check_true)

private theorem move68538 : moveTest 68538 = true := by kernel_check_true
private theorem target68538 : target (flat 68538) = 24081 := of_decide_eq_true (by kernel_check_true)

theorem moves67 (a : ℕ) (lo : 68531 ≤ a) (hi : a < 68539) :
    CheckedAddress a := by
  have choice : a = 68531 ∨ a = 68532 ∨ a = 68533 ∨ a = 68534 ∨ a = 68535 ∨ a = 68536 ∨ a = 68537 ∨ a = 68538 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68531]
    exact ⟨move68531, price24102⟩
  · unfold CheckedAddress
    rw [target68532]
    exact ⟨move68532, price24102⟩
  · unfold CheckedAddress
    rw [target68533]
    exact ⟨move68533, price24101⟩
  · unfold CheckedAddress
    rw [target68534]
    exact ⟨move68534, price24105⟩
  · unfold CheckedAddress
    rw [target68535]
    exact ⟨move68535, price24105⟩
  · unfold CheckedAddress
    rw [target68536]
    exact ⟨move68536, price24101⟩
  · unfold CheckedAddress
    rw [target68537]
    exact ⟨move68537, price24080⟩
  · unfold CheckedAddress
    rw [target68538]
    exact ⟨move68538, price24081⟩

end Levine.RankThreeLowCharts.Chart428
