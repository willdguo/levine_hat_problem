import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56855 : moveTest 56855 = true := by kernel_check_true
private theorem target56855 : target (flat 56855) = 18834 := of_decide_eq_true (by kernel_check_true)

private theorem move56856 : moveTest 56856 = true := by kernel_check_true
private theorem target56856 : target (flat 56856) = 18842 := of_decide_eq_true (by kernel_check_true)

private theorem move56857 : moveTest 56857 = true := by kernel_check_true
private theorem target56857 : target (flat 56857) = 18845 := of_decide_eq_true (by kernel_check_true)

private theorem move56858 : moveTest 56858 = true := by kernel_check_true
private theorem target56858 : target (flat 56858) = 18824 := of_decide_eq_true (by kernel_check_true)

private theorem move56859 : moveTest 56859 = true := by kernel_check_true
private theorem target56859 : target (flat 56859) = 18830 := of_decide_eq_true (by kernel_check_true)

private theorem move56860 : moveTest 56860 = true := by kernel_check_true
private theorem target56860 : target (flat 56860) = 18828 := of_decide_eq_true (by kernel_check_true)

private theorem move56861 : moveTest 56861 = true := by kernel_check_true
private theorem target56861 : target (flat 56861) = 18849 := of_decide_eq_true (by kernel_check_true)

private theorem move56862 : moveTest 56862 = true := by kernel_check_true
private theorem target56862 : target (flat 56862) = 18825 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 56855 ≤ a) (hi : a < 56863) :
    CheckedAddress a := by
  have choice : a = 56855 ∨ a = 56856 ∨ a = 56857 ∨ a = 56858 ∨ a = 56859 ∨ a = 56860 ∨ a = 56861 ∨ a = 56862 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56855]
    exact ⟨move56855, price18834⟩
  · unfold CheckedAddress
    rw [target56856]
    exact ⟨move56856, price18842⟩
  · unfold CheckedAddress
    rw [target56857]
    exact ⟨move56857, price18845⟩
  · unfold CheckedAddress
    rw [target56858]
    exact ⟨move56858, price18824⟩
  · unfold CheckedAddress
    rw [target56859]
    exact ⟨move56859, price18830⟩
  · unfold CheckedAddress
    rw [target56860]
    exact ⟨move56860, price18828⟩
  · unfold CheckedAddress
    rw [target56861]
    exact ⟨move56861, price18849⟩
  · unfold CheckedAddress
    rw [target56862]
    exact ⟨move56862, price18825⟩

end Levine.RankThreeLowCharts.Chart278
