import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104240 : moveTest 104240 = true := by kernel_check_true
private theorem target104240 : target (flat 104240) = 44987 := of_decide_eq_true (by kernel_check_true)

private theorem move104241 : moveTest 104241 = true := by kernel_check_true
private theorem target104241 : target (flat 104241) = 45015 := of_decide_eq_true (by kernel_check_true)

private theorem move104242 : moveTest 104242 = true := by kernel_check_true
private theorem target104242 : target (flat 104242) = 45017 := of_decide_eq_true (by kernel_check_true)

private theorem move104243 : moveTest 104243 = true := by kernel_check_true
private theorem target104243 : target (flat 104243) = 44987 := of_decide_eq_true (by kernel_check_true)

private theorem move104244 : moveTest 104244 = true := by kernel_check_true
private theorem target104244 : target (flat 104244) = 44967 := of_decide_eq_true (by kernel_check_true)

private theorem move104245 : moveTest 104245 = true := by kernel_check_true
private theorem target104245 : target (flat 104245) = 44963 := of_decide_eq_true (by kernel_check_true)

private theorem move104246 : moveTest 104246 = true := by kernel_check_true
private theorem target104246 : target (flat 104246) = 45008 := of_decide_eq_true (by kernel_check_true)

private theorem move104247 : moveTest 104247 = true := by kernel_check_true
private theorem target104247 : target (flat 104247) = 45007 := of_decide_eq_true (by kernel_check_true)

private theorem move104248 : moveTest 104248 = true := by kernel_check_true
private theorem target104248 : target (flat 104248) = 45007 := of_decide_eq_true (by kernel_check_true)

private theorem move104249 : moveTest 104249 = true := by kernel_check_true
private theorem target104249 : target (flat 104249) = 44999 := of_decide_eq_true (by kernel_check_true)

private theorem move104250 : moveTest 104250 = true := by kernel_check_true
private theorem target104250 : target (flat 104250) = 44995 := of_decide_eq_true (by kernel_check_true)

private theorem move104251 : moveTest 104251 = true := by kernel_check_true
private theorem target104251 : target (flat 104251) = 44994 := of_decide_eq_true (by kernel_check_true)

private theorem move104252 : moveTest 104252 = true := by kernel_check_true
private theorem target104252 : target (flat 104252) = 44996 := of_decide_eq_true (by kernel_check_true)

private theorem move104253 : moveTest 104253 = true := by kernel_check_true
private theorem target104253 : target (flat 104253) = 44995 := of_decide_eq_true (by kernel_check_true)

private theorem move104254 : moveTest 104254 = true := by kernel_check_true
private theorem target104254 : target (flat 104254) = 44994 := of_decide_eq_true (by kernel_check_true)

private theorem move104255 : moveTest 104255 = true := by kernel_check_true
private theorem target104255 : target (flat 104255) = 45008 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 104240 ≤ a) (hi : a < 104256) :
    CheckedAddress a := by
  have choice : a = 104240 ∨ a = 104241 ∨ a = 104242 ∨ a = 104243 ∨ a = 104244 ∨ a = 104245 ∨ a = 104246 ∨ a = 104247 ∨ a = 104248 ∨ a = 104249 ∨ a = 104250 ∨ a = 104251 ∨ a = 104252 ∨ a = 104253 ∨ a = 104254 ∨ a = 104255 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104240]
    exact ⟨move104240, price44987⟩
  · unfold CheckedAddress
    rw [target104241]
    exact ⟨move104241, price45015⟩
  · unfold CheckedAddress
    rw [target104242]
    exact ⟨move104242, price45017⟩
  · unfold CheckedAddress
    rw [target104243]
    exact ⟨move104243, price44987⟩
  · unfold CheckedAddress
    rw [target104244]
    exact ⟨move104244, price44967⟩
  · unfold CheckedAddress
    rw [target104245]
    exact ⟨move104245, price44963⟩
  · unfold CheckedAddress
    rw [target104246]
    exact ⟨move104246, price45008⟩
  · unfold CheckedAddress
    rw [target104247]
    exact ⟨move104247, price45007⟩
  · unfold CheckedAddress
    rw [target104248]
    exact ⟨move104248, price45007⟩
  · unfold CheckedAddress
    rw [target104249]
    exact ⟨move104249, price44999⟩
  · unfold CheckedAddress
    rw [target104250]
    exact ⟨move104250, price44995⟩
  · unfold CheckedAddress
    rw [target104251]
    exact ⟨move104251, price44994⟩
  · unfold CheckedAddress
    rw [target104252]
    exact ⟨move104252, price44996⟩
  · unfold CheckedAddress
    rw [target104253]
    exact ⟨move104253, price44995⟩
  · unfold CheckedAddress
    rw [target104254]
    exact ⟨move104254, price44994⟩
  · unfold CheckedAddress
    rw [target104255]
    exact ⟨move104255, price45008⟩

end Levine.RankThreeLowCharts.Chart1018
