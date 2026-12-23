import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115537 : moveTest 115537 = true := by kernel_check_true
private theorem target115537 : target (flat 115537) = 50433 := of_decide_eq_true (by kernel_check_true)

private theorem move115538 : moveTest 115538 = true := by kernel_check_true
private theorem target115538 : target (flat 115538) = 50400 := of_decide_eq_true (by kernel_check_true)

private theorem move115539 : moveTest 115539 = true := by kernel_check_true
private theorem target115539 : target (flat 115539) = 50430 := of_decide_eq_true (by kernel_check_true)

private theorem move115540 : moveTest 115540 = true := by kernel_check_true
private theorem target115540 : target (flat 115540) = 50428 := of_decide_eq_true (by kernel_check_true)

private theorem move115541 : moveTest 115541 = true := by kernel_check_true
private theorem target115541 : target (flat 115541) = 50423 := of_decide_eq_true (by kernel_check_true)

private theorem move115542 : moveTest 115542 = true := by kernel_check_true
private theorem target115542 : target (flat 115542) = 50423 := of_decide_eq_true (by kernel_check_true)

private theorem move115543 : moveTest 115543 = true := by kernel_check_true
private theorem target115543 : target (flat 115543) = 50420 := of_decide_eq_true (by kernel_check_true)

private theorem move115544 : moveTest 115544 = true := by kernel_check_true
private theorem target115544 : target (flat 115544) = 50420 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 115537 ≤ a) (hi : a < 115545) :
    CheckedAddress a := by
  have choice : a = 115537 ∨ a = 115538 ∨ a = 115539 ∨ a = 115540 ∨ a = 115541 ∨ a = 115542 ∨ a = 115543 ∨ a = 115544 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115537]
    exact ⟨move115537, price50433⟩
  · unfold CheckedAddress
    rw [target115538]
    exact ⟨move115538, price50400⟩
  · unfold CheckedAddress
    rw [target115539]
    exact ⟨move115539, price50430⟩
  · unfold CheckedAddress
    rw [target115540]
    exact ⟨move115540, price50428⟩
  · unfold CheckedAddress
    rw [target115541]
    exact ⟨move115541, price50423⟩
  · unfold CheckedAddress
    rw [target115542]
    exact ⟨move115542, price50423⟩
  · unfold CheckedAddress
    rw [target115543]
    exact ⟨move115543, price50420⟩
  · unfold CheckedAddress
    rw [target115544]
    exact ⟨move115544, price50420⟩

end Levine.RankThreeLowCharts.Chart1500
