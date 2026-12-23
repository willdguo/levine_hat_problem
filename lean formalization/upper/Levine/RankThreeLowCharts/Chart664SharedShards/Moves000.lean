import Levine.RankThreeLowCharts.Chart664SharedShards.Input
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart664SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart664
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89671 : moveTest 89671 = true := by kernel_check_true
private theorem target89671 : target (flat 89671) = 36715 := of_decide_eq_true (by kernel_check_true)

private theorem move89672 : moveTest 89672 = true := by kernel_check_true
private theorem target89672 : target (flat 89672) = 36712 := of_decide_eq_true (by kernel_check_true)

private theorem move89673 : moveTest 89673 = true := by kernel_check_true
private theorem target89673 : target (flat 89673) = 36716 := of_decide_eq_true (by kernel_check_true)

private theorem move89674 : moveTest 89674 = true := by kernel_check_true
private theorem target89674 : target (flat 89674) = 36745 := of_decide_eq_true (by kernel_check_true)

private theorem move89675 : moveTest 89675 = true := by kernel_check_true
private theorem target89675 : target (flat 89675) = 36720 := of_decide_eq_true (by kernel_check_true)

private theorem move89676 : moveTest 89676 = true := by kernel_check_true
private theorem target89676 : target (flat 89676) = 36749 := of_decide_eq_true (by kernel_check_true)

private theorem move89677 : moveTest 89677 = true := by kernel_check_true
private theorem target89677 : target (flat 89677) = 36738 := of_decide_eq_true (by kernel_check_true)

private theorem move89678 : moveTest 89678 = true := by kernel_check_true
private theorem target89678 : target (flat 89678) = 36730 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 89671 ≤ a) (hi : a < 89679) :
    CheckedAddress a := by
  have choice : a = 89671 ∨ a = 89672 ∨ a = 89673 ∨ a = 89674 ∨ a = 89675 ∨ a = 89676 ∨ a = 89677 ∨ a = 89678 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89671]
    exact ⟨move89671, price36715⟩
  · unfold CheckedAddress
    rw [target89672]
    exact ⟨move89672, price36712⟩
  · unfold CheckedAddress
    rw [target89673]
    exact ⟨move89673, price36716⟩
  · unfold CheckedAddress
    rw [target89674]
    exact ⟨move89674, price36745⟩
  · unfold CheckedAddress
    rw [target89675]
    exact ⟨move89675, price36720⟩
  · unfold CheckedAddress
    rw [target89676]
    exact ⟨move89676, price36749⟩
  · unfold CheckedAddress
    rw [target89677]
    exact ⟨move89677, price36738⟩
  · unfold CheckedAddress
    rw [target89678]
    exact ⟨move89678, price36730⟩

end Levine.RankThreeLowCharts.Chart664
