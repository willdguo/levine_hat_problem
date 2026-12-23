import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106743 : moveTest 106743 = true := by kernel_check_true
private theorem target106743 : target (flat 106743) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106744 : moveTest 106744 = true := by kernel_check_true
private theorem target106744 : target (flat 106744) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106745 : moveTest 106745 = true := by kernel_check_true
private theorem target106745 : target (flat 106745) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106746 : moveTest 106746 = true := by kernel_check_true
private theorem target106746 : target (flat 106746) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106747 : moveTest 106747 = true := by kernel_check_true
private theorem target106747 : target (flat 106747) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106748 : moveTest 106748 = true := by kernel_check_true
private theorem target106748 : target (flat 106748) = 45325 := of_decide_eq_true (by kernel_check_true)

private theorem move106749 : moveTest 106749 = true := by kernel_check_true
private theorem target106749 : target (flat 106749) = 45342 := of_decide_eq_true (by kernel_check_true)

private theorem move106750 : moveTest 106750 = true := by kernel_check_true
private theorem target106750 : target (flat 106750) = 45349 := of_decide_eq_true (by kernel_check_true)

theorem moves17 (a : ℕ) (lo : 106743 ≤ a) (hi : a < 106751) :
    CheckedAddress a := by
  have choice : a = 106743 ∨ a = 106744 ∨ a = 106745 ∨ a = 106746 ∨ a = 106747 ∨ a = 106748 ∨ a = 106749 ∨ a = 106750 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106743]
    exact ⟨move106743, price45326⟩
  · unfold CheckedAddress
    rw [target106744]
    exact ⟨move106744, price45326⟩
  · unfold CheckedAddress
    rw [target106745]
    exact ⟨move106745, price45328⟩
  · unfold CheckedAddress
    rw [target106746]
    exact ⟨move106746, price45332⟩
  · unfold CheckedAddress
    rw [target106747]
    exact ⟨move106747, price45328⟩
  · unfold CheckedAddress
    rw [target106748]
    exact ⟨move106748, price45325⟩
  · unfold CheckedAddress
    rw [target106749]
    exact ⟨move106749, price45342⟩
  · unfold CheckedAddress
    rw [target106750]
    exact ⟨move106750, price45349⟩

end Levine.RankThreeLowCharts.Chart1037
