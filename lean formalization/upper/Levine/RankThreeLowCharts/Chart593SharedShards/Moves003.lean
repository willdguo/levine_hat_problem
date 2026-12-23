import Levine.RankThreeLowCharts.Chart593SharedShards.Input
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart593SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart593
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move86197 : moveTest 86197 = true := by kernel_check_true
private theorem target86197 : target (flat 86197) = 34839 := of_decide_eq_true (by kernel_check_true)

private theorem move86198 : moveTest 86198 = true := by kernel_check_true
private theorem target86198 : target (flat 86198) = 34837 := of_decide_eq_true (by kernel_check_true)

private theorem move86199 : moveTest 86199 = true := by kernel_check_true
private theorem target86199 : target (flat 86199) = 34862 := of_decide_eq_true (by kernel_check_true)

private theorem move86200 : moveTest 86200 = true := by kernel_check_true
private theorem target86200 : target (flat 86200) = 34874 := of_decide_eq_true (by kernel_check_true)

private theorem move86201 : moveTest 86201 = true := by kernel_check_true
private theorem target86201 : target (flat 86201) = 34861 := of_decide_eq_true (by kernel_check_true)

private theorem move86202 : moveTest 86202 = true := by kernel_check_true
private theorem target86202 : target (flat 86202) = 34838 := of_decide_eq_true (by kernel_check_true)

private theorem move86203 : moveTest 86203 = true := by kernel_check_true
private theorem target86203 : target (flat 86203) = 34863 := of_decide_eq_true (by kernel_check_true)

private theorem move86204 : moveTest 86204 = true := by kernel_check_true
private theorem target86204 : target (flat 86204) = 34840 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 86197 ≤ a) (hi : a < 86205) :
    CheckedAddress a := by
  have choice : a = 86197 ∨ a = 86198 ∨ a = 86199 ∨ a = 86200 ∨ a = 86201 ∨ a = 86202 ∨ a = 86203 ∨ a = 86204 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target86197]
    exact ⟨move86197, price34839⟩
  · unfold CheckedAddress
    rw [target86198]
    exact ⟨move86198, price34837⟩
  · unfold CheckedAddress
    rw [target86199]
    exact ⟨move86199, price34862⟩
  · unfold CheckedAddress
    rw [target86200]
    exact ⟨move86200, price34874⟩
  · unfold CheckedAddress
    rw [target86201]
    exact ⟨move86201, price34861⟩
  · unfold CheckedAddress
    rw [target86202]
    exact ⟨move86202, price34838⟩
  · unfold CheckedAddress
    rw [target86203]
    exact ⟨move86203, price34863⟩
  · unfold CheckedAddress
    rw [target86204]
    exact ⟨move86204, price34840⟩

end Levine.RankThreeLowCharts.Chart593
