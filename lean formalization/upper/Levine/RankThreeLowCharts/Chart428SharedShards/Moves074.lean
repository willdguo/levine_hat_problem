import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68587 : moveTest 68587 = true := by kernel_check_true
private theorem target68587 : target (flat 68587) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68588 : moveTest 68588 = true := by kernel_check_true
private theorem target68588 : target (flat 68588) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68589 : moveTest 68589 = true := by kernel_check_true
private theorem target68589 : target (flat 68589) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68590 : moveTest 68590 = true := by kernel_check_true
private theorem target68590 : target (flat 68590) = 24096 := of_decide_eq_true (by kernel_check_true)

private theorem move68591 : moveTest 68591 = true := by kernel_check_true
private theorem target68591 : target (flat 68591) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68592 : moveTest 68592 = true := by kernel_check_true
private theorem target68592 : target (flat 68592) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68593 : moveTest 68593 = true := by kernel_check_true
private theorem target68593 : target (flat 68593) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68594 : moveTest 68594 = true := by kernel_check_true
private theorem target68594 : target (flat 68594) = 24084 := of_decide_eq_true (by kernel_check_true)

theorem moves74 (a : ℕ) (lo : 68587 ≤ a) (hi : a < 68595) :
    CheckedAddress a := by
  have choice : a = 68587 ∨ a = 68588 ∨ a = 68589 ∨ a = 68590 ∨ a = 68591 ∨ a = 68592 ∨ a = 68593 ∨ a = 68594 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68587]
    exact ⟨move68587, price24083⟩
  · unfold CheckedAddress
    rw [target68588]
    exact ⟨move68588, price24096⟩
  · unfold CheckedAddress
    rw [target68589]
    exact ⟨move68589, price24085⟩
  · unfold CheckedAddress
    rw [target68590]
    exact ⟨move68590, price24096⟩
  · unfold CheckedAddress
    rw [target68591]
    exact ⟨move68591, price24085⟩
  · unfold CheckedAddress
    rw [target68592]
    exact ⟨move68592, price24087⟩
  · unfold CheckedAddress
    rw [target68593]
    exact ⟨move68593, price24087⟩
  · unfold CheckedAddress
    rw [target68594]
    exact ⟨move68594, price24084⟩

end Levine.RankThreeLowCharts.Chart428
