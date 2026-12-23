import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98538 : moveTest 98538 = true := by kernel_check_true
private theorem target98538 : target (flat 98538) = 41954 := of_decide_eq_true (by kernel_check_true)

private theorem move98539 : moveTest 98539 = true := by kernel_check_true
private theorem target98539 : target (flat 98539) = 41955 := of_decide_eq_true (by kernel_check_true)

private theorem move98540 : moveTest 98540 = true := by kernel_check_true
private theorem target98540 : target (flat 98540) = 41922 := of_decide_eq_true (by kernel_check_true)

private theorem move98541 : moveTest 98541 = true := by kernel_check_true
private theorem target98541 : target (flat 98541) = 41923 := of_decide_eq_true (by kernel_check_true)

private theorem move98542 : moveTest 98542 = true := by kernel_check_true
private theorem target98542 : target (flat 98542) = 41930 := of_decide_eq_true (by kernel_check_true)

private theorem move98543 : moveTest 98543 = true := by kernel_check_true
private theorem target98543 : target (flat 98543) = 41931 := of_decide_eq_true (by kernel_check_true)

private theorem move98544 : moveTest 98544 = true := by kernel_check_true
private theorem target98544 : target (flat 98544) = 41949 := of_decide_eq_true (by kernel_check_true)

private theorem move98545 : moveTest 98545 = true := by kernel_check_true
private theorem target98545 : target (flat 98545) = 41950 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 98538 ≤ a) (hi : a < 98546) :
    CheckedAddress a := by
  have choice : a = 98538 ∨ a = 98539 ∨ a = 98540 ∨ a = 98541 ∨ a = 98542 ∨ a = 98543 ∨ a = 98544 ∨ a = 98545 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98538]
    exact ⟨move98538, price41954⟩
  · unfold CheckedAddress
    rw [target98539]
    exact ⟨move98539, price41955⟩
  · unfold CheckedAddress
    rw [target98540]
    exact ⟨move98540, price41922⟩
  · unfold CheckedAddress
    rw [target98541]
    exact ⟨move98541, price41923⟩
  · unfold CheckedAddress
    rw [target98542]
    exact ⟨move98542, price41930⟩
  · unfold CheckedAddress
    rw [target98543]
    exact ⟨move98543, price41931⟩
  · unfold CheckedAddress
    rw [target98544]
    exact ⟨move98544, price41949⟩
  · unfold CheckedAddress
    rw [target98545]
    exact ⟨move98545, price41950⟩

end Levine.RankThreeLowCharts.Chart826
