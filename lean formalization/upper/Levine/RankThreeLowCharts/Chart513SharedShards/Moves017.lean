import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80616 : moveTest 80616 = true := by kernel_check_true
private theorem target80616 : target (flat 80616) = 30826 := of_decide_eq_true (by kernel_check_true)

private theorem move80617 : moveTest 80617 = true := by kernel_check_true
private theorem target80617 : target (flat 80617) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80618 : moveTest 80618 = true := by kernel_check_true
private theorem target80618 : target (flat 80618) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80619 : moveTest 80619 = true := by kernel_check_true
private theorem target80619 : target (flat 80619) = 30820 := of_decide_eq_true (by kernel_check_true)

private theorem move80620 : moveTest 80620 = true := by kernel_check_true
private theorem target80620 : target (flat 80620) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80621 : moveTest 80621 = true := by kernel_check_true
private theorem target80621 : target (flat 80621) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80622 : moveTest 80622 = true := by kernel_check_true
private theorem target80622 : target (flat 80622) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80623 : moveTest 80623 = true := by kernel_check_true
private theorem target80623 : target (flat 80623) = 30828 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 80616 ≤ a) (hi : a < 80624) :
    CheckedAddress a := by
  have choice : a = 80616 ∨ a = 80617 ∨ a = 80618 ∨ a = 80619 ∨ a = 80620 ∨ a = 80621 ∨ a = 80622 ∨ a = 80623 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80616]
    exact ⟨move80616, price30826⟩
  · unfold CheckedAddress
    rw [target80617]
    exact ⟨move80617, price30822⟩
  · unfold CheckedAddress
    rw [target80618]
    exact ⟨move80618, price30827⟩
  · unfold CheckedAddress
    rw [target80619]
    exact ⟨move80619, price30820⟩
  · unfold CheckedAddress
    rw [target80620]
    exact ⟨move80620, price30824⟩
  · unfold CheckedAddress
    rw [target80621]
    exact ⟨move80621, price30829⟩
  · unfold CheckedAddress
    rw [target80622]
    exact ⟨move80622, price30830⟩
  · unfold CheckedAddress
    rw [target80623]
    exact ⟨move80623, price30828⟩

end Levine.RankThreeLowCharts.Chart513
