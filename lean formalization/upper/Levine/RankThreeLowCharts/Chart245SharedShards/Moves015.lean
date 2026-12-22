import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50147 : moveTest 50147 = true := by kernel_check_true
private theorem target50147 : target (flat 50147) = 17130 := of_decide_eq_true (by kernel_check_true)

private theorem move50148 : moveTest 50148 = true := by kernel_check_true
private theorem target50148 : target (flat 50148) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50149 : moveTest 50149 = true := by kernel_check_true
private theorem target50149 : target (flat 50149) = 17122 := of_decide_eq_true (by kernel_check_true)

private theorem move50150 : moveTest 50150 = true := by kernel_check_true
private theorem target50150 : target (flat 50150) = 17110 := of_decide_eq_true (by kernel_check_true)

private theorem move50151 : moveTest 50151 = true := by kernel_check_true
private theorem target50151 : target (flat 50151) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50152 : moveTest 50152 = true := by kernel_check_true
private theorem target50152 : target (flat 50152) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50153 : moveTest 50153 = true := by kernel_check_true
private theorem target50153 : target (flat 50153) = 17130 := of_decide_eq_true (by kernel_check_true)

private theorem move50154 : moveTest 50154 = true := by kernel_check_true
private theorem target50154 : target (flat 50154) = 17123 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 50147 ≤ a) (hi : a < 50155) :
    CheckedAddress a := by
  have choice : a = 50147 ∨ a = 50148 ∨ a = 50149 ∨ a = 50150 ∨ a = 50151 ∨ a = 50152 ∨ a = 50153 ∨ a = 50154 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50147]
    exact ⟨move50147, price17130⟩
  · unfold CheckedAddress
    rw [target50148]
    exact ⟨move50148, price17123⟩
  · unfold CheckedAddress
    rw [target50149]
    exact ⟨move50149, price17122⟩
  · unfold CheckedAddress
    rw [target50150]
    exact ⟨move50150, price17110⟩
  · unfold CheckedAddress
    rw [target50151]
    exact ⟨move50151, price17129⟩
  · unfold CheckedAddress
    rw [target50152]
    exact ⟨move50152, price17113⟩
  · unfold CheckedAddress
    rw [target50153]
    exact ⟨move50153, price17130⟩
  · unfold CheckedAddress
    rw [target50154]
    exact ⟨move50154, price17123⟩

end Levine.RankThreeLowCharts.Chart245
