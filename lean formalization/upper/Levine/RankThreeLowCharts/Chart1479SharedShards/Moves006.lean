import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115253 : moveTest 115253 = true := by kernel_check_true
private theorem target115253 : target (flat 115253) = 50292 := of_decide_eq_true (by kernel_check_true)

private theorem move115254 : moveTest 115254 = true := by kernel_check_true
private theorem target115254 : target (flat 115254) = 50291 := of_decide_eq_true (by kernel_check_true)

private theorem move115255 : moveTest 115255 = true := by kernel_check_true
private theorem target115255 : target (flat 115255) = 50289 := of_decide_eq_true (by kernel_check_true)

private theorem move115256 : moveTest 115256 = true := by kernel_check_true
private theorem target115256 : target (flat 115256) = 50289 := of_decide_eq_true (by kernel_check_true)

private theorem move115257 : moveTest 115257 = true := by kernel_check_true
private theorem target115257 : target (flat 115257) = 50285 := of_decide_eq_true (by kernel_check_true)

private theorem move115258 : moveTest 115258 = true := by kernel_check_true
private theorem target115258 : target (flat 115258) = 50284 := of_decide_eq_true (by kernel_check_true)

private theorem move115259 : moveTest 115259 = true := by kernel_check_true
private theorem target115259 : target (flat 115259) = 50263 := of_decide_eq_true (by kernel_check_true)

private theorem move115260 : moveTest 115260 = true := by kernel_check_true
private theorem target115260 : target (flat 115260) = 50263 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 115253 ≤ a) (hi : a < 115261) :
    CheckedAddress a := by
  have choice : a = 115253 ∨ a = 115254 ∨ a = 115255 ∨ a = 115256 ∨ a = 115257 ∨ a = 115258 ∨ a = 115259 ∨ a = 115260 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115253]
    exact ⟨move115253, price50292⟩
  · unfold CheckedAddress
    rw [target115254]
    exact ⟨move115254, price50291⟩
  · unfold CheckedAddress
    rw [target115255]
    exact ⟨move115255, price50289⟩
  · unfold CheckedAddress
    rw [target115256]
    exact ⟨move115256, price50289⟩
  · unfold CheckedAddress
    rw [target115257]
    exact ⟨move115257, price50285⟩
  · unfold CheckedAddress
    rw [target115258]
    exact ⟨move115258, price50284⟩
  · unfold CheckedAddress
    rw [target115259]
    exact ⟨move115259, price50263⟩
  · unfold CheckedAddress
    rw [target115260]
    exact ⟨move115260, price50263⟩

end Levine.RankThreeLowCharts.Chart1479
