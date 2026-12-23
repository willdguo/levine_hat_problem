import Levine.RankThreeLowCharts.Chart1479SharedShards.Input
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1479SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1479
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115221 : moveTest 115221 = true := by kernel_check_true
private theorem target115221 : target (flat 115221) = 50271 := of_decide_eq_true (by kernel_check_true)

private theorem move115222 : moveTest 115222 = true := by kernel_check_true
private theorem target115222 : target (flat 115222) = 50271 := of_decide_eq_true (by kernel_check_true)

private theorem move115223 : moveTest 115223 = true := by kernel_check_true
private theorem target115223 : target (flat 115223) = 50275 := of_decide_eq_true (by kernel_check_true)

private theorem move115224 : moveTest 115224 = true := by kernel_check_true
private theorem target115224 : target (flat 115224) = 50275 := of_decide_eq_true (by kernel_check_true)

private theorem move115225 : moveTest 115225 = true := by kernel_check_true
private theorem target115225 : target (flat 115225) = 50274 := of_decide_eq_true (by kernel_check_true)

private theorem move115226 : moveTest 115226 = true := by kernel_check_true
private theorem target115226 : target (flat 115226) = 50274 := of_decide_eq_true (by kernel_check_true)

private theorem move115227 : moveTest 115227 = true := by kernel_check_true
private theorem target115227 : target (flat 115227) = 50273 := of_decide_eq_true (by kernel_check_true)

private theorem move115228 : moveTest 115228 = true := by kernel_check_true
private theorem target115228 : target (flat 115228) = 50276 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 115221 ≤ a) (hi : a < 115229) :
    CheckedAddress a := by
  have choice : a = 115221 ∨ a = 115222 ∨ a = 115223 ∨ a = 115224 ∨ a = 115225 ∨ a = 115226 ∨ a = 115227 ∨ a = 115228 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115221]
    exact ⟨move115221, price50271⟩
  · unfold CheckedAddress
    rw [target115222]
    exact ⟨move115222, price50271⟩
  · unfold CheckedAddress
    rw [target115223]
    exact ⟨move115223, price50275⟩
  · unfold CheckedAddress
    rw [target115224]
    exact ⟨move115224, price50275⟩
  · unfold CheckedAddress
    rw [target115225]
    exact ⟨move115225, price50274⟩
  · unfold CheckedAddress
    rw [target115226]
    exact ⟨move115226, price50274⟩
  · unfold CheckedAddress
    rw [target115227]
    exact ⟨move115227, price50273⟩
  · unfold CheckedAddress
    rw [target115228]
    exact ⟨move115228, price50276⟩

end Levine.RankThreeLowCharts.Chart1479
