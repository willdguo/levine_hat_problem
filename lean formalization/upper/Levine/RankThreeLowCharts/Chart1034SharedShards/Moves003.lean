import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices002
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

private theorem move105471 : moveTest 105471 = true := by kernel_check_true
private theorem target105471 : target (flat 105471) = 45271 := of_decide_eq_true (by kernel_check_true)

private theorem move105472 : moveTest 105472 = true := by kernel_check_true
private theorem target105472 : target (flat 105472) = 45255 := of_decide_eq_true (by kernel_check_true)

private theorem move105473 : moveTest 105473 = true := by kernel_check_true
private theorem target105473 : target (flat 105473) = 45280 := of_decide_eq_true (by kernel_check_true)

private theorem move105474 : moveTest 105474 = true := by kernel_check_true
private theorem target105474 : target (flat 105474) = 45278 := of_decide_eq_true (by kernel_check_true)

private theorem move105475 : moveTest 105475 = true := by kernel_check_true
private theorem target105475 : target (flat 105475) = 45251 := of_decide_eq_true (by kernel_check_true)

private theorem move105476 : moveTest 105476 = true := by kernel_check_true
private theorem target105476 : target (flat 105476) = 45267 := of_decide_eq_true (by kernel_check_true)

private theorem move105477 : moveTest 105477 = true := by kernel_check_true
private theorem target105477 : target (flat 105477) = 45251 := of_decide_eq_true (by kernel_check_true)

private theorem move105478 : moveTest 105478 = true := by kernel_check_true
private theorem target105478 : target (flat 105478) = 45267 := of_decide_eq_true (by kernel_check_true)


theorem moves3 (a : ℕ) (lo : 105471 ≤ a) (hi : a < 105479) :
    CheckedAddress a := by
  have choice : a = 105471 ∨ a = 105472 ∨ a = 105473 ∨ a = 105474 ∨ a = 105475 ∨ a = 105476 ∨ a = 105477 ∨ a = 105478 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105471]
    exact ⟨move105471, price45271⟩
  · unfold CheckedAddress
    rw [target105472]
    exact ⟨move105472, price45255⟩
  · unfold CheckedAddress
    rw [target105473]
    exact ⟨move105473, price45280⟩
  · unfold CheckedAddress
    rw [target105474]
    exact ⟨move105474, price45278⟩
  · unfold CheckedAddress
    rw [target105475]
    exact ⟨move105475, price45251⟩
  · unfold CheckedAddress
    rw [target105476]
    exact ⟨move105476, price45267⟩
  · unfold CheckedAddress
    rw [target105477]
    exact ⟨move105477, price45251⟩
  · unfold CheckedAddress
    rw [target105478]
    exact ⟨move105478, price45267⟩

end Levine.RankThreeLowCharts.Chart1034
