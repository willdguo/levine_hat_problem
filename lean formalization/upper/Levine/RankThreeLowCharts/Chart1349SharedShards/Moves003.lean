import Levine.RankThreeLowCharts.Chart1349SharedShards.Input
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113874 : moveTest 113874 = true := by kernel_check_true
private theorem target113874 : target (flat 113874) = 49509 := of_decide_eq_true (by kernel_check_true)

private theorem move113875 : moveTest 113875 = true := by kernel_check_true
private theorem target113875 : target (flat 113875) = 49526 := of_decide_eq_true (by kernel_check_true)

private theorem move113876 : moveTest 113876 = true := by kernel_check_true
private theorem target113876 : target (flat 113876) = 49533 := of_decide_eq_true (by kernel_check_true)

private theorem move113877 : moveTest 113877 = true := by kernel_check_true
private theorem target113877 : target (flat 113877) = 49535 := of_decide_eq_true (by kernel_check_true)

private theorem move113878 : moveTest 113878 = true := by kernel_check_true
private theorem target113878 : target (flat 113878) = 49534 := of_decide_eq_true (by kernel_check_true)

private theorem move113879 : moveTest 113879 = true := by kernel_check_true
private theorem target113879 : target (flat 113879) = 49498 := of_decide_eq_true (by kernel_check_true)

private theorem move113880 : moveTest 113880 = true := by kernel_check_true
private theorem target113880 : target (flat 113880) = 49499 := of_decide_eq_true (by kernel_check_true)

private theorem move113881 : moveTest 113881 = true := by kernel_check_true
private theorem target113881 : target (flat 113881) = 49511 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 113874 ≤ a) (hi : a < 113882) :
    CheckedAddress a := by
  have choice : a = 113874 ∨ a = 113875 ∨ a = 113876 ∨ a = 113877 ∨ a = 113878 ∨ a = 113879 ∨ a = 113880 ∨ a = 113881 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113874]
    exact ⟨move113874, price49509⟩
  · unfold CheckedAddress
    rw [target113875]
    exact ⟨move113875, price49526⟩
  · unfold CheckedAddress
    rw [target113876]
    exact ⟨move113876, price49533⟩
  · unfold CheckedAddress
    rw [target113877]
    exact ⟨move113877, price49535⟩
  · unfold CheckedAddress
    rw [target113878]
    exact ⟨move113878, price49534⟩
  · unfold CheckedAddress
    rw [target113879]
    exact ⟨move113879, price49498⟩
  · unfold CheckedAddress
    rw [target113880]
    exact ⟨move113880, price49499⟩
  · unfold CheckedAddress
    rw [target113881]
    exact ⟨move113881, price49511⟩

end Levine.RankThreeLowCharts.Chart1349
