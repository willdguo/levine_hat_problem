import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110320 : moveTest 110320 = true := by kernel_check_true
private theorem target110320 : target (flat 110320) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110321 : moveTest 110321 = true := by kernel_check_true
private theorem target110321 : target (flat 110321) = 46712 := of_decide_eq_true (by kernel_check_true)

private theorem move110322 : moveTest 110322 = true := by kernel_check_true
private theorem target110322 : target (flat 110322) = 46715 := of_decide_eq_true (by kernel_check_true)

private theorem move110323 : moveTest 110323 = true := by kernel_check_true
private theorem target110323 : target (flat 110323) = 46715 := of_decide_eq_true (by kernel_check_true)

private theorem move110324 : moveTest 110324 = true := by kernel_check_true
private theorem target110324 : target (flat 110324) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110325 : moveTest 110325 = true := by kernel_check_true
private theorem target110325 : target (flat 110325) = 46713 := of_decide_eq_true (by kernel_check_true)

private theorem move110326 : moveTest 110326 = true := by kernel_check_true
private theorem target110326 : target (flat 110326) = 46714 := of_decide_eq_true (by kernel_check_true)

private theorem move110327 : moveTest 110327 = true := by kernel_check_true
private theorem target110327 : target (flat 110327) = 46714 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 110320 ≤ a) (hi : a < 110328) :
    CheckedAddress a := by
  have choice : a = 110320 ∨ a = 110321 ∨ a = 110322 ∨ a = 110323 ∨ a = 110324 ∨ a = 110325 ∨ a = 110326 ∨ a = 110327 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110320]
    exact ⟨move110320, price46714⟩
  · unfold CheckedAddress
    rw [target110321]
    exact ⟨move110321, price46712⟩
  · unfold CheckedAddress
    rw [target110322]
    exact ⟨move110322, price46715⟩
  · unfold CheckedAddress
    rw [target110323]
    exact ⟨move110323, price46715⟩
  · unfold CheckedAddress
    rw [target110324]
    exact ⟨move110324, price46713⟩
  · unfold CheckedAddress
    rw [target110325]
    exact ⟨move110325, price46713⟩
  · unfold CheckedAddress
    rw [target110326]
    exact ⟨move110326, price46714⟩
  · unfold CheckedAddress
    rw [target110327]
    exact ⟨move110327, price46714⟩

end Levine.RankThreeLowCharts.Chart1183
