import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80552 : moveTest 80552 = true := by kernel_check_true
private theorem target80552 : target (flat 80552) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80553 : moveTest 80553 = true := by kernel_check_true
private theorem target80553 : target (flat 80553) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80554 : moveTest 80554 = true := by kernel_check_true
private theorem target80554 : target (flat 80554) = 30832 := of_decide_eq_true (by kernel_check_true)

private theorem move80555 : moveTest 80555 = true := by kernel_check_true
private theorem target80555 : target (flat 80555) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80556 : moveTest 80556 = true := by kernel_check_true
private theorem target80556 : target (flat 80556) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80557 : moveTest 80557 = true := by kernel_check_true
private theorem target80557 : target (flat 80557) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80558 : moveTest 80558 = true := by kernel_check_true
private theorem target80558 : target (flat 80558) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80559 : moveTest 80559 = true := by kernel_check_true
private theorem target80559 : target (flat 80559) = 30821 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 80552 ≤ a) (hi : a < 80560) :
    CheckedAddress a := by
  have choice : a = 80552 ∨ a = 80553 ∨ a = 80554 ∨ a = 80555 ∨ a = 80556 ∨ a = 80557 ∨ a = 80558 ∨ a = 80559 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80552]
    exact ⟨move80552, price30826⟩
  · unfold CheckedAddress
    rw [target80553]
    exact ⟨move80553, price30831⟩
  · unfold CheckedAddress
    rw [target80554]
    exact ⟨move80554, price30832⟩
  · unfold CheckedAddress
    rw [target80555]
    exact ⟨move80555, price30819⟩
  · unfold CheckedAddress
    rw [target80556]
    exact ⟨move80556, price30823⟩
  · unfold CheckedAddress
    rw [target80557]
    exact ⟨move80557, price30825⟩
  · unfold CheckedAddress
    rw [target80558]
    exact ⟨move80558, price30833⟩
  · unfold CheckedAddress
    rw [target80559]
    exact ⟨move80559, price30821⟩

end Levine.RankThreeLowCharts.Chart513
