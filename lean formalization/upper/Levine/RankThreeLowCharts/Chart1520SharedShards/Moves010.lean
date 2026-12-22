import Levine.RankThreeLowCharts.Chart1520SharedShards.Input
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1520SharedShards.Prices002

namespace Levine.RankThreeLowCharts.Chart1520
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115943 : moveTest 115943 = true := by kernel_check_true
private theorem target115943 : target (flat 115943) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move115944 : moveTest 115944 = true := by kernel_check_true
private theorem target115944 : target (flat 115944) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115945 : moveTest 115945 = true := by kernel_check_true
private theorem target115945 : target (flat 115945) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115946 : moveTest 115946 = true := by kernel_check_true
private theorem target115946 : target (flat 115946) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move115947 : moveTest 115947 = true := by kernel_check_true
private theorem target115947 : target (flat 115947) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move115948 : moveTest 115948 = true := by kernel_check_true
private theorem target115948 : target (flat 115948) = 50482 := of_decide_eq_true (by kernel_check_true)

private theorem move115949 : moveTest 115949 = true := by kernel_check_true
private theorem target115949 : target (flat 115949) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move115950 : moveTest 115950 = true := by kernel_check_true
private theorem target115950 : target (flat 115950) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 115943 ≤ a) (hi : a < 115951) :
    CheckedAddress a := by
  have choice : a = 115943 ∨ a = 115944 ∨ a = 115945 ∨ a = 115946 ∨ a = 115947 ∨ a = 115948 ∨ a = 115949 ∨ a = 115950 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115943]
    exact ⟨move115943, price50485⟩
  · unfold CheckedAddress
    rw [target115944]
    exact ⟨move115944, price50487⟩
  · unfold CheckedAddress
    rw [target115945]
    exact ⟨move115945, price50487⟩
  · unfold CheckedAddress
    rw [target115946]
    exact ⟨move115946, price50482⟩
  · unfold CheckedAddress
    rw [target115947]
    exact ⟨move115947, price50482⟩
  · unfold CheckedAddress
    rw [target115948]
    exact ⟨move115948, price50482⟩
  · unfold CheckedAddress
    rw [target115949]
    exact ⟨move115949, price50485⟩
  · unfold CheckedAddress
    rw [target115950]
    exact ⟨move115950, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
