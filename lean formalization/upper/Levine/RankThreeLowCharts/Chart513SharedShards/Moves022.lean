import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80656 : moveTest 80656 = true := by kernel_check_true
private theorem target80656 : target (flat 80656) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80657 : moveTest 80657 = true := by kernel_check_true
private theorem target80657 : target (flat 80657) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80658 : moveTest 80658 = true := by kernel_check_true
private theorem target80658 : target (flat 80658) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80659 : moveTest 80659 = true := by kernel_check_true
private theorem target80659 : target (flat 80659) = 30830 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 80656 ≤ a) (hi : a < 80660) :
    CheckedAddress a := by
  have choice : a = 80656 ∨ a = 80657 ∨ a = 80658 ∨ a = 80659 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80656]
    exact ⟨move80656, price30823⟩
  · unfold CheckedAddress
    rw [target80657]
    exact ⟨move80657, price30824⟩
  · unfold CheckedAddress
    rw [target80658]
    exact ⟨move80658, price30833⟩
  · unfold CheckedAddress
    rw [target80659]
    exact ⟨move80659, price30830⟩

end Levine.RankThreeLowCharts.Chart513
