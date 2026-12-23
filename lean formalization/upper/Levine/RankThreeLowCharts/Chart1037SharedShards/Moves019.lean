import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106759 : moveTest 106759 = true := by kernel_check_true
private theorem target106759 : target (flat 106759) = 45324 := of_decide_eq_true (by kernel_check_true)

private theorem move106760 : moveTest 106760 = true := by kernel_check_true
private theorem target106760 : target (flat 106760) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106761 : moveTest 106761 = true := by kernel_check_true
private theorem target106761 : target (flat 106761) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106762 : moveTest 106762 = true := by kernel_check_true
private theorem target106762 : target (flat 106762) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106763 : moveTest 106763 = true := by kernel_check_true
private theorem target106763 : target (flat 106763) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106764 : moveTest 106764 = true := by kernel_check_true
private theorem target106764 : target (flat 106764) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106765 : moveTest 106765 = true := by kernel_check_true
private theorem target106765 : target (flat 106765) = 45329 := of_decide_eq_true (by kernel_check_true)

private theorem move106766 : moveTest 106766 = true := by kernel_check_true
private theorem target106766 : target (flat 106766) = 45333 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 106759 ≤ a) (hi : a < 106767) :
    CheckedAddress a := by
  have choice : a = 106759 ∨ a = 106760 ∨ a = 106761 ∨ a = 106762 ∨ a = 106763 ∨ a = 106764 ∨ a = 106765 ∨ a = 106766 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106759]
    exact ⟨move106759, price45324⟩
  · unfold CheckedAddress
    rw [target106760]
    exact ⟨move106760, price45327⟩
  · unfold CheckedAddress
    rw [target106761]
    exact ⟨move106761, price45341⟩
  · unfold CheckedAddress
    rw [target106762]
    exact ⟨move106762, price45341⟩
  · unfold CheckedAddress
    rw [target106763]
    exact ⟨move106763, price45339⟩
  · unfold CheckedAddress
    rw [target106764]
    exact ⟨move106764, price45348⟩
  · unfold CheckedAddress
    rw [target106765]
    exact ⟨move106765, price45329⟩
  · unfold CheckedAddress
    rw [target106766]
    exact ⟨move106766, price45333⟩

end Levine.RankThreeLowCharts.Chart1037
