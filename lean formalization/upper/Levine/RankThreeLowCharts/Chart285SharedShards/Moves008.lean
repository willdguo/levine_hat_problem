import Levine.RankThreeLowCharts.Chart285SharedShards.Input
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart285SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart285
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57391 : moveTest 57391 = true := by kernel_check_true
private theorem target57391 : target (flat 57391) = 19007 := of_decide_eq_true (by kernel_check_true)

private theorem move57392 : moveTest 57392 = true := by kernel_check_true
private theorem target57392 : target (flat 57392) = 19016 := of_decide_eq_true (by kernel_check_true)

private theorem move57393 : moveTest 57393 = true := by kernel_check_true
private theorem target57393 : target (flat 57393) = 19007 := of_decide_eq_true (by kernel_check_true)

private theorem move57394 : moveTest 57394 = true := by kernel_check_true
private theorem target57394 : target (flat 57394) = 19016 := of_decide_eq_true (by kernel_check_true)

private theorem move57395 : moveTest 57395 = true := by kernel_check_true
private theorem target57395 : target (flat 57395) = 19026 := of_decide_eq_true (by kernel_check_true)

private theorem move57396 : moveTest 57396 = true := by kernel_check_true
private theorem target57396 : target (flat 57396) = 19026 := of_decide_eq_true (by kernel_check_true)

private theorem move57397 : moveTest 57397 = true := by kernel_check_true
private theorem target57397 : target (flat 57397) = 18993 := of_decide_eq_true (by kernel_check_true)

private theorem move57398 : moveTest 57398 = true := by kernel_check_true
private theorem target57398 : target (flat 57398) = 18993 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 57391 ≤ a) (hi : a < 57399) :
    CheckedAddress a := by
  have choice : a = 57391 ∨ a = 57392 ∨ a = 57393 ∨ a = 57394 ∨ a = 57395 ∨ a = 57396 ∨ a = 57397 ∨ a = 57398 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57391]
    exact ⟨move57391, price19007⟩
  · unfold CheckedAddress
    rw [target57392]
    exact ⟨move57392, price19016⟩
  · unfold CheckedAddress
    rw [target57393]
    exact ⟨move57393, price19007⟩
  · unfold CheckedAddress
    rw [target57394]
    exact ⟨move57394, price19016⟩
  · unfold CheckedAddress
    rw [target57395]
    exact ⟨move57395, price19026⟩
  · unfold CheckedAddress
    rw [target57396]
    exact ⟨move57396, price19026⟩
  · unfold CheckedAddress
    rw [target57397]
    exact ⟨move57397, price18993⟩
  · unfold CheckedAddress
    rw [target57398]
    exact ⟨move57398, price18993⟩

end Levine.RankThreeLowCharts.Chart285
