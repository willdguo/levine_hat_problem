import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114723 : moveTest 114723 = true := by kernel_check_true
private theorem target114723 : target (flat 114723) = 50111 := of_decide_eq_true (by kernel_check_true)

private theorem move114724 : moveTest 114724 = true := by kernel_check_true
private theorem target114724 : target (flat 114724) = 50110 := of_decide_eq_true (by kernel_check_true)

private theorem move114725 : moveTest 114725 = true := by kernel_check_true
private theorem target114725 : target (flat 114725) = 50111 := of_decide_eq_true (by kernel_check_true)

private theorem move114726 : moveTest 114726 = true := by kernel_check_true
private theorem target114726 : target (flat 114726) = 50110 := of_decide_eq_true (by kernel_check_true)

private theorem move114727 : moveTest 114727 = true := by kernel_check_true
private theorem target114727 : target (flat 114727) = 50124 := of_decide_eq_true (by kernel_check_true)

private theorem move114728 : moveTest 114728 = true := by kernel_check_true
private theorem target114728 : target (flat 114728) = 50123 := of_decide_eq_true (by kernel_check_true)

private theorem move114729 : moveTest 114729 = true := by kernel_check_true
private theorem target114729 : target (flat 114729) = 50126 := of_decide_eq_true (by kernel_check_true)

private theorem move114730 : moveTest 114730 = true := by kernel_check_true
private theorem target114730 : target (flat 114730) = 50125 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 114723 ≤ a) (hi : a < 114731) :
    CheckedAddress a := by
  have choice : a = 114723 ∨ a = 114724 ∨ a = 114725 ∨ a = 114726 ∨ a = 114727 ∨ a = 114728 ∨ a = 114729 ∨ a = 114730 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114723]
    exact ⟨move114723, price50111⟩
  · unfold CheckedAddress
    rw [target114724]
    exact ⟨move114724, price50110⟩
  · unfold CheckedAddress
    rw [target114725]
    exact ⟨move114725, price50111⟩
  · unfold CheckedAddress
    rw [target114726]
    exact ⟨move114726, price50110⟩
  · unfold CheckedAddress
    rw [target114727]
    exact ⟨move114727, price50124⟩
  · unfold CheckedAddress
    rw [target114728]
    exact ⟨move114728, price50123⟩
  · unfold CheckedAddress
    rw [target114729]
    exact ⟨move114729, price50126⟩
  · unfold CheckedAddress
    rw [target114730]
    exact ⟨move114730, price50125⟩

end Levine.RankThreeLowCharts.Chart1471
