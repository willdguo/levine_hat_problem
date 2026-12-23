import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115229 : moveTest 115229 = true := by kernel_check_true
private theorem target115229 : target (flat 115229) = 50273 := of_decide_eq_true (by kernel_check_true)

private theorem move115230 : moveTest 115230 = true := by kernel_check_true
private theorem target115230 : target (flat 115230) = 50276 := of_decide_eq_true (by kernel_check_true)

private theorem move115231 : moveTest 115231 = true := by kernel_check_true
private theorem target115231 : target (flat 115231) = 50272 := of_decide_eq_true (by kernel_check_true)

private theorem move115232 : moveTest 115232 = true := by kernel_check_true
private theorem target115232 : target (flat 115232) = 50272 := of_decide_eq_true (by kernel_check_true)

private theorem move115233 : moveTest 115233 = true := by kernel_check_true
private theorem target115233 : target (flat 115233) = 50257 := of_decide_eq_true (by kernel_check_true)

private theorem move115234 : moveTest 115234 = true := by kernel_check_true
private theorem target115234 : target (flat 115234) = 50257 := of_decide_eq_true (by kernel_check_true)

private theorem move115235 : moveTest 115235 = true := by kernel_check_true
private theorem target115235 : target (flat 115235) = 50258 := of_decide_eq_true (by kernel_check_true)

private theorem move115236 : moveTest 115236 = true := by kernel_check_true
private theorem target115236 : target (flat 115236) = 50258 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 115229 ≤ a) (hi : a < 115237) :
    CheckedAddress a := by
  have choice : a = 115229 ∨ a = 115230 ∨ a = 115231 ∨ a = 115232 ∨ a = 115233 ∨ a = 115234 ∨ a = 115235 ∨ a = 115236 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115229]
    exact ⟨move115229, price50273⟩
  · unfold CheckedAddress
    rw [target115230]
    exact ⟨move115230, price50276⟩
  · unfold CheckedAddress
    rw [target115231]
    exact ⟨move115231, price50272⟩
  · unfold CheckedAddress
    rw [target115232]
    exact ⟨move115232, price50272⟩
  · unfold CheckedAddress
    rw [target115233]
    exact ⟨move115233, price50257⟩
  · unfold CheckedAddress
    rw [target115234]
    exact ⟨move115234, price50257⟩
  · unfold CheckedAddress
    rw [target115235]
    exact ⟨move115235, price50258⟩
  · unfold CheckedAddress
    rw [target115236]
    exact ⟨move115236, price50258⟩

end Levine.RankThreeLowCharts.Chart1479
