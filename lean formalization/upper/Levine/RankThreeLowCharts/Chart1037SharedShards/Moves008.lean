import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106671 : moveTest 106671 = true := by kernel_check_true
private theorem target106671 : target (flat 106671) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106672 : moveTest 106672 = true := by kernel_check_true
private theorem target106672 : target (flat 106672) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106673 : moveTest 106673 = true := by kernel_check_true
private theorem target106673 : target (flat 106673) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106674 : moveTest 106674 = true := by kernel_check_true
private theorem target106674 : target (flat 106674) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106675 : moveTest 106675 = true := by kernel_check_true
private theorem target106675 : target (flat 106675) = 45349 := of_decide_eq_true (by kernel_check_true)

private theorem move106676 : moveTest 106676 = true := by kernel_check_true
private theorem target106676 : target (flat 106676) = 45331 := of_decide_eq_true (by kernel_check_true)

private theorem move106677 : moveTest 106677 = true := by kernel_check_true
private theorem target106677 : target (flat 106677) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106678 : moveTest 106678 = true := by kernel_check_true
private theorem target106678 : target (flat 106678) = 45327 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 106671 ≤ a) (hi : a < 106679) :
    CheckedAddress a := by
  have choice : a = 106671 ∨ a = 106672 ∨ a = 106673 ∨ a = 106674 ∨ a = 106675 ∨ a = 106676 ∨ a = 106677 ∨ a = 106678 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106671]
    exact ⟨move106671, price45328⟩
  · unfold CheckedAddress
    rw [target106672]
    exact ⟨move106672, price45328⟩
  · unfold CheckedAddress
    rw [target106673]
    exact ⟨move106673, price45325⟩
  · unfold CheckedAddress
    rw [target106674]
    exact ⟨move106674, price45342⟩
  · unfold CheckedAddress
    rw [target106675]
    exact ⟨move106675, price45349⟩
  · unfold CheckedAddress
    rw [target106676]
    exact ⟨move106676, price45331⟩
  · unfold CheckedAddress
    rw [target106677]
    exact ⟨move106677, price45324⟩
  · unfold CheckedAddress
    rw [target106678]
    exact ⟨move106678, price45327⟩

end Levine.RankThreeLowCharts.Chart1037
