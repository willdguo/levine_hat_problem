import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110352 : moveTest 110352 = true := by kernel_check_true
private theorem target110352 : target (flat 110352) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110353 : moveTest 110353 = true := by kernel_check_true
private theorem target110353 : target (flat 110353) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110354 : moveTest 110354 = true := by kernel_check_true
private theorem target110354 : target (flat 110354) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110355 : moveTest 110355 = true := by kernel_check_true
private theorem target110355 : target (flat 110355) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110356 : moveTest 110356 = true := by kernel_check_true
private theorem target110356 : target (flat 110356) = 46719 := of_decide_eq_true (by kernel_check_true)

private theorem move110357 : moveTest 110357 = true := by kernel_check_true
private theorem target110357 : target (flat 110357) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110358 : moveTest 110358 = true := by kernel_check_true
private theorem target110358 : target (flat 110358) = 46707 := of_decide_eq_true (by kernel_check_true)

private theorem move110359 : moveTest 110359 = true := by kernel_check_true
private theorem target110359 : target (flat 110359) = 46718 := of_decide_eq_true (by kernel_check_true)


theorem moves6 (a : ℕ) (lo : 110352 ≤ a) (hi : a < 110360) :
    CheckedAddress a := by
  have choice : a = 110352 ∨ a = 110353 ∨ a = 110354 ∨ a = 110355 ∨ a = 110356 ∨ a = 110357 ∨ a = 110358 ∨ a = 110359 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110352]
    exact ⟨move110352, price46711⟩
  · unfold CheckedAddress
    rw [target110353]
    exact ⟨move110353, price46711⟩
  · unfold CheckedAddress
    rw [target110354]
    exact ⟨move110354, price46708⟩
  · unfold CheckedAddress
    rw [target110355]
    exact ⟨move110355, price46708⟩
  · unfold CheckedAddress
    rw [target110356]
    exact ⟨move110356, price46719⟩
  · unfold CheckedAddress
    rw [target110357]
    exact ⟨move110357, price46706⟩
  · unfold CheckedAddress
    rw [target110358]
    exact ⟨move110358, price46707⟩
  · unfold CheckedAddress
    rw [target110359]
    exact ⟨move110359, price46718⟩

end Levine.RankThreeLowCharts.Chart1183
