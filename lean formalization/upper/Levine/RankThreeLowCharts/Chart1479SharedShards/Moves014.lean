import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115317 : moveTest 115317 = true := by kernel_check_true
private theorem target115317 : target (flat 115317) = 50282 := of_decide_eq_true (by kernel_check_true)

private theorem move115318 : moveTest 115318 = true := by kernel_check_true
private theorem target115318 : target (flat 115318) = 50281 := of_decide_eq_true (by kernel_check_true)

private theorem move115319 : moveTest 115319 = true := by kernel_check_true
private theorem target115319 : target (flat 115319) = 50281 := of_decide_eq_true (by kernel_check_true)

private theorem move115320 : moveTest 115320 = true := by kernel_check_true
private theorem target115320 : target (flat 115320) = 50282 := of_decide_eq_true (by kernel_check_true)

private theorem move115321 : moveTest 115321 = true := by kernel_check_true
private theorem target115321 : target (flat 115321) = 50281 := of_decide_eq_true (by kernel_check_true)

private theorem move115322 : moveTest 115322 = true := by kernel_check_true
private theorem target115322 : target (flat 115322) = 50282 := of_decide_eq_true (by kernel_check_true)

private theorem move115323 : moveTest 115323 = true := by kernel_check_true
private theorem target115323 : target (flat 115323) = 50280 := of_decide_eq_true (by kernel_check_true)

private theorem move115324 : moveTest 115324 = true := by kernel_check_true
private theorem target115324 : target (flat 115324) = 50280 := of_decide_eq_true (by kernel_check_true)

theorem moves14 (a : ℕ) (lo : 115317 ≤ a) (hi : a < 115325) :
    CheckedAddress a := by
  have choice : a = 115317 ∨ a = 115318 ∨ a = 115319 ∨ a = 115320 ∨ a = 115321 ∨ a = 115322 ∨ a = 115323 ∨ a = 115324 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115317]
    exact ⟨move115317, price50282⟩
  · unfold CheckedAddress
    rw [target115318]
    exact ⟨move115318, price50281⟩
  · unfold CheckedAddress
    rw [target115319]
    exact ⟨move115319, price50281⟩
  · unfold CheckedAddress
    rw [target115320]
    exact ⟨move115320, price50282⟩
  · unfold CheckedAddress
    rw [target115321]
    exact ⟨move115321, price50281⟩
  · unfold CheckedAddress
    rw [target115322]
    exact ⟨move115322, price50282⟩
  · unfold CheckedAddress
    rw [target115323]
    exact ⟨move115323, price50280⟩
  · unfold CheckedAddress
    rw [target115324]
    exact ⟨move115324, price50280⟩

end Levine.RankThreeLowCharts.Chart1479
