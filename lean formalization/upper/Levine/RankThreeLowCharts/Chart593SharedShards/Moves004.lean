import Levine.RankThreeLowCharts.Chart593SharedShards.Input
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86205 : moveTest 86205 = true := by kernel_check_true
private theorem target86205 : target (flat 86205) = 34845 := of_decide_eq_true (by kernel_check_true)

private theorem move86206 : moveTest 86206 = true := by kernel_check_true
private theorem target86206 : target (flat 86206) = 34878 := of_decide_eq_true (by kernel_check_true)

private theorem move86207 : moveTest 86207 = true := by kernel_check_true
private theorem target86207 : target (flat 86207) = 34867 := of_decide_eq_true (by kernel_check_true)

private theorem move86208 : moveTest 86208 = true := by kernel_check_true
private theorem target86208 : target (flat 86208) = 34846 := of_decide_eq_true (by kernel_check_true)

private theorem move86209 : moveTest 86209 = true := by kernel_check_true
private theorem target86209 : target (flat 86209) = 34831 := of_decide_eq_true (by kernel_check_true)

private theorem move86210 : moveTest 86210 = true := by kernel_check_true
private theorem target86210 : target (flat 86210) = 34832 := of_decide_eq_true (by kernel_check_true)

private theorem move86211 : moveTest 86211 = true := by kernel_check_true
private theorem target86211 : target (flat 86211) = 34850 := of_decide_eq_true (by kernel_check_true)

private theorem move86212 : moveTest 86212 = true := by kernel_check_true
private theorem target86212 : target (flat 86212) = 34828 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 86205 ≤ a) (hi : a < 86213) :
    CheckedAddress a := by
  have choice : a = 86205 ∨ a = 86206 ∨ a = 86207 ∨ a = 86208 ∨ a = 86209 ∨ a = 86210 ∨ a = 86211 ∨ a = 86212 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86205]
    exact ⟨move86205, price34845⟩
  · unfold CheckedAddress
    rw [target86206]
    exact ⟨move86206, price34878⟩
  · unfold CheckedAddress
    rw [target86207]
    exact ⟨move86207, price34867⟩
  · unfold CheckedAddress
    rw [target86208]
    exact ⟨move86208, price34846⟩
  · unfold CheckedAddress
    rw [target86209]
    exact ⟨move86209, price34831⟩
  · unfold CheckedAddress
    rw [target86210]
    exact ⟨move86210, price34832⟩
  · unfold CheckedAddress
    rw [target86211]
    exact ⟨move86211, price34850⟩
  · unfold CheckedAddress
    rw [target86212]
    exact ⟨move86212, price34828⟩

end Levine.RankThreeLowCharts.Chart593
