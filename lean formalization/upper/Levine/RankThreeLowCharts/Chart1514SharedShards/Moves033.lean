import Levine.RankThreeLowCharts.Chart1514SharedShards.Input
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1514SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1514
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115859 : moveTest 115859 = true := by kernel_check_true
private theorem target115859 : target (flat 115859) = 50472 := of_decide_eq_true (by kernel_check_true)

private theorem move115860 : moveTest 115860 = true := by kernel_check_true
private theorem target115860 : target (flat 115860) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115861 : moveTest 115861 = true := by kernel_check_true
private theorem target115861 : target (flat 115861) = 50480 := of_decide_eq_true (by kernel_check_true)

private theorem move115862 : moveTest 115862 = true := by kernel_check_true
private theorem target115862 : target (flat 115862) = 50459 := of_decide_eq_true (by kernel_check_true)

theorem moves33 (a : ℕ) (lo : 115859 ≤ a) (hi : a < 115863) :
    CheckedAddress a := by
  have choice : a = 115859 ∨ a = 115860 ∨ a = 115861 ∨ a = 115862 := by omega
  rcases choice with rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115859]
    exact ⟨move115859, price50472⟩
  · unfold CheckedAddress
    rw [target115860]
    exact ⟨move115860, price50480⟩
  · unfold CheckedAddress
    rw [target115861]
    exact ⟨move115861, price50480⟩
  · unfold CheckedAddress
    rw [target115862]
    exact ⟨move115862, price50459⟩

end Levine.RankThreeLowCharts.Chart1514
