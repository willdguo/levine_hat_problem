import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices003

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115983 : moveTest 115983 = true := by kernel_check_true
private theorem target115983 : target (flat 115983) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115984 : moveTest 115984 = true := by kernel_check_true
private theorem target115984 : target (flat 115984) = 50486 := of_decide_eq_true (by kernel_check_true)

private theorem move115985 : moveTest 115985 = true := by kernel_check_true
private theorem target115985 : target (flat 115985) = 50488 := of_decide_eq_true (by kernel_check_true)

private theorem move115986 : moveTest 115986 = true := by kernel_check_true
private theorem target115986 : target (flat 115986) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115987 : moveTest 115987 = true := by kernel_check_true
private theorem target115987 : target (flat 115987) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115988 : moveTest 115988 = true := by kernel_check_true
private theorem target115988 : target (flat 115988) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115989 : moveTest 115989 = true := by kernel_check_true
private theorem target115989 : target (flat 115989) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115990 : moveTest 115990 = true := by kernel_check_true
private theorem target115990 : target (flat 115990) = 50483 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 115983 ≤ a) (hi : a < 115991) :
    CheckedAddress a := by
  have choice : a = 115983 ∨ a = 115984 ∨ a = 115985 ∨ a = 115986 ∨ a = 115987 ∨ a = 115988 ∨ a = 115989 ∨ a = 115990 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115983]
    exact ⟨move115983, price50488⟩
  · unfold CheckedAddress
    rw [target115984]
    exact ⟨move115984, price50486⟩
  · unfold CheckedAddress
    rw [target115985]
    exact ⟨move115985, price50488⟩
  · unfold CheckedAddress
    rw [target115986]
    exact ⟨move115986, price50483⟩
  · unfold CheckedAddress
    rw [target115987]
    exact ⟨move115987, price50483⟩
  · unfold CheckedAddress
    rw [target115988]
    exact ⟨move115988, price50483⟩
  · unfold CheckedAddress
    rw [target115989]
    exact ⟨move115989, price50483⟩
  · unfold CheckedAddress
    rw [target115990]
    exact ⟨move115990, price50483⟩

end Levine.RankThreeLowCharts.Chart1520
