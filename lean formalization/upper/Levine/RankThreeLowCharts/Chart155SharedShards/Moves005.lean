import Levine.RankThreeLowCharts.Chart155SharedShards.Input
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart155SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart155
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move39615 : moveTest 39615 = true := by kernel_check_true
private theorem target39615 : target (flat 39615) = 12473 := of_decide_eq_true (by kernel_check_true)

private theorem move39616 : moveTest 39616 = true := by kernel_check_true
private theorem target39616 : target (flat 39616) = 12486 := of_decide_eq_true (by kernel_check_true)

private theorem move39617 : moveTest 39617 = true := by kernel_check_true
private theorem target39617 : target (flat 39617) = 12484 := of_decide_eq_true (by kernel_check_true)

private theorem move39618 : moveTest 39618 = true := by kernel_check_true
private theorem target39618 : target (flat 39618) = 12473 := of_decide_eq_true (by kernel_check_true)

private theorem move39619 : moveTest 39619 = true := by kernel_check_true
private theorem target39619 : target (flat 39619) = 12486 := of_decide_eq_true (by kernel_check_true)

private theorem move39620 : moveTest 39620 = true := by kernel_check_true
private theorem target39620 : target (flat 39620) = 12485 := of_decide_eq_true (by kernel_check_true)

private theorem move39621 : moveTest 39621 = true := by kernel_check_true
private theorem target39621 : target (flat 39621) = 12482 := of_decide_eq_true (by kernel_check_true)

private theorem move39622 : moveTest 39622 = true := by kernel_check_true
private theorem target39622 : target (flat 39622) = 12482 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 39615 ≤ a) (hi : a < 39623) :
    CheckedAddress a := by
  have choice : a = 39615 ∨ a = 39616 ∨ a = 39617 ∨ a = 39618 ∨ a = 39619 ∨ a = 39620 ∨ a = 39621 ∨ a = 39622 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target39615]
    exact ⟨move39615, price12473⟩
  · unfold CheckedAddress
    rw [target39616]
    exact ⟨move39616, price12486⟩
  · unfold CheckedAddress
    rw [target39617]
    exact ⟨move39617, price12484⟩
  · unfold CheckedAddress
    rw [target39618]
    exact ⟨move39618, price12473⟩
  · unfold CheckedAddress
    rw [target39619]
    exact ⟨move39619, price12486⟩
  · unfold CheckedAddress
    rw [target39620]
    exact ⟨move39620, price12485⟩
  · unfold CheckedAddress
    rw [target39621]
    exact ⟨move39621, price12482⟩
  · unfold CheckedAddress
    rw [target39622]
    exact ⟨move39622, price12482⟩

end Levine.RankThreeLowCharts.Chart155
