import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115723 : moveTest 115723 = true := by kernel_check_true
private theorem target115723 : target (flat 115723) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115724 : moveTest 115724 = true := by kernel_check_true
private theorem target115724 : target (flat 115724) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115725 : moveTest 115725 = true := by kernel_check_true
private theorem target115725 : target (flat 115725) = 50456 := of_decide_eq_true (by kernel_check_true)

private theorem move115726 : moveTest 115726 = true := by kernel_check_true
private theorem target115726 : target (flat 115726) = 50457 := of_decide_eq_true (by kernel_check_true)

private theorem move115727 : moveTest 115727 = true := by kernel_check_true
private theorem target115727 : target (flat 115727) = 50460 := of_decide_eq_true (by kernel_check_true)

private theorem move115728 : moveTest 115728 = true := by kernel_check_true
private theorem target115728 : target (flat 115728) = 50475 := of_decide_eq_true (by kernel_check_true)

private theorem move115729 : moveTest 115729 = true := by kernel_check_true
private theorem target115729 : target (flat 115729) = 50474 := of_decide_eq_true (by kernel_check_true)

private theorem move115730 : moveTest 115730 = true := by kernel_check_true
private theorem target115730 : target (flat 115730) = 50474 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 115723 ≤ a) (hi : a < 115731) :
    CheckedAddress a := by
  have choice : a = 115723 ∨ a = 115724 ∨ a = 115725 ∨ a = 115726 ∨ a = 115727 ∨ a = 115728 ∨ a = 115729 ∨ a = 115730 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115723]
    exact ⟨move115723, price50475⟩
  · unfold CheckedAddress
    rw [target115724]
    exact ⟨move115724, price50474⟩
  · unfold CheckedAddress
    rw [target115725]
    exact ⟨move115725, price50456⟩
  · unfold CheckedAddress
    rw [target115726]
    exact ⟨move115726, price50457⟩
  · unfold CheckedAddress
    rw [target115727]
    exact ⟨move115727, price50460⟩
  · unfold CheckedAddress
    rw [target115728]
    exact ⟨move115728, price50475⟩
  · unfold CheckedAddress
    rw [target115729]
    exact ⟨move115729, price50474⟩
  · unfold CheckedAddress
    rw [target115730]
    exact ⟨move115730, price50474⟩

end Levine.RankThreeLowCharts.Chart1514
