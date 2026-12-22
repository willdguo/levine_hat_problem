import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80624 : moveTest 80624 = true := by kernel_check_true
private theorem target80624 : target (flat 80624) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80625 : moveTest 80625 = true := by kernel_check_true
private theorem target80625 : target (flat 80625) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80626 : moveTest 80626 = true := by kernel_check_true
private theorem target80626 : target (flat 80626) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80627 : moveTest 80627 = true := by kernel_check_true
private theorem target80627 : target (flat 80627) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80628 : moveTest 80628 = true := by kernel_check_true
private theorem target80628 : target (flat 80628) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80629 : moveTest 80629 = true := by kernel_check_true
private theorem target80629 : target (flat 80629) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80630 : moveTest 80630 = true := by kernel_check_true
private theorem target80630 : target (flat 80630) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80631 : moveTest 80631 = true := by kernel_check_true
private theorem target80631 : target (flat 80631) = 30831 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 80624 ≤ a) (hi : a < 80632) :
    CheckedAddress a := by
  have choice : a = 80624 ∨ a = 80625 ∨ a = 80626 ∨ a = 80627 ∨ a = 80628 ∨ a = 80629 ∨ a = 80630 ∨ a = 80631 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80624]
    exact ⟨move80624, price30821⟩
  · unfold CheckedAddress
    rw [target80625]
    exact ⟨move80625, price30832⟩
  · unfold CheckedAddress
    rw [target80626]
    exact ⟨move80626, price30821⟩
  · unfold CheckedAddress
    rw [target80627]
    exact ⟨move80627, price30826⟩
  · unfold CheckedAddress
    rw [target80628]
    exact ⟨move80628, price30826⟩
  · unfold CheckedAddress
    rw [target80629]
    exact ⟨move80629, price30832⟩
  · unfold CheckedAddress
    rw [target80630]
    exact ⟨move80630, price30831⟩
  · unfold CheckedAddress
    rw [target80631]
    exact ⟨move80631, price30831⟩

end Levine.RankThreeLowCharts.Chart513
