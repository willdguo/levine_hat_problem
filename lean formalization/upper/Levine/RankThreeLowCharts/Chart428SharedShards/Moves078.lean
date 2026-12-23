import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68619 : moveTest 68619 = true := by kernel_check_true
private theorem target68619 : target (flat 68619) = 24108 := of_decide_eq_true (by kernel_check_true)

private theorem move68620 : moveTest 68620 = true := by kernel_check_true
private theorem target68620 : target (flat 68620) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68621 : moveTest 68621 = true := by kernel_check_true
private theorem target68621 : target (flat 68621) = 24109 := of_decide_eq_true (by kernel_check_true)

private theorem move68622 : moveTest 68622 = true := by kernel_check_true
private theorem target68622 : target (flat 68622) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68623 : moveTest 68623 = true := by kernel_check_true
private theorem target68623 : target (flat 68623) = 24088 := of_decide_eq_true (by kernel_check_true)

private theorem move68624 : moveTest 68624 = true := by kernel_check_true
private theorem target68624 : target (flat 68624) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68625 : moveTest 68625 = true := by kernel_check_true
private theorem target68625 : target (flat 68625) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68626 : moveTest 68626 = true := by kernel_check_true
private theorem target68626 : target (flat 68626) = 24110 := of_decide_eq_true (by kernel_check_true)

theorem moves78 (a : ℕ) (lo : 68619 ≤ a) (hi : a < 68627) :
    CheckedAddress a := by
  have choice : a = 68619 ∨ a = 68620 ∨ a = 68621 ∨ a = 68622 ∨ a = 68623 ∨ a = 68624 ∨ a = 68625 ∨ a = 68626 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68619]
    exact ⟨move68619, price24108⟩
  · unfold CheckedAddress
    rw [target68620]
    exact ⟨move68620, price24109⟩
  · unfold CheckedAddress
    rw [target68621]
    exact ⟨move68621, price24109⟩
  · unfold CheckedAddress
    rw [target68622]
    exact ⟨move68622, price24088⟩
  · unfold CheckedAddress
    rw [target68623]
    exact ⟨move68623, price24088⟩
  · unfold CheckedAddress
    rw [target68624]
    exact ⟨move68624, price24093⟩
  · unfold CheckedAddress
    rw [target68625]
    exact ⟨move68625, price24083⟩
  · unfold CheckedAddress
    rw [target68626]
    exact ⟨move68626, price24110⟩

end Levine.RankThreeLowCharts.Chart428
