import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106703 : moveTest 106703 = true := by kernel_check_true
private theorem target106703 : target (flat 106703) = 45346 := of_decide_eq_true (by kernel_check_true)

private theorem move106704 : moveTest 106704 = true := by kernel_check_true
private theorem target106704 : target (flat 106704) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106705 : moveTest 106705 = true := by kernel_check_true
private theorem target106705 : target (flat 106705) = 45336 := of_decide_eq_true (by kernel_check_true)

private theorem move106706 : moveTest 106706 = true := by kernel_check_true
private theorem target106706 : target (flat 106706) = 45347 := of_decide_eq_true (by kernel_check_true)

private theorem move106707 : moveTest 106707 = true := by kernel_check_true
private theorem target106707 : target (flat 106707) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106708 : moveTest 106708 = true := by kernel_check_true
private theorem target106708 : target (flat 106708) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move106709 : moveTest 106709 = true := by kernel_check_true
private theorem target106709 : target (flat 106709) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106710 : moveTest 106710 = true := by kernel_check_true
private theorem target106710 : target (flat 106710) = 45324 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 106703 ≤ a) (hi : a < 106711) :
    CheckedAddress a := by
  have choice : a = 106703 ∨ a = 106704 ∨ a = 106705 ∨ a = 106706 ∨ a = 106707 ∨ a = 106708 ∨ a = 106709 ∨ a = 106710 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106703]
    exact ⟨move106703, price45346⟩
  · unfold CheckedAddress
    rw [target106704]
    exact ⟨move106704, price45344⟩
  · unfold CheckedAddress
    rw [target106705]
    exact ⟨move106705, price45336⟩
  · unfold CheckedAddress
    rw [target106706]
    exact ⟨move106706, price45347⟩
  · unfold CheckedAddress
    rw [target106707]
    exact ⟨move106707, price45348⟩
  · unfold CheckedAddress
    rw [target106708]
    exact ⟨move106708, price45351⟩
  · unfold CheckedAddress
    rw [target106709]
    exact ⟨move106709, price45326⟩
  · unfold CheckedAddress
    rw [target106710]
    exact ⟨move106710, price45324⟩

end Levine.RankThreeLowCharts.Chart1037
