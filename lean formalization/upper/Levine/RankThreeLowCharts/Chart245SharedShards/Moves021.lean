import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50195 : moveTest 50195 = true := by kernel_check_true
private theorem target50195 : target (flat 50195) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50196 : moveTest 50196 = true := by kernel_check_true
private theorem target50196 : target (flat 50196) = 17111 := of_decide_eq_true (by kernel_check_true)

private theorem move50197 : moveTest 50197 = true := by kernel_check_true
private theorem target50197 : target (flat 50197) = 17127 := of_decide_eq_true (by kernel_check_true)

private theorem move50198 : moveTest 50198 = true := by kernel_check_true
private theorem target50198 : target (flat 50198) = 17126 := of_decide_eq_true (by kernel_check_true)

private theorem move50199 : moveTest 50199 = true := by kernel_check_true
private theorem target50199 : target (flat 50199) = 17116 := of_decide_eq_true (by kernel_check_true)

private theorem move50200 : moveTest 50200 = true := by kernel_check_true
private theorem target50200 : target (flat 50200) = 17115 := of_decide_eq_true (by kernel_check_true)

private theorem move50201 : moveTest 50201 = true := by kernel_check_true
private theorem target50201 : target (flat 50201) = 17111 := of_decide_eq_true (by kernel_check_true)

private theorem move50202 : moveTest 50202 = true := by kernel_check_true
private theorem target50202 : target (flat 50202) = 17127 := of_decide_eq_true (by kernel_check_true)


theorem moves21 (a : ℕ) (lo : 50195 ≤ a) (hi : a < 50203) :
    CheckedAddress a := by
  have choice : a = 50195 ∨ a = 50196 ∨ a = 50197 ∨ a = 50198 ∨ a = 50199 ∨ a = 50200 ∨ a = 50201 ∨ a = 50202 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50195]
    exact ⟨move50195, price17113⟩
  · unfold CheckedAddress
    rw [target50196]
    exact ⟨move50196, price17111⟩
  · unfold CheckedAddress
    rw [target50197]
    exact ⟨move50197, price17127⟩
  · unfold CheckedAddress
    rw [target50198]
    exact ⟨move50198, price17126⟩
  · unfold CheckedAddress
    rw [target50199]
    exact ⟨move50199, price17116⟩
  · unfold CheckedAddress
    rw [target50200]
    exact ⟨move50200, price17115⟩
  · unfold CheckedAddress
    rw [target50201]
    exact ⟨move50201, price17111⟩
  · unfold CheckedAddress
    rw [target50202]
    exact ⟨move50202, price17127⟩

end Levine.RankThreeLowCharts.Chart245
