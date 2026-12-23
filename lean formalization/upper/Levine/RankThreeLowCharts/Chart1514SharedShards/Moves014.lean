import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115707 : moveTest 115707 = true := by kernel_check_true
private theorem target115707 : target (flat 115707) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115708 : moveTest 115708 = true := by kernel_check_true
private theorem target115708 : target (flat 115708) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115709 : moveTest 115709 = true := by kernel_check_true
private theorem target115709 : target (flat 115709) = 50460 := of_decide_eq_true (by kernel_check_true)

private theorem move115710 : moveTest 115710 = true := by kernel_check_true
private theorem target115710 : target (flat 115710) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115711 : moveTest 115711 = true := by kernel_check_true
private theorem target115711 : target (flat 115711) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115712 : moveTest 115712 = true := by kernel_check_true
private theorem target115712 : target (flat 115712) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115713 : moveTest 115713 = true := by kernel_check_true
private theorem target115713 : target (flat 115713) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115714 : moveTest 115714 = true := by kernel_check_true
private theorem target115714 : target (flat 115714) = 50460 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 115707 ≤ a) (hi : a < 115715) :
    CheckedAddress a := by
  have choice : a = 115707 ∨ a = 115708 ∨ a = 115709 ∨ a = 115710 ∨ a = 115711 ∨ a = 115712 ∨ a = 115713 ∨ a = 115714 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115707]
    exact ⟨move115707, price50475⟩
  · unfold CheckedAddress
    rw [target115708]
    exact ⟨move115708, price50474⟩
  · unfold CheckedAddress
    rw [target115709]
    exact ⟨move115709, price50460⟩
  · unfold CheckedAddress
    rw [target115710]
    exact ⟨move115710, price50474⟩
  · unfold CheckedAddress
    rw [target115711]
    exact ⟨move115711, price50475⟩
  · unfold CheckedAddress
    rw [target115712]
    exact ⟨move115712, price50475⟩
  · unfold CheckedAddress
    rw [target115713]
    exact ⟨move115713, price50474⟩
  · unfold CheckedAddress
    rw [target115714]
    exact ⟨move115714, price50460⟩

end Levine.RankThreeLowCharts.Chart1514
