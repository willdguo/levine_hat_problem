import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106839 : moveTest 106839 = true := by kernel_check_true
private theorem target106839 : target (flat 106839) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106840 : moveTest 106840 = true := by kernel_check_true
private theorem target106840 : target (flat 106840) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106841 : moveTest 106841 = true := by kernel_check_true
private theorem target106841 : target (flat 106841) = 45328 := of_decide_eq_true (by kernel_check_true)

private theorem move106842 : moveTest 106842 = true := by kernel_check_true
private theorem target106842 : target (flat 106842) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106843 : moveTest 106843 = true := by kernel_check_true
private theorem target106843 : target (flat 106843) = 45330 := of_decide_eq_true (by kernel_check_true)

private theorem move106844 : moveTest 106844 = true := by kernel_check_true
private theorem target106844 : target (flat 106844) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106845 : moveTest 106845 = true := by kernel_check_true
private theorem target106845 : target (flat 106845) = 45351 := of_decide_eq_true (by kernel_check_true)

private theorem move106846 : moveTest 106846 = true := by kernel_check_true
private theorem target106846 : target (flat 106846) = 45328 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 106839 ≤ a) (hi : a < 106847) :
    CheckedAddress a := by
  have choice : a = 106839 ∨ a = 106840 ∨ a = 106841 ∨ a = 106842 ∨ a = 106843 ∨ a = 106844 ∨ a = 106845 ∨ a = 106846 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106839]
    exact ⟨move106839, price45326⟩
  · unfold CheckedAddress
    rw [target106840]
    exact ⟨move106840, price45332⟩
  · unfold CheckedAddress
    rw [target106841]
    exact ⟨move106841, price45328⟩
  · unfold CheckedAddress
    rw [target106842]
    exact ⟨move106842, price45332⟩
  · unfold CheckedAddress
    rw [target106843]
    exact ⟨move106843, price45330⟩
  · unfold CheckedAddress
    rw [target106844]
    exact ⟨move106844, price45356⟩
  · unfold CheckedAddress
    rw [target106845]
    exact ⟨move106845, price45351⟩
  · unfold CheckedAddress
    rw [target106846]
    exact ⟨move106846, price45328⟩

end Levine.RankThreeLowCharts.Chart1037
