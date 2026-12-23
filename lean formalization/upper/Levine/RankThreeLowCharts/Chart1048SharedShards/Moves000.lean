import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107587 : moveTest 107587 = true := by kernel_check_true
private theorem target107587 : target (flat 107587) = 45390 := of_decide_eq_true (by kernel_check_true)

private theorem move107588 : moveTest 107588 = true := by kernel_check_true
private theorem target107588 : target (flat 107588) = 45390 := of_decide_eq_true (by kernel_check_true)

private theorem move107589 : moveTest 107589 = true := by kernel_check_true
private theorem target107589 : target (flat 107589) = 45404 := of_decide_eq_true (by kernel_check_true)

private theorem move107590 : moveTest 107590 = true := by kernel_check_true
private theorem target107590 : target (flat 107590) = 45400 := of_decide_eq_true (by kernel_check_true)

private theorem move107591 : moveTest 107591 = true := by kernel_check_true
private theorem target107591 : target (flat 107591) = 45391 := of_decide_eq_true (by kernel_check_true)

private theorem move107592 : moveTest 107592 = true := by kernel_check_true
private theorem target107592 : target (flat 107592) = 45404 := of_decide_eq_true (by kernel_check_true)

private theorem move107593 : moveTest 107593 = true := by kernel_check_true
private theorem target107593 : target (flat 107593) = 45400 := of_decide_eq_true (by kernel_check_true)

private theorem move107594 : moveTest 107594 = true := by kernel_check_true
private theorem target107594 : target (flat 107594) = 45391 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 107587 ≤ a) (hi : a < 107595) :
    CheckedAddress a := by
  have choice : a = 107587 ∨ a = 107588 ∨ a = 107589 ∨ a = 107590 ∨ a = 107591 ∨ a = 107592 ∨ a = 107593 ∨ a = 107594 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107587]
    exact ⟨move107587, price45390⟩
  · unfold CheckedAddress
    rw [target107588]
    exact ⟨move107588, price45390⟩
  · unfold CheckedAddress
    rw [target107589]
    exact ⟨move107589, price45404⟩
  · unfold CheckedAddress
    rw [target107590]
    exact ⟨move107590, price45400⟩
  · unfold CheckedAddress
    rw [target107591]
    exact ⟨move107591, price45391⟩
  · unfold CheckedAddress
    rw [target107592]
    exact ⟨move107592, price45404⟩
  · unfold CheckedAddress
    rw [target107593]
    exact ⟨move107593, price45400⟩
  · unfold CheckedAddress
    rw [target107594]
    exact ⟨move107594, price45391⟩

end Levine.RankThreeLowCharts.Chart1048
