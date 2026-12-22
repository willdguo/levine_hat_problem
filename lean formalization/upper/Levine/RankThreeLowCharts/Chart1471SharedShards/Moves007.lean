import Levine.RankThreeLowCharts.Chart1471SharedShards.Input
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1471SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1471
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114675 : moveTest 114675 = true := by kernel_check_true
private theorem target114675 : target (flat 114675) = 50112 := of_decide_eq_true (by kernel_check_true)

private theorem move114676 : moveTest 114676 = true := by kernel_check_true
private theorem target114676 : target (flat 114676) = 50112 := of_decide_eq_true (by kernel_check_true)

private theorem move114677 : moveTest 114677 = true := by kernel_check_true
private theorem target114677 : target (flat 114677) = 50119 := of_decide_eq_true (by kernel_check_true)

private theorem move114678 : moveTest 114678 = true := by kernel_check_true
private theorem target114678 : target (flat 114678) = 50121 := of_decide_eq_true (by kernel_check_true)

private theorem move114679 : moveTest 114679 = true := by kernel_check_true
private theorem target114679 : target (flat 114679) = 50117 := of_decide_eq_true (by kernel_check_true)

private theorem move114680 : moveTest 114680 = true := by kernel_check_true
private theorem target114680 : target (flat 114680) = 50115 := of_decide_eq_true (by kernel_check_true)

private theorem move114681 : moveTest 114681 = true := by kernel_check_true
private theorem target114681 : target (flat 114681) = 50108 := of_decide_eq_true (by kernel_check_true)

private theorem move114682 : moveTest 114682 = true := by kernel_check_true
private theorem target114682 : target (flat 114682) = 50109 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 114675 ≤ a) (hi : a < 114683) :
    CheckedAddress a := by
  have choice : a = 114675 ∨ a = 114676 ∨ a = 114677 ∨ a = 114678 ∨ a = 114679 ∨ a = 114680 ∨ a = 114681 ∨ a = 114682 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114675]
    exact ⟨move114675, price50112⟩
  · unfold CheckedAddress
    rw [target114676]
    exact ⟨move114676, price50112⟩
  · unfold CheckedAddress
    rw [target114677]
    exact ⟨move114677, price50119⟩
  · unfold CheckedAddress
    rw [target114678]
    exact ⟨move114678, price50121⟩
  · unfold CheckedAddress
    rw [target114679]
    exact ⟨move114679, price50117⟩
  · unfold CheckedAddress
    rw [target114680]
    exact ⟨move114680, price50115⟩
  · unfold CheckedAddress
    rw [target114681]
    exact ⟨move114681, price50108⟩
  · unfold CheckedAddress
    rw [target114682]
    exact ⟨move114682, price50109⟩

end Levine.RankThreeLowCharts.Chart1471
