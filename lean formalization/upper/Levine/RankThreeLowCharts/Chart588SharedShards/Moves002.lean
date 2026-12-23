import Levine.RankThreeLowCharts.Chart588SharedShards.Input
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart588
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86049 : moveTest 86049 = true := by kernel_check_true
private theorem target86049 : target (flat 86049) = 34707 := of_decide_eq_true (by kernel_check_true)

private theorem move86050 : moveTest 86050 = true := by kernel_check_true
private theorem target86050 : target (flat 86050) = 34718 := of_decide_eq_true (by kernel_check_true)

private theorem move86051 : moveTest 86051 = true := by kernel_check_true
private theorem target86051 : target (flat 86051) = 34703 := of_decide_eq_true (by kernel_check_true)

private theorem move86052 : moveTest 86052 = true := by kernel_check_true
private theorem target86052 : target (flat 86052) = 34694 := of_decide_eq_true (by kernel_check_true)

private theorem move86053 : moveTest 86053 = true := by kernel_check_true
private theorem target86053 : target (flat 86053) = 34687 := of_decide_eq_true (by kernel_check_true)

private theorem move86054 : moveTest 86054 = true := by kernel_check_true
private theorem target86054 : target (flat 86054) = 34696 := of_decide_eq_true (by kernel_check_true)

private theorem move86055 : moveTest 86055 = true := by kernel_check_true
private theorem target86055 : target (flat 86055) = 34695 := of_decide_eq_true (by kernel_check_true)

private theorem move86056 : moveTest 86056 = true := by kernel_check_true
private theorem target86056 : target (flat 86056) = 34689 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 86049 ≤ a) (hi : a < 86057) :
    CheckedAddress a := by
  have choice : a = 86049 ∨ a = 86050 ∨ a = 86051 ∨ a = 86052 ∨ a = 86053 ∨ a = 86054 ∨ a = 86055 ∨ a = 86056 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86049]
    exact ⟨move86049, price34707⟩
  · unfold CheckedAddress
    rw [target86050]
    exact ⟨move86050, price34718⟩
  · unfold CheckedAddress
    rw [target86051]
    exact ⟨move86051, price34703⟩
  · unfold CheckedAddress
    rw [target86052]
    exact ⟨move86052, price34694⟩
  · unfold CheckedAddress
    rw [target86053]
    exact ⟨move86053, price34687⟩
  · unfold CheckedAddress
    rw [target86054]
    exact ⟨move86054, price34696⟩
  · unfold CheckedAddress
    rw [target86055]
    exact ⟨move86055, price34695⟩
  · unfold CheckedAddress
    rw [target86056]
    exact ⟨move86056, price34689⟩

end Levine.RankThreeLowCharts.Chart588
