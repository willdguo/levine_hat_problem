import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50219 : moveTest 50219 = true := by kernel_check_true
private theorem target50219 : target (flat 50219) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50220 : moveTest 50220 = true := by kernel_check_true
private theorem target50220 : target (flat 50220) = 17118 := of_decide_eq_true (by kernel_check_true)

private theorem move50221 : moveTest 50221 = true := by kernel_check_true
private theorem target50221 : target (flat 50221) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50222 : moveTest 50222 = true := by kernel_check_true
private theorem target50222 : target (flat 50222) = 17130 := of_decide_eq_true (by kernel_check_true)

private theorem move50223 : moveTest 50223 = true := by kernel_check_true
private theorem target50223 : target (flat 50223) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50224 : moveTest 50224 = true := by kernel_check_true
private theorem target50224 : target (flat 50224) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50225 : moveTest 50225 = true := by kernel_check_true
private theorem target50225 : target (flat 50225) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50226 : moveTest 50226 = true := by kernel_check_true
private theorem target50226 : target (flat 50226) = 17127 := of_decide_eq_true (by kernel_check_true)


theorem moves24 (a : ℕ) (lo : 50219 ≤ a) (hi : a < 50227) :
    CheckedAddress a := by
  have choice : a = 50219 ∨ a = 50220 ∨ a = 50221 ∨ a = 50222 ∨ a = 50223 ∨ a = 50224 ∨ a = 50225 ∨ a = 50226 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50219]
    exact ⟨move50219, price17127⟩
  · unfold CheckedAddress
    rw [target50220]
    exact ⟨move50220, price17118⟩
  · unfold CheckedAddress
    rw [target50221]
    exact ⟨move50221, price17110⟩
  · unfold CheckedAddress
    rw [target50222]
    exact ⟨move50222, price17130⟩
  · unfold CheckedAddress
    rw [target50223]
    exact ⟨move50223, price17123⟩
  · unfold CheckedAddress
    rw [target50224]
    exact ⟨move50224, price17129⟩
  · unfold CheckedAddress
    rw [target50225]
    exact ⟨move50225, price17113⟩
  · unfold CheckedAddress
    rw [target50226]
    exact ⟨move50226, price17127⟩

end Levine.RankThreeLowCharts.Chart245
