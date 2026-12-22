import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105519 : moveTest 105519 = true := by kernel_check_true
private theorem target105519 : target (flat 105519) = 45271 := of_decide_eq_true (by kernel_check_true)

private theorem move105520 : moveTest 105520 = true := by kernel_check_true
private theorem target105520 : target (flat 105520) = 45255 := of_decide_eq_true (by kernel_check_true)

private theorem move105521 : moveTest 105521 = true := by kernel_check_true
private theorem target105521 : target (flat 105521) = 45280 := of_decide_eq_true (by kernel_check_true)

private theorem move105522 : moveTest 105522 = true := by kernel_check_true
private theorem target105522 : target (flat 105522) = 45278 := of_decide_eq_true (by kernel_check_true)

private theorem move105523 : moveTest 105523 = true := by kernel_check_true
private theorem target105523 : target (flat 105523) = 45253 := of_decide_eq_true (by kernel_check_true)

private theorem move105524 : moveTest 105524 = true := by kernel_check_true
private theorem target105524 : target (flat 105524) = 45259 := of_decide_eq_true (by kernel_check_true)

private theorem move105525 : moveTest 105525 = true := by kernel_check_true
private theorem target105525 : target (flat 105525) = 45251 := of_decide_eq_true (by kernel_check_true)

private theorem move105526 : moveTest 105526 = true := by kernel_check_true
private theorem target105526 : target (flat 105526) = 45267 := of_decide_eq_true (by kernel_check_true)


theorem moves9 (a : ℕ) (lo : 105519 ≤ a) (hi : a < 105527) :
    CheckedAddress a := by
  have choice : a = 105519 ∨ a = 105520 ∨ a = 105521 ∨ a = 105522 ∨ a = 105523 ∨ a = 105524 ∨ a = 105525 ∨ a = 105526 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105519]
    exact ⟨move105519, price45271⟩
  · unfold CheckedAddress
    rw [target105520]
    exact ⟨move105520, price45255⟩
  · unfold CheckedAddress
    rw [target105521]
    exact ⟨move105521, price45280⟩
  · unfold CheckedAddress
    rw [target105522]
    exact ⟨move105522, price45278⟩
  · unfold CheckedAddress
    rw [target105523]
    exact ⟨move105523, price45253⟩
  · unfold CheckedAddress
    rw [target105524]
    exact ⟨move105524, price45259⟩
  · unfold CheckedAddress
    rw [target105525]
    exact ⟨move105525, price45251⟩
  · unfold CheckedAddress
    rw [target105526]
    exact ⟨move105526, price45267⟩

end Levine.RankThreeLowCharts.Chart1034
