import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67194 : moveTest 67194 = true := by kernel_check_true
private theorem target67194 : target (flat 67194) = 23751 := of_decide_eq_true (by kernel_check_true)

private theorem move67195 : moveTest 67195 = true := by kernel_check_true
private theorem target67195 : target (flat 67195) = 23738 := of_decide_eq_true (by kernel_check_true)

private theorem move67196 : moveTest 67196 = true := by kernel_check_true
private theorem target67196 : target (flat 67196) = 23773 := of_decide_eq_true (by kernel_check_true)

private theorem move67197 : moveTest 67197 = true := by kernel_check_true
private theorem target67197 : target (flat 67197) = 23761 := of_decide_eq_true (by kernel_check_true)

private theorem move67198 : moveTest 67198 = true := by kernel_check_true
private theorem target67198 : target (flat 67198) = 23784 := of_decide_eq_true (by kernel_check_true)

private theorem move67199 : moveTest 67199 = true := by kernel_check_true
private theorem target67199 : target (flat 67199) = 23789 := of_decide_eq_true (by kernel_check_true)

private theorem move67200 : moveTest 67200 = true := by kernel_check_true
private theorem target67200 : target (flat 67200) = 23782 := of_decide_eq_true (by kernel_check_true)

private theorem move67201 : moveTest 67201 = true := by kernel_check_true
private theorem target67201 : target (flat 67201) = 23760 := of_decide_eq_true (by kernel_check_true)

private theorem move67202 : moveTest 67202 = true := by kernel_check_true
private theorem target67202 : target (flat 67202) = 23766 := of_decide_eq_true (by kernel_check_true)

private theorem move67203 : moveTest 67203 = true := by kernel_check_true
private theorem target67203 : target (flat 67203) = 23779 := of_decide_eq_true (by kernel_check_true)

private theorem move67204 : moveTest 67204 = true := by kernel_check_true
private theorem target67204 : target (flat 67204) = 23756 := of_decide_eq_true (by kernel_check_true)

private theorem move67205 : moveTest 67205 = true := by kernel_check_true
private theorem target67205 : target (flat 67205) = 23745 := of_decide_eq_true (by kernel_check_true)

private theorem move67206 : moveTest 67206 = true := by kernel_check_true
private theorem target67206 : target (flat 67206) = 23792 := of_decide_eq_true (by kernel_check_true)

private theorem move67207 : moveTest 67207 = true := by kernel_check_true
private theorem target67207 : target (flat 67207) = 23744 := of_decide_eq_true (by kernel_check_true)

private theorem move67208 : moveTest 67208 = true := by kernel_check_true
private theorem target67208 : target (flat 67208) = 23788 := of_decide_eq_true (by kernel_check_true)

private theorem move67209 : moveTest 67209 = true := by kernel_check_true
private theorem target67209 : target (flat 67209) = 23781 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 67194 ≤ a) (hi : a < 67210) :
    CheckedAddress a := by
  have choice : a = 67194 ∨ a = 67195 ∨ a = 67196 ∨ a = 67197 ∨ a = 67198 ∨ a = 67199 ∨ a = 67200 ∨ a = 67201 ∨ a = 67202 ∨ a = 67203 ∨ a = 67204 ∨ a = 67205 ∨ a = 67206 ∨ a = 67207 ∨ a = 67208 ∨ a = 67209 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67194]
    exact ⟨move67194, price23751⟩
  · unfold CheckedAddress
    rw [target67195]
    exact ⟨move67195, price23738⟩
  · unfold CheckedAddress
    rw [target67196]
    exact ⟨move67196, price23773⟩
  · unfold CheckedAddress
    rw [target67197]
    exact ⟨move67197, price23761⟩
  · unfold CheckedAddress
    rw [target67198]
    exact ⟨move67198, price23784⟩
  · unfold CheckedAddress
    rw [target67199]
    exact ⟨move67199, price23789⟩
  · unfold CheckedAddress
    rw [target67200]
    exact ⟨move67200, price23782⟩
  · unfold CheckedAddress
    rw [target67201]
    exact ⟨move67201, price23760⟩
  · unfold CheckedAddress
    rw [target67202]
    exact ⟨move67202, price23766⟩
  · unfold CheckedAddress
    rw [target67203]
    exact ⟨move67203, price23779⟩
  · unfold CheckedAddress
    rw [target67204]
    exact ⟨move67204, price23756⟩
  · unfold CheckedAddress
    rw [target67205]
    exact ⟨move67205, price23745⟩
  · unfold CheckedAddress
    rw [target67206]
    exact ⟨move67206, price23792⟩
  · unfold CheckedAddress
    rw [target67207]
    exact ⟨move67207, price23744⟩
  · unfold CheckedAddress
    rw [target67208]
    exact ⟨move67208, price23788⟩
  · unfold CheckedAddress
    rw [target67209]
    exact ⟨move67209, price23781⟩

end Levine.RankThreeLowCharts.Chart405
