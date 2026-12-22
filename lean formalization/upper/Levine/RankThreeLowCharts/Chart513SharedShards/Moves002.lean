import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80496 : moveTest 80496 = true := by kernel_check_true
private theorem target80496 : target (flat 80496) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80497 : moveTest 80497 = true := by kernel_check_true
private theorem target80497 : target (flat 80497) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80498 : moveTest 80498 = true := by kernel_check_true
private theorem target80498 : target (flat 80498) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80499 : moveTest 80499 = true := by kernel_check_true
private theorem target80499 : target (flat 80499) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80500 : moveTest 80500 = true := by kernel_check_true
private theorem target80500 : target (flat 80500) = 30821 := of_decide_eq_true (by kernel_check_true)

private theorem move80501 : moveTest 80501 = true := by kernel_check_true
private theorem target80501 : target (flat 80501) = 30831 := of_decide_eq_true (by kernel_check_true)

private theorem move80502 : moveTest 80502 = true := by kernel_check_true
private theorem target80502 : target (flat 80502) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80503 : moveTest 80503 = true := by kernel_check_true
private theorem target80503 : target (flat 80503) = 30825 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 80496 ≤ a) (hi : a < 80504) :
    CheckedAddress a := by
  have choice : a = 80496 ∨ a = 80497 ∨ a = 80498 ∨ a = 80499 ∨ a = 80500 ∨ a = 80501 ∨ a = 80502 ∨ a = 80503 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80496]
    exact ⟨move80496, price30823⟩
  · unfold CheckedAddress
    rw [target80497]
    exact ⟨move80497, price30829⟩
  · unfold CheckedAddress
    rw [target80498]
    exact ⟨move80498, price30833⟩
  · unfold CheckedAddress
    rw [target80499]
    exact ⟨move80499, price30827⟩
  · unfold CheckedAddress
    rw [target80500]
    exact ⟨move80500, price30821⟩
  · unfold CheckedAddress
    rw [target80501]
    exact ⟨move80501, price30831⟩
  · unfold CheckedAddress
    rw [target80502]
    exact ⟨move80502, price30819⟩
  · unfold CheckedAddress
    rw [target80503]
    exact ⟨move80503, price30825⟩

end Levine.RankThreeLowCharts.Chart513
