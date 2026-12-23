import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115285 : moveTest 115285 = true := by kernel_check_true
private theorem target115285 : target (flat 115285) = 50291 := of_decide_eq_true (by kernel_check_true)

private theorem move115286 : moveTest 115286 = true := by kernel_check_true
private theorem target115286 : target (flat 115286) = 50292 := of_decide_eq_true (by kernel_check_true)

private theorem move115287 : moveTest 115287 = true := by kernel_check_true
private theorem target115287 : target (flat 115287) = 50294 := of_decide_eq_true (by kernel_check_true)

private theorem move115288 : moveTest 115288 = true := by kernel_check_true
private theorem target115288 : target (flat 115288) = 50294 := of_decide_eq_true (by kernel_check_true)

private theorem move115289 : moveTest 115289 = true := by kernel_check_true
private theorem target115289 : target (flat 115289) = 50289 := of_decide_eq_true (by kernel_check_true)

private theorem move115290 : moveTest 115290 = true := by kernel_check_true
private theorem target115290 : target (flat 115290) = 50289 := of_decide_eq_true (by kernel_check_true)

private theorem move115291 : moveTest 115291 = true := by kernel_check_true
private theorem target115291 : target (flat 115291) = 50288 := of_decide_eq_true (by kernel_check_true)

private theorem move115292 : moveTest 115292 = true := by kernel_check_true
private theorem target115292 : target (flat 115292) = 50264 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 115285 ≤ a) (hi : a < 115293) :
    CheckedAddress a := by
  have choice : a = 115285 ∨ a = 115286 ∨ a = 115287 ∨ a = 115288 ∨ a = 115289 ∨ a = 115290 ∨ a = 115291 ∨ a = 115292 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115285]
    exact ⟨move115285, price50291⟩
  · unfold CheckedAddress
    rw [target115286]
    exact ⟨move115286, price50292⟩
  · unfold CheckedAddress
    rw [target115287]
    exact ⟨move115287, price50294⟩
  · unfold CheckedAddress
    rw [target115288]
    exact ⟨move115288, price50294⟩
  · unfold CheckedAddress
    rw [target115289]
    exact ⟨move115289, price50289⟩
  · unfold CheckedAddress
    rw [target115290]
    exact ⟨move115290, price50289⟩
  · unfold CheckedAddress
    rw [target115291]
    exact ⟨move115291, price50288⟩
  · unfold CheckedAddress
    rw [target115292]
    exact ⟨move115292, price50264⟩

end Levine.RankThreeLowCharts.Chart1479
