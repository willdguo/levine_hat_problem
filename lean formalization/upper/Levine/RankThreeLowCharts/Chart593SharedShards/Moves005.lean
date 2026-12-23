import Levine.RankThreeLowCharts.Chart593SharedShards.Input
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86213 : moveTest 86213 = true := by kernel_check_true
private theorem target86213 : target (flat 86213) = 34852 := of_decide_eq_true (by kernel_check_true)

private theorem move86214 : moveTest 86214 = true := by kernel_check_true
private theorem target86214 : target (flat 86214) = 34827 := of_decide_eq_true (by kernel_check_true)

private theorem move86215 : moveTest 86215 = true := by kernel_check_true
private theorem target86215 : target (flat 86215) = 34849 := of_decide_eq_true (by kernel_check_true)

private theorem move86216 : moveTest 86216 = true := by kernel_check_true
private theorem target86216 : target (flat 86216) = 34854 := of_decide_eq_true (by kernel_check_true)

private theorem move86217 : moveTest 86217 = true := by kernel_check_true
private theorem target86217 : target (flat 86217) = 34856 := of_decide_eq_true (by kernel_check_true)

private theorem move86218 : moveTest 86218 = true := by kernel_check_true
private theorem target86218 : target (flat 86218) = 34855 := of_decide_eq_true (by kernel_check_true)

private theorem move86219 : moveTest 86219 = true := by kernel_check_true
private theorem target86219 : target (flat 86219) = 34851 := of_decide_eq_true (by kernel_check_true)

private theorem move86220 : moveTest 86220 = true := by kernel_check_true
private theorem target86220 : target (flat 86220) = 34830 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 86213 ≤ a) (hi : a < 86221) :
    CheckedAddress a := by
  have choice : a = 86213 ∨ a = 86214 ∨ a = 86215 ∨ a = 86216 ∨ a = 86217 ∨ a = 86218 ∨ a = 86219 ∨ a = 86220 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86213]
    exact ⟨move86213, price34852⟩
  · unfold CheckedAddress
    rw [target86214]
    exact ⟨move86214, price34827⟩
  · unfold CheckedAddress
    rw [target86215]
    exact ⟨move86215, price34849⟩
  · unfold CheckedAddress
    rw [target86216]
    exact ⟨move86216, price34854⟩
  · unfold CheckedAddress
    rw [target86217]
    exact ⟨move86217, price34856⟩
  · unfold CheckedAddress
    rw [target86218]
    exact ⟨move86218, price34855⟩
  · unfold CheckedAddress
    rw [target86219]
    exact ⟨move86219, price34851⟩
  · unfold CheckedAddress
    rw [target86220]
    exact ⟨move86220, price34830⟩

end Levine.RankThreeLowCharts.Chart593
