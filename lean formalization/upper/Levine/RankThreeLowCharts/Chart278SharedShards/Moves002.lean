import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56783 : moveTest 56783 = true := by kernel_check_true
private theorem target56783 : target (flat 56783) = 18837 := of_decide_eq_true (by kernel_check_true)

private theorem move56784 : moveTest 56784 = true := by kernel_check_true
private theorem target56784 : target (flat 56784) = 18846 := of_decide_eq_true (by kernel_check_true)

private theorem move56785 : moveTest 56785 = true := by kernel_check_true
private theorem target56785 : target (flat 56785) = 18835 := of_decide_eq_true (by kernel_check_true)

private theorem move56786 : moveTest 56786 = true := by kernel_check_true
private theorem target56786 : target (flat 56786) = 18843 := of_decide_eq_true (by kernel_check_true)

private theorem move56787 : moveTest 56787 = true := by kernel_check_true
private theorem target56787 : target (flat 56787) = 18842 := of_decide_eq_true (by kernel_check_true)

private theorem move56788 : moveTest 56788 = true := by kernel_check_true
private theorem target56788 : target (flat 56788) = 18825 := of_decide_eq_true (by kernel_check_true)

private theorem move56789 : moveTest 56789 = true := by kernel_check_true
private theorem target56789 : target (flat 56789) = 18849 := of_decide_eq_true (by kernel_check_true)

private theorem move56790 : moveTest 56790 = true := by kernel_check_true
private theorem target56790 : target (flat 56790) = 18827 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 56783 ≤ a) (hi : a < 56791) :
    CheckedAddress a := by
  have choice : a = 56783 ∨ a = 56784 ∨ a = 56785 ∨ a = 56786 ∨ a = 56787 ∨ a = 56788 ∨ a = 56789 ∨ a = 56790 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56783]
    exact ⟨move56783, price18837⟩
  · unfold CheckedAddress
    rw [target56784]
    exact ⟨move56784, price18846⟩
  · unfold CheckedAddress
    rw [target56785]
    exact ⟨move56785, price18835⟩
  · unfold CheckedAddress
    rw [target56786]
    exact ⟨move56786, price18843⟩
  · unfold CheckedAddress
    rw [target56787]
    exact ⟨move56787, price18842⟩
  · unfold CheckedAddress
    rw [target56788]
    exact ⟨move56788, price18825⟩
  · unfold CheckedAddress
    rw [target56789]
    exact ⟨move56789, price18849⟩
  · unfold CheckedAddress
    rw [target56790]
    exact ⟨move56790, price18827⟩

end Levine.RankThreeLowCharts.Chart278
