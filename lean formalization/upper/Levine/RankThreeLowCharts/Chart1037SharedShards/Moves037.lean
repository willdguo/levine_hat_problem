import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106903 : moveTest 106903 = true := by kernel_check_true
private theorem target106903 : target (flat 106903) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106904 : moveTest 106904 = true := by kernel_check_true
private theorem target106904 : target (flat 106904) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106905 : moveTest 106905 = true := by kernel_check_true
private theorem target106905 : target (flat 106905) = 45335 := of_decide_eq_true (by kernel_check_true)

private theorem move106906 : moveTest 106906 = true := by kernel_check_true
private theorem target106906 : target (flat 106906) = 45345 := of_decide_eq_true (by kernel_check_true)

private theorem move106907 : moveTest 106907 = true := by kernel_check_true
private theorem target106907 : target (flat 106907) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106908 : moveTest 106908 = true := by kernel_check_true
private theorem target106908 : target (flat 106908) = 45327 := of_decide_eq_true (by kernel_check_true)

private theorem move106909 : moveTest 106909 = true := by kernel_check_true
private theorem target106909 : target (flat 106909) = 45344 := of_decide_eq_true (by kernel_check_true)

private theorem move106910 : moveTest 106910 = true := by kernel_check_true
private theorem target106910 : target (flat 106910) = 45346 := of_decide_eq_true (by kernel_check_true)

theorem moves37 (a : ℕ) (lo : 106903 ≤ a) (hi : a < 106911) :
    CheckedAddress a := by
  have choice : a = 106903 ∨ a = 106904 ∨ a = 106905 ∨ a = 106906 ∨ a = 106907 ∨ a = 106908 ∨ a = 106909 ∨ a = 106910 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106903]
    exact ⟨move106903, price45348⟩
  · unfold CheckedAddress
    rw [target106904]
    exact ⟨move106904, price45345⟩
  · unfold CheckedAddress
    rw [target106905]
    exact ⟨move106905, price45335⟩
  · unfold CheckedAddress
    rw [target106906]
    exact ⟨move106906, price45345⟩
  · unfold CheckedAddress
    rw [target106907]
    exact ⟨move106907, price45332⟩
  · unfold CheckedAddress
    rw [target106908]
    exact ⟨move106908, price45327⟩
  · unfold CheckedAddress
    rw [target106909]
    exact ⟨move106909, price45344⟩
  · unfold CheckedAddress
    rw [target106910]
    exact ⟨move106910, price45346⟩

end Levine.RankThreeLowCharts.Chart1037
