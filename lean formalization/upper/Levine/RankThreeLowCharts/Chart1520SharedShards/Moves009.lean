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

private theorem move115935 : moveTest 115935 = true := by kernel_check_true
private theorem target115935 : target (flat 115935) = 50485 := of_decide_eq_true (by kernel_check_true)

private theorem move115936 : moveTest 115936 = true := by kernel_check_true
private theorem target115936 : target (flat 115936) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115937 : moveTest 115937 = true := by kernel_check_true
private theorem target115937 : target (flat 115937) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115938 : moveTest 115938 = true := by kernel_check_true
private theorem target115938 : target (flat 115938) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115939 : moveTest 115939 = true := by kernel_check_true
private theorem target115939 : target (flat 115939) = 50483 := of_decide_eq_true (by kernel_check_true)

private theorem move115940 : moveTest 115940 = true := by kernel_check_true
private theorem target115940 : target (flat 115940) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115941 : moveTest 115941 = true := by kernel_check_true
private theorem target115941 : target (flat 115941) = 50487 := of_decide_eq_true (by kernel_check_true)

private theorem move115942 : moveTest 115942 = true := by kernel_check_true
private theorem target115942 : target (flat 115942) = 50485 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 115935 ≤ a) (hi : a < 115943) :
    CheckedAddress a := by
  have choice : a = 115935 ∨ a = 115936 ∨ a = 115937 ∨ a = 115938 ∨ a = 115939 ∨ a = 115940 ∨ a = 115941 ∨ a = 115942 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115935]
    exact ⟨move115935, price50485⟩
  · unfold CheckedAddress
    rw [target115936]
    exact ⟨move115936, price50487⟩
  · unfold CheckedAddress
    rw [target115937]
    exact ⟨move115937, price50487⟩
  · unfold CheckedAddress
    rw [target115938]
    exact ⟨move115938, price50483⟩
  · unfold CheckedAddress
    rw [target115939]
    exact ⟨move115939, price50483⟩
  · unfold CheckedAddress
    rw [target115940]
    exact ⟨move115940, price50487⟩
  · unfold CheckedAddress
    rw [target115941]
    exact ⟨move115941, price50487⟩
  · unfold CheckedAddress
    rw [target115942]
    exact ⟨move115942, price50485⟩

end Levine.RankThreeLowCharts.Chart1520
