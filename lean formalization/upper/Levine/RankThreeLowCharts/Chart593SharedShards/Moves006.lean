import Levine.RankThreeLowCharts.Chart593SharedShards.Input
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86221 : moveTest 86221 = true := by kernel_check_true
private theorem target86221 : target (flat 86221) = 34829 := of_decide_eq_true (by kernel_check_true)

private theorem move86222 : moveTest 86222 = true := by kernel_check_true
private theorem target86222 : target (flat 86222) = 34853 := of_decide_eq_true (by kernel_check_true)

private theorem move86223 : moveTest 86223 = true := by kernel_check_true
private theorem target86223 : target (flat 86223) = 34857 := of_decide_eq_true (by kernel_check_true)

private theorem move86224 : moveTest 86224 = true := by kernel_check_true
private theorem target86224 : target (flat 86224) = 34871 := of_decide_eq_true (by kernel_check_true)

private theorem move86225 : moveTest 86225 = true := by kernel_check_true
private theorem target86225 : target (flat 86225) = 34870 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 86221 ≤ a) (hi : a < 86226) :
    CheckedAddress a := by
  have choice : a = 86221 ∨ a = 86222 ∨ a = 86223 ∨ a = 86224 ∨ a = 86225 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86221]
    exact ⟨move86221, price34829⟩
  · unfold CheckedAddress
    rw [target86222]
    exact ⟨move86222, price34853⟩
  · unfold CheckedAddress
    rw [target86223]
    exact ⟨move86223, price34857⟩
  · unfold CheckedAddress
    rw [target86224]
    exact ⟨move86224, price34871⟩
  · unfold CheckedAddress
    rw [target86225]
    exact ⟨move86225, price34870⟩

end Levine.RankThreeLowCharts.Chart593
