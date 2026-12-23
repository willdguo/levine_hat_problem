import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45569 : moveTest 45569 = true := by kernel_check_true
private theorem target45569 : target (flat 45569) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45570 : moveTest 45570 = true := by kernel_check_true
private theorem target45570 : target (flat 45570) = 16639 := of_decide_eq_true (by kernel_check_true)

private theorem move45571 : moveTest 45571 = true := by kernel_check_true
private theorem target45571 : target (flat 45571) = 16630 := of_decide_eq_true (by kernel_check_true)

private theorem move45572 : moveTest 45572 = true := by kernel_check_true
private theorem target45572 : target (flat 45572) = 16632 := of_decide_eq_true (by kernel_check_true)

private theorem move45573 : moveTest 45573 = true := by kernel_check_true
private theorem target45573 : target (flat 45573) = 16629 := of_decide_eq_true (by kernel_check_true)

private theorem move45574 : moveTest 45574 = true := by kernel_check_true
private theorem target45574 : target (flat 45574) = 16629 := of_decide_eq_true (by kernel_check_true)

private theorem move45575 : moveTest 45575 = true := by kernel_check_true
private theorem target45575 : target (flat 45575) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45576 : moveTest 45576 = true := by kernel_check_true
private theorem target45576 : target (flat 45576) = 16620 := of_decide_eq_true (by kernel_check_true)

theorem moves22 (a : ℕ) (lo : 45569 ≤ a) (hi : a < 45577) :
    CheckedAddress a := by
  have choice : a = 45569 ∨ a = 45570 ∨ a = 45571 ∨ a = 45572 ∨ a = 45573 ∨ a = 45574 ∨ a = 45575 ∨ a = 45576 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45569]
    exact ⟨move45569, price16639⟩
  · unfold CheckedAddress
    rw [target45570]
    exact ⟨move45570, price16639⟩
  · unfold CheckedAddress
    rw [target45571]
    exact ⟨move45571, price16630⟩
  · unfold CheckedAddress
    rw [target45572]
    exact ⟨move45572, price16632⟩
  · unfold CheckedAddress
    rw [target45573]
    exact ⟨move45573, price16629⟩
  · unfold CheckedAddress
    rw [target45574]
    exact ⟨move45574, price16629⟩
  · unfold CheckedAddress
    rw [target45575]
    exact ⟨move45575, price16619⟩
  · unfold CheckedAddress
    rw [target45576]
    exact ⟨move45576, price16620⟩

end Levine.RankThreeLowCharts.Chart219
