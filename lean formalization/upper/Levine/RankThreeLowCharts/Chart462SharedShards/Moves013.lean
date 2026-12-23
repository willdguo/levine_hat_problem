import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74275 : moveTest 74275 = true := by kernel_check_true
private theorem target74275 : target (flat 74275) = 27706 := of_decide_eq_true (by kernel_check_true)

private theorem move74276 : moveTest 74276 = true := by kernel_check_true
private theorem target74276 : target (flat 74276) = 27735 := of_decide_eq_true (by kernel_check_true)

private theorem move74277 : moveTest 74277 = true := by kernel_check_true
private theorem target74277 : target (flat 74277) = 27720 := of_decide_eq_true (by kernel_check_true)

private theorem move74278 : moveTest 74278 = true := by kernel_check_true
private theorem target74278 : target (flat 74278) = 27722 := of_decide_eq_true (by kernel_check_true)

private theorem move74279 : moveTest 74279 = true := by kernel_check_true
private theorem target74279 : target (flat 74279) = 27709 := of_decide_eq_true (by kernel_check_true)

private theorem move74280 : moveTest 74280 = true := by kernel_check_true
private theorem target74280 : target (flat 74280) = 27738 := of_decide_eq_true (by kernel_check_true)

private theorem move74281 : moveTest 74281 = true := by kernel_check_true
private theorem target74281 : target (flat 74281) = 27729 := of_decide_eq_true (by kernel_check_true)

private theorem move74282 : moveTest 74282 = true := by kernel_check_true
private theorem target74282 : target (flat 74282) = 27732 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 74275 ≤ a) (hi : a < 74283) :
    CheckedAddress a := by
  have choice : a = 74275 ∨ a = 74276 ∨ a = 74277 ∨ a = 74278 ∨ a = 74279 ∨ a = 74280 ∨ a = 74281 ∨ a = 74282 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74275]
    exact ⟨move74275, price27706⟩
  · unfold CheckedAddress
    rw [target74276]
    exact ⟨move74276, price27735⟩
  · unfold CheckedAddress
    rw [target74277]
    exact ⟨move74277, price27720⟩
  · unfold CheckedAddress
    rw [target74278]
    exact ⟨move74278, price27722⟩
  · unfold CheckedAddress
    rw [target74279]
    exact ⟨move74279, price27709⟩
  · unfold CheckedAddress
    rw [target74280]
    exact ⟨move74280, price27738⟩
  · unfold CheckedAddress
    rw [target74281]
    exact ⟨move74281, price27729⟩
  · unfold CheckedAddress
    rw [target74282]
    exact ⟨move74282, price27732⟩

end Levine.RankThreeLowCharts.Chart462
