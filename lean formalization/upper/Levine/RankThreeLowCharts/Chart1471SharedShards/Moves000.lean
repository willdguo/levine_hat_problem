import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114619 : moveTest 114619 = true := by kernel_check_true
private theorem target114619 : target (flat 114619) = 50112 := of_decide_eq_true (by kernel_check_true)

private theorem move114620 : moveTest 114620 = true := by kernel_check_true
private theorem target114620 : target (flat 114620) = 50112 := of_decide_eq_true (by kernel_check_true)

private theorem move114621 : moveTest 114621 = true := by kernel_check_true
private theorem target114621 : target (flat 114621) = 50120 := of_decide_eq_true (by kernel_check_true)

private theorem move114622 : moveTest 114622 = true := by kernel_check_true
private theorem target114622 : target (flat 114622) = 50116 := of_decide_eq_true (by kernel_check_true)

private theorem move114623 : moveTest 114623 = true := by kernel_check_true
private theorem target114623 : target (flat 114623) = 50118 := of_decide_eq_true (by kernel_check_true)

private theorem move114624 : moveTest 114624 = true := by kernel_check_true
private theorem target114624 : target (flat 114624) = 50122 := of_decide_eq_true (by kernel_check_true)

private theorem move114625 : moveTest 114625 = true := by kernel_check_true
private theorem target114625 : target (flat 114625) = 50105 := of_decide_eq_true (by kernel_check_true)

private theorem move114626 : moveTest 114626 = true := by kernel_check_true
private theorem target114626 : target (flat 114626) = 50107 := of_decide_eq_true (by kernel_check_true)


theorem moves0 (a : ℕ) (lo : 114619 ≤ a) (hi : a < 114627) :
    CheckedAddress a := by
  have choice : a = 114619 ∨ a = 114620 ∨ a = 114621 ∨ a = 114622 ∨ a = 114623 ∨ a = 114624 ∨ a = 114625 ∨ a = 114626 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114619]
    exact ⟨move114619, price50112⟩
  · unfold CheckedAddress
    rw [target114620]
    exact ⟨move114620, price50112⟩
  · unfold CheckedAddress
    rw [target114621]
    exact ⟨move114621, price50120⟩
  · unfold CheckedAddress
    rw [target114622]
    exact ⟨move114622, price50116⟩
  · unfold CheckedAddress
    rw [target114623]
    exact ⟨move114623, price50118⟩
  · unfold CheckedAddress
    rw [target114624]
    exact ⟨move114624, price50122⟩
  · unfold CheckedAddress
    rw [target114625]
    exact ⟨move114625, price50105⟩
  · unfold CheckedAddress
    rw [target114626]
    exact ⟨move114626, price50107⟩

end Levine.RankThreeLowCharts.Chart1471
