import Levine.RankThreeLowCharts.Chart1018SharedShards.Input
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1018SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart1018
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move104256 : moveTest 104256 = true := by kernel_check_true
private theorem target104256 : target (flat 104256) = 44998 := of_decide_eq_true (by kernel_check_true)

private theorem move104257 : moveTest 104257 = true := by kernel_check_true
private theorem target104257 : target (flat 104257) = 44998 := of_decide_eq_true (by kernel_check_true)

private theorem move104258 : moveTest 104258 = true := by kernel_check_true
private theorem target104258 : target (flat 104258) = 44997 := of_decide_eq_true (by kernel_check_true)

private theorem move104259 : moveTest 104259 = true := by kernel_check_true
private theorem target104259 : target (flat 104259) = 44999 := of_decide_eq_true (by kernel_check_true)

private theorem move104260 : moveTest 104260 = true := by kernel_check_true
private theorem target104260 : target (flat 104260) = 44996 := of_decide_eq_true (by kernel_check_true)

private theorem move104261 : moveTest 104261 = true := by kernel_check_true
private theorem target104261 : target (flat 104261) = 44997 := of_decide_eq_true (by kernel_check_true)

private theorem move104262 : moveTest 104262 = true := by kernel_check_true
private theorem target104262 : target (flat 104262) = 44963 := of_decide_eq_true (by kernel_check_true)

private theorem move104263 : moveTest 104263 = true := by kernel_check_true
private theorem target104263 : target (flat 104263) = 44967 := of_decide_eq_true (by kernel_check_true)

private theorem move104264 : moveTest 104264 = true := by kernel_check_true
private theorem target104264 : target (flat 104264) = 44985 := of_decide_eq_true (by kernel_check_true)

private theorem move104265 : moveTest 104265 = true := by kernel_check_true
private theorem target104265 : target (flat 104265) = 44985 := of_decide_eq_true (by kernel_check_true)

private theorem move104266 : moveTest 104266 = true := by kernel_check_true
private theorem target104266 : target (flat 104266) = 44965 := of_decide_eq_true (by kernel_check_true)

private theorem move104267 : moveTest 104267 = true := by kernel_check_true
private theorem target104267 : target (flat 104267) = 44966 := of_decide_eq_true (by kernel_check_true)

private theorem move104268 : moveTest 104268 = true := by kernel_check_true
private theorem target104268 : target (flat 104268) = 44977 := of_decide_eq_true (by kernel_check_true)

private theorem move104269 : moveTest 104269 = true := by kernel_check_true
private theorem target104269 : target (flat 104269) = 45005 := of_decide_eq_true (by kernel_check_true)

private theorem move104270 : moveTest 104270 = true := by kernel_check_true
private theorem target104270 : target (flat 104270) = 45003 := of_decide_eq_true (by kernel_check_true)

private theorem move104271 : moveTest 104271 = true := by kernel_check_true
private theorem target104271 : target (flat 104271) = 45002 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 104256 ≤ a) (hi : a < 104272) :
    CheckedAddress a := by
  have choice : a = 104256 ∨ a = 104257 ∨ a = 104258 ∨ a = 104259 ∨ a = 104260 ∨ a = 104261 ∨ a = 104262 ∨ a = 104263 ∨ a = 104264 ∨ a = 104265 ∨ a = 104266 ∨ a = 104267 ∨ a = 104268 ∨ a = 104269 ∨ a = 104270 ∨ a = 104271 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target104256]
    exact ⟨move104256, price44998⟩
  · unfold CheckedAddress
    rw [target104257]
    exact ⟨move104257, price44998⟩
  · unfold CheckedAddress
    rw [target104258]
    exact ⟨move104258, price44997⟩
  · unfold CheckedAddress
    rw [target104259]
    exact ⟨move104259, price44999⟩
  · unfold CheckedAddress
    rw [target104260]
    exact ⟨move104260, price44996⟩
  · unfold CheckedAddress
    rw [target104261]
    exact ⟨move104261, price44997⟩
  · unfold CheckedAddress
    rw [target104262]
    exact ⟨move104262, price44963⟩
  · unfold CheckedAddress
    rw [target104263]
    exact ⟨move104263, price44967⟩
  · unfold CheckedAddress
    rw [target104264]
    exact ⟨move104264, price44985⟩
  · unfold CheckedAddress
    rw [target104265]
    exact ⟨move104265, price44985⟩
  · unfold CheckedAddress
    rw [target104266]
    exact ⟨move104266, price44965⟩
  · unfold CheckedAddress
    rw [target104267]
    exact ⟨move104267, price44966⟩
  · unfold CheckedAddress
    rw [target104268]
    exact ⟨move104268, price44977⟩
  · unfold CheckedAddress
    rw [target104269]
    exact ⟨move104269, price45005⟩
  · unfold CheckedAddress
    rw [target104270]
    exact ⟨move104270, price45003⟩
  · unfold CheckedAddress
    rw [target104271]
    exact ⟨move104271, price45002⟩

end Levine.RankThreeLowCharts.Chart1018
