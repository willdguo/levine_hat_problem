import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115213 : moveTest 115213 = true := by kernel_check_true
private theorem target115213 : target (flat 115213) = 50276 := of_decide_eq_true (by kernel_check_true)

private theorem move115214 : moveTest 115214 = true := by kernel_check_true
private theorem target115214 : target (flat 115214) = 50273 := of_decide_eq_true (by kernel_check_true)

private theorem move115215 : moveTest 115215 = true := by kernel_check_true
private theorem target115215 : target (flat 115215) = 50276 := of_decide_eq_true (by kernel_check_true)

private theorem move115216 : moveTest 115216 = true := by kernel_check_true
private theorem target115216 : target (flat 115216) = 50273 := of_decide_eq_true (by kernel_check_true)

private theorem move115217 : moveTest 115217 = true := by kernel_check_true
private theorem target115217 : target (flat 115217) = 50258 := of_decide_eq_true (by kernel_check_true)

private theorem move115218 : moveTest 115218 = true := by kernel_check_true
private theorem target115218 : target (flat 115218) = 50258 := of_decide_eq_true (by kernel_check_true)

private theorem move115219 : moveTest 115219 = true := by kernel_check_true
private theorem target115219 : target (flat 115219) = 50257 := of_decide_eq_true (by kernel_check_true)

private theorem move115220 : moveTest 115220 = true := by kernel_check_true
private theorem target115220 : target (flat 115220) = 50257 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 115213 ≤ a) (hi : a < 115221) :
    CheckedAddress a := by
  have choice : a = 115213 ∨ a = 115214 ∨ a = 115215 ∨ a = 115216 ∨ a = 115217 ∨ a = 115218 ∨ a = 115219 ∨ a = 115220 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115213]
    exact ⟨move115213, price50276⟩
  · unfold CheckedAddress
    rw [target115214]
    exact ⟨move115214, price50273⟩
  · unfold CheckedAddress
    rw [target115215]
    exact ⟨move115215, price50276⟩
  · unfold CheckedAddress
    rw [target115216]
    exact ⟨move115216, price50273⟩
  · unfold CheckedAddress
    rw [target115217]
    exact ⟨move115217, price50258⟩
  · unfold CheckedAddress
    rw [target115218]
    exact ⟨move115218, price50258⟩
  · unfold CheckedAddress
    rw [target115219]
    exact ⟨move115219, price50257⟩
  · unfold CheckedAddress
    rw [target115220]
    exact ⟨move115220, price50257⟩

end Levine.RankThreeLowCharts.Chart1479
