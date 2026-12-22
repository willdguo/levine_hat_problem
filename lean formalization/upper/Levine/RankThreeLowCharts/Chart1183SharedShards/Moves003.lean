import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110328 : moveTest 110328 = true := by kernel_check_true
private theorem target110328 : target (flat 110328) = 46715 := of_decide_eq_true (by kernel_check_true)

private theorem move110329 : moveTest 110329 = true := by kernel_check_true
private theorem target110329 : target (flat 110329) = 46715 := of_decide_eq_true (by kernel_check_true)

private theorem move110330 : moveTest 110330 = true := by kernel_check_true
private theorem target110330 : target (flat 110330) = 46712 := of_decide_eq_true (by kernel_check_true)

private theorem move110331 : moveTest 110331 = true := by kernel_check_true
private theorem target110331 : target (flat 110331) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110332 : moveTest 110332 = true := by kernel_check_true
private theorem target110332 : target (flat 110332) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110333 : moveTest 110333 = true := by kernel_check_true
private theorem target110333 : target (flat 110333) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110334 : moveTest 110334 = true := by kernel_check_true
private theorem target110334 : target (flat 110334) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110335 : moveTest 110335 = true := by kernel_check_true
private theorem target110335 : target (flat 110335) = 46715 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 110328 ≤ a) (hi : a < 110336) :
    CheckedAddress a := by
  have choice : a = 110328 ∨ a = 110329 ∨ a = 110330 ∨ a = 110331 ∨ a = 110332 ∨ a = 110333 ∨ a = 110334 ∨ a = 110335 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110328]
    exact ⟨move110328, price46715⟩
  · unfold CheckedAddress
    rw [target110329]
    exact ⟨move110329, price46715⟩
  · unfold CheckedAddress
    rw [target110330]
    exact ⟨move110330, price46712⟩
  · unfold CheckedAddress
    rw [target110331]
    exact ⟨move110331, price46713⟩
  · unfold CheckedAddress
    rw [target110332]
    exact ⟨move110332, price46713⟩
  · unfold CheckedAddress
    rw [target110333]
    exact ⟨move110333, price46714⟩
  · unfold CheckedAddress
    rw [target110334]
    exact ⟨move110334, price46714⟩
  · unfold CheckedAddress
    rw [target110335]
    exact ⟨move110335, price46715⟩

end Levine.RankThreeLowCharts.Chart1183
