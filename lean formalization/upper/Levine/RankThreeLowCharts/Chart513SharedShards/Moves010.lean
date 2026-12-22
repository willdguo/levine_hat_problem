import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80560 : moveTest 80560 = true := by kernel_check_true
private theorem target80560 : target (flat 80560) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80561 : moveTest 80561 = true := by kernel_check_true
private theorem target80561 : target (flat 80561) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80562 : moveTest 80562 = true := by kernel_check_true
private theorem target80562 : target (flat 80562) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80563 : moveTest 80563 = true := by kernel_check_true
private theorem target80563 : target (flat 80563) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80564 : moveTest 80564 = true := by kernel_check_true
private theorem target80564 : target (flat 80564) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80565 : moveTest 80565 = true := by kernel_check_true
private theorem target80565 : target (flat 80565) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80566 : moveTest 80566 = true := by kernel_check_true
private theorem target80566 : target (flat 80566) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80567 : moveTest 80567 = true := by kernel_check_true
private theorem target80567 : target (flat 80567) = 30832 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 80560 ≤ a) (hi : a < 80568) :
    CheckedAddress a := by
  have choice : a = 80560 ∨ a = 80561 ∨ a = 80562 ∨ a = 80563 ∨ a = 80564 ∨ a = 80565 ∨ a = 80566 ∨ a = 80567 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80560]
    exact ⟨move80560, price30826⟩
  · unfold CheckedAddress
    rw [target80561]
    exact ⟨move80561, price30831⟩
  · unfold CheckedAddress
    rw [target80562]
    exact ⟨move80562, price30832⟩
  · unfold CheckedAddress
    rw [target80563]
    exact ⟨move80563, price30821⟩
  · unfold CheckedAddress
    rw [target80564]
    exact ⟨move80564, price30826⟩
  · unfold CheckedAddress
    rw [target80565]
    exact ⟨move80565, price30819⟩
  · unfold CheckedAddress
    rw [target80566]
    exact ⟨move80566, price30823⟩
  · unfold CheckedAddress
    rw [target80567]
    exact ⟨move80567, price30832⟩

end Levine.RankThreeLowCharts.Chart513
