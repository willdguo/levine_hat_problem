import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89144 : moveTest 89144 = true := by kernel_check_true
private theorem target89144 : target (flat 89144) = 36416 := of_decide_eq_true (by kernel_check_true)

private theorem move89145 : moveTest 89145 = true := by kernel_check_true
private theorem target89145 : target (flat 89145) = 36393 := of_decide_eq_true (by kernel_check_true)

private theorem move89146 : moveTest 89146 = true := by kernel_check_true
private theorem target89146 : target (flat 89146) = 36384 := of_decide_eq_true (by kernel_check_true)

private theorem move89147 : moveTest 89147 = true := by kernel_check_true
private theorem target89147 : target (flat 89147) = 36388 := of_decide_eq_true (by kernel_check_true)

private theorem move89148 : moveTest 89148 = true := by kernel_check_true
private theorem target89148 : target (flat 89148) = 36400 := of_decide_eq_true (by kernel_check_true)

private theorem move89149 : moveTest 89149 = true := by kernel_check_true
private theorem target89149 : target (flat 89149) = 36414 := of_decide_eq_true (by kernel_check_true)

private theorem move89150 : moveTest 89150 = true := by kernel_check_true
private theorem target89150 : target (flat 89150) = 36407 := of_decide_eq_true (by kernel_check_true)

private theorem move89151 : moveTest 89151 = true := by kernel_check_true
private theorem target89151 : target (flat 89151) = 36395 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 89144 ≤ a) (hi : a < 89152) :
    CheckedAddress a := by
  have choice : a = 89144 ∨ a = 89145 ∨ a = 89146 ∨ a = 89147 ∨ a = 89148 ∨ a = 89149 ∨ a = 89150 ∨ a = 89151 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89144]
    exact ⟨move89144, price36416⟩
  · unfold CheckedAddress
    rw [target89145]
    exact ⟨move89145, price36393⟩
  · unfold CheckedAddress
    rw [target89146]
    exact ⟨move89146, price36384⟩
  · unfold CheckedAddress
    rw [target89147]
    exact ⟨move89147, price36388⟩
  · unfold CheckedAddress
    rw [target89148]
    exact ⟨move89148, price36400⟩
  · unfold CheckedAddress
    rw [target89149]
    exact ⟨move89149, price36414⟩
  · unfold CheckedAddress
    rw [target89150]
    exact ⟨move89150, price36407⟩
  · unfold CheckedAddress
    rw [target89151]
    exact ⟨move89151, price36395⟩

end Levine.RankThreeLowCharts.Chart648
