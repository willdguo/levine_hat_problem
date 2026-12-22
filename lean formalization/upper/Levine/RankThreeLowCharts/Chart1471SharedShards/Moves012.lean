import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114715 : moveTest 114715 = true := by kernel_check_true
private theorem target114715 : target (flat 114715) = 50118 := of_decide_eq_true (by kernel_check_true)

private theorem move114716 : moveTest 114716 = true := by kernel_check_true
private theorem target114716 : target (flat 114716) = 50122 := of_decide_eq_true (by kernel_check_true)

private theorem move114717 : moveTest 114717 = true := by kernel_check_true
private theorem target114717 : target (flat 114717) = 50124 := of_decide_eq_true (by kernel_check_true)

private theorem move114718 : moveTest 114718 = true := by kernel_check_true
private theorem target114718 : target (flat 114718) = 50123 := of_decide_eq_true (by kernel_check_true)

private theorem move114719 : moveTest 114719 = true := by kernel_check_true
private theorem target114719 : target (flat 114719) = 50125 := of_decide_eq_true (by kernel_check_true)

private theorem move114720 : moveTest 114720 = true := by kernel_check_true
private theorem target114720 : target (flat 114720) = 50126 := of_decide_eq_true (by kernel_check_true)

private theorem move114721 : moveTest 114721 = true := by kernel_check_true
private theorem target114721 : target (flat 114721) = 50096 := of_decide_eq_true (by kernel_check_true)

private theorem move114722 : moveTest 114722 = true := by kernel_check_true
private theorem target114722 : target (flat 114722) = 50098 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 114715 ≤ a) (hi : a < 114723) :
    CheckedAddress a := by
  have choice : a = 114715 ∨ a = 114716 ∨ a = 114717 ∨ a = 114718 ∨ a = 114719 ∨ a = 114720 ∨ a = 114721 ∨ a = 114722 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114715]
    exact ⟨move114715, price50118⟩
  · unfold CheckedAddress
    rw [target114716]
    exact ⟨move114716, price50122⟩
  · unfold CheckedAddress
    rw [target114717]
    exact ⟨move114717, price50124⟩
  · unfold CheckedAddress
    rw [target114718]
    exact ⟨move114718, price50123⟩
  · unfold CheckedAddress
    rw [target114719]
    exact ⟨move114719, price50125⟩
  · unfold CheckedAddress
    rw [target114720]
    exact ⟨move114720, price50126⟩
  · unfold CheckedAddress
    rw [target114721]
    exact ⟨move114721, price50096⟩
  · unfold CheckedAddress
    rw [target114722]
    exact ⟨move114722, price50098⟩

end Levine.RankThreeLowCharts.Chart1471
