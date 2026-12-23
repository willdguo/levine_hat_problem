import Levine.RankThreeLowCharts.Chart588SharedShards.Input
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart588SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart588
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86057 : moveTest 86057 = true := by kernel_check_true
private theorem target86057 : target (flat 86057) = 34697 := of_decide_eq_true (by kernel_check_true)

private theorem move86058 : moveTest 86058 = true := by kernel_check_true
private theorem target86058 : target (flat 86058) = 34688 := of_decide_eq_true (by kernel_check_true)

private theorem move86059 : moveTest 86059 = true := by kernel_check_true
private theorem target86059 : target (flat 86059) = 34692 := of_decide_eq_true (by kernel_check_true)

private theorem move86060 : moveTest 86060 = true := by kernel_check_true
private theorem target86060 : target (flat 86060) = 34690 := of_decide_eq_true (by kernel_check_true)

private theorem move86061 : moveTest 86061 = true := by kernel_check_true
private theorem target86061 : target (flat 86061) = 34691 := of_decide_eq_true (by kernel_check_true)

private theorem move86062 : moveTest 86062 = true := by kernel_check_true
private theorem target86062 : target (flat 86062) = 34693 := of_decide_eq_true (by kernel_check_true)

private theorem move86063 : moveTest 86063 = true := by kernel_check_true
private theorem target86063 : target (flat 86063) = 34714 := of_decide_eq_true (by kernel_check_true)

private theorem move86064 : moveTest 86064 = true := by kernel_check_true
private theorem target86064 : target (flat 86064) = 34723 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 86057 ≤ a) (hi : a < 86065) :
    CheckedAddress a := by
  have choice : a = 86057 ∨ a = 86058 ∨ a = 86059 ∨ a = 86060 ∨ a = 86061 ∨ a = 86062 ∨ a = 86063 ∨ a = 86064 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86057]
    exact ⟨move86057, price34697⟩
  · unfold CheckedAddress
    rw [target86058]
    exact ⟨move86058, price34688⟩
  · unfold CheckedAddress
    rw [target86059]
    exact ⟨move86059, price34692⟩
  · unfold CheckedAddress
    rw [target86060]
    exact ⟨move86060, price34690⟩
  · unfold CheckedAddress
    rw [target86061]
    exact ⟨move86061, price34691⟩
  · unfold CheckedAddress
    rw [target86062]
    exact ⟨move86062, price34693⟩
  · unfold CheckedAddress
    rw [target86063]
    exact ⟨move86063, price34714⟩
  · unfold CheckedAddress
    rw [target86064]
    exact ⟨move86064, price34723⟩

end Levine.RankThreeLowCharts.Chart588
