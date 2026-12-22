import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50211 : moveTest 50211 = true := by kernel_check_true
private theorem target50211 : target (flat 50211) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50212 : moveTest 50212 = true := by kernel_check_true
private theorem target50212 : target (flat 50212) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50213 : moveTest 50213 = true := by kernel_check_true
private theorem target50213 : target (flat 50213) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50214 : moveTest 50214 = true := by kernel_check_true
private theorem target50214 : target (flat 50214) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50215 : moveTest 50215 = true := by kernel_check_true
private theorem target50215 : target (flat 50215) = 17130 := of_decide_eq_true (by kernel_check_true)

private theorem move50216 : moveTest 50216 = true := by kernel_check_true
private theorem target50216 : target (flat 50216) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50217 : moveTest 50217 = true := by kernel_check_true
private theorem target50217 : target (flat 50217) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50218 : moveTest 50218 = true := by kernel_check_true
private theorem target50218 : target (flat 50218) = 17113 := of_decide_eq_true (by kernel_check_true)


theorem moves23 (a : ℕ) (lo : 50211 ≤ a) (hi : a < 50219) :
    CheckedAddress a := by
  have choice : a = 50211 ∨ a = 50212 ∨ a = 50213 ∨ a = 50214 ∨ a = 50215 ∨ a = 50216 ∨ a = 50217 ∨ a = 50218 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50211]
    exact ⟨move50211, price17116⟩
  · unfold CheckedAddress
    rw [target50212]
    exact ⟨move50212, price17116⟩
  · unfold CheckedAddress
    rw [target50213]
    exact ⟨move50213, price17118⟩
  · unfold CheckedAddress
    rw [target50214]
    exact ⟨move50214, price17110⟩
  · unfold CheckedAddress
    rw [target50215]
    exact ⟨move50215, price17130⟩
  · unfold CheckedAddress
    rw [target50216]
    exact ⟨move50216, price17123⟩
  · unfold CheckedAddress
    rw [target50217]
    exact ⟨move50217, price17129⟩
  · unfold CheckedAddress
    rw [target50218]
    exact ⟨move50218, price17113⟩

end Levine.RankThreeLowCharts.Chart245
