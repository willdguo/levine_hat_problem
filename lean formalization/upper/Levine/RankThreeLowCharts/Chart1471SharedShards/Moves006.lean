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

private theorem move114667 : moveTest 114667 = true := by kernel_check_true
private theorem target114667 : target (flat 114667) = 50111 := of_decide_eq_true (by kernel_check_true)

private theorem move114668 : moveTest 114668 = true := by kernel_check_true
private theorem target114668 : target (flat 114668) = 50110 := of_decide_eq_true (by kernel_check_true)

private theorem move114669 : moveTest 114669 = true := by kernel_check_true
private theorem target114669 : target (flat 114669) = 50111 := of_decide_eq_true (by kernel_check_true)

private theorem move114670 : moveTest 114670 = true := by kernel_check_true
private theorem target114670 : target (flat 114670) = 50110 := of_decide_eq_true (by kernel_check_true)

private theorem move114671 : moveTest 114671 = true := by kernel_check_true
private theorem target114671 : target (flat 114671) = 50124 := of_decide_eq_true (by kernel_check_true)

private theorem move114672 : moveTest 114672 = true := by kernel_check_true
private theorem target114672 : target (flat 114672) = 50123 := of_decide_eq_true (by kernel_check_true)

private theorem move114673 : moveTest 114673 = true := by kernel_check_true
private theorem target114673 : target (flat 114673) = 50126 := of_decide_eq_true (by kernel_check_true)

private theorem move114674 : moveTest 114674 = true := by kernel_check_true
private theorem target114674 : target (flat 114674) = 50125 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 114667 ≤ a) (hi : a < 114675) :
    CheckedAddress a := by
  have choice : a = 114667 ∨ a = 114668 ∨ a = 114669 ∨ a = 114670 ∨ a = 114671 ∨ a = 114672 ∨ a = 114673 ∨ a = 114674 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114667]
    exact ⟨move114667, price50111⟩
  · unfold CheckedAddress
    rw [target114668]
    exact ⟨move114668, price50110⟩
  · unfold CheckedAddress
    rw [target114669]
    exact ⟨move114669, price50111⟩
  · unfold CheckedAddress
    rw [target114670]
    exact ⟨move114670, price50110⟩
  · unfold CheckedAddress
    rw [target114671]
    exact ⟨move114671, price50124⟩
  · unfold CheckedAddress
    rw [target114672]
    exact ⟨move114672, price50123⟩
  · unfold CheckedAddress
    rw [target114673]
    exact ⟨move114673, price50126⟩
  · unfold CheckedAddress
    rw [target114674]
    exact ⟨move114674, price50125⟩

end Levine.RankThreeLowCharts.Chart1471
