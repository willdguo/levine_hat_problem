import Levine.RankThreeLowCharts.Chart842SharedShards.Input
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart842SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart842
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98925 : moveTest 98925 = true := by kernel_check_true
private theorem target98925 : target (flat 98925) = 42234 := of_decide_eq_true (by kernel_check_true)

private theorem move98926 : moveTest 98926 = true := by kernel_check_true
private theorem target98926 : target (flat 98926) = 42231 := of_decide_eq_true (by kernel_check_true)

private theorem move98927 : moveTest 98927 = true := by kernel_check_true
private theorem target98927 : target (flat 98927) = 42229 := of_decide_eq_true (by kernel_check_true)

private theorem move98928 : moveTest 98928 = true := by kernel_check_true
private theorem target98928 : target (flat 98928) = 42241 := of_decide_eq_true (by kernel_check_true)

private theorem move98929 : moveTest 98929 = true := by kernel_check_true
private theorem target98929 : target (flat 98929) = 42244 := of_decide_eq_true (by kernel_check_true)

private theorem move98930 : moveTest 98930 = true := by kernel_check_true
private theorem target98930 : target (flat 98930) = 42224 := of_decide_eq_true (by kernel_check_true)

private theorem move98931 : moveTest 98931 = true := by kernel_check_true
private theorem target98931 : target (flat 98931) = 42232 := of_decide_eq_true (by kernel_check_true)

private theorem move98932 : moveTest 98932 = true := by kernel_check_true
private theorem target98932 : target (flat 98932) = 42216 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 98925 ≤ a) (hi : a < 98933) :
    CheckedAddress a := by
  have choice : a = 98925 ∨ a = 98926 ∨ a = 98927 ∨ a = 98928 ∨ a = 98929 ∨ a = 98930 ∨ a = 98931 ∨ a = 98932 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98925]
    exact ⟨move98925, price42234⟩
  · unfold CheckedAddress
    rw [target98926]
    exact ⟨move98926, price42231⟩
  · unfold CheckedAddress
    rw [target98927]
    exact ⟨move98927, price42229⟩
  · unfold CheckedAddress
    rw [target98928]
    exact ⟨move98928, price42241⟩
  · unfold CheckedAddress
    rw [target98929]
    exact ⟨move98929, price42244⟩
  · unfold CheckedAddress
    rw [target98930]
    exact ⟨move98930, price42224⟩
  · unfold CheckedAddress
    rw [target98931]
    exact ⟨move98931, price42232⟩
  · unfold CheckedAddress
    rw [target98932]
    exact ⟨move98932, price42216⟩

end Levine.RankThreeLowCharts.Chart842
