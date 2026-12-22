import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114659 : moveTest 114659 = true := by kernel_check_true
private theorem target114659 : target (flat 114659) = 50117 := of_decide_eq_true (by kernel_check_true)

private theorem move114660 : moveTest 114660 = true := by kernel_check_true
private theorem target114660 : target (flat 114660) = 50115 := of_decide_eq_true (by kernel_check_true)

private theorem move114661 : moveTest 114661 = true := by kernel_check_true
private theorem target114661 : target (flat 114661) = 50124 := of_decide_eq_true (by kernel_check_true)

private theorem move114662 : moveTest 114662 = true := by kernel_check_true
private theorem target114662 : target (flat 114662) = 50123 := of_decide_eq_true (by kernel_check_true)

private theorem move114663 : moveTest 114663 = true := by kernel_check_true
private theorem target114663 : target (flat 114663) = 50125 := of_decide_eq_true (by kernel_check_true)

private theorem move114664 : moveTest 114664 = true := by kernel_check_true
private theorem target114664 : target (flat 114664) = 50126 := of_decide_eq_true (by kernel_check_true)

private theorem move114665 : moveTest 114665 = true := by kernel_check_true
private theorem target114665 : target (flat 114665) = 50098 := of_decide_eq_true (by kernel_check_true)

private theorem move114666 : moveTest 114666 = true := by kernel_check_true
private theorem target114666 : target (flat 114666) = 50096 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 114659 ≤ a) (hi : a < 114667) :
    CheckedAddress a := by
  have choice : a = 114659 ∨ a = 114660 ∨ a = 114661 ∨ a = 114662 ∨ a = 114663 ∨ a = 114664 ∨ a = 114665 ∨ a = 114666 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114659]
    exact ⟨move114659, price50117⟩
  · unfold CheckedAddress
    rw [target114660]
    exact ⟨move114660, price50115⟩
  · unfold CheckedAddress
    rw [target114661]
    exact ⟨move114661, price50124⟩
  · unfold CheckedAddress
    rw [target114662]
    exact ⟨move114662, price50123⟩
  · unfold CheckedAddress
    rw [target114663]
    exact ⟨move114663, price50125⟩
  · unfold CheckedAddress
    rw [target114664]
    exact ⟨move114664, price50126⟩
  · unfold CheckedAddress
    rw [target114665]
    exact ⟨move114665, price50098⟩
  · unfold CheckedAddress
    rw [target114666]
    exact ⟨move114666, price50096⟩

end Levine.RankThreeLowCharts.Chart1471
