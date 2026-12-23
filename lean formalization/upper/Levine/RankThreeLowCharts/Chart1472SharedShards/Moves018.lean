import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115027 : moveTest 115027 = true := by kernel_check_true
private theorem target115027 : target (flat 115027) = 50195 := of_decide_eq_true (by kernel_check_true)

private theorem move115028 : moveTest 115028 = true := by kernel_check_true
private theorem target115028 : target (flat 115028) = 50160 := of_decide_eq_true (by kernel_check_true)

private theorem move115029 : moveTest 115029 = true := by kernel_check_true
private theorem target115029 : target (flat 115029) = 50150 := of_decide_eq_true (by kernel_check_true)

private theorem move115030 : moveTest 115030 = true := by kernel_check_true
private theorem target115030 : target (flat 115030) = 50164 := of_decide_eq_true (by kernel_check_true)

private theorem move115031 : moveTest 115031 = true := by kernel_check_true
private theorem target115031 : target (flat 115031) = 50155 := of_decide_eq_true (by kernel_check_true)

private theorem move115032 : moveTest 115032 = true := by kernel_check_true
private theorem target115032 : target (flat 115032) = 50158 := of_decide_eq_true (by kernel_check_true)

private theorem move115033 : moveTest 115033 = true := by kernel_check_true
private theorem target115033 : target (flat 115033) = 50148 := of_decide_eq_true (by kernel_check_true)

private theorem move115034 : moveTest 115034 = true := by kernel_check_true
private theorem target115034 : target (flat 115034) = 50162 := of_decide_eq_true (by kernel_check_true)

private theorem move115035 : moveTest 115035 = true := by kernel_check_true
private theorem target115035 : target (flat 115035) = 50153 := of_decide_eq_true (by kernel_check_true)

private theorem move115036 : moveTest 115036 = true := by kernel_check_true
private theorem target115036 : target (flat 115036) = 50139 := of_decide_eq_true (by kernel_check_true)

private theorem move115037 : moveTest 115037 = true := by kernel_check_true
private theorem target115037 : target (flat 115037) = 50140 := of_decide_eq_true (by kernel_check_true)

private theorem move115038 : moveTest 115038 = true := by kernel_check_true
private theorem target115038 : target (flat 115038) = 50140 := of_decide_eq_true (by kernel_check_true)

private theorem move115039 : moveTest 115039 = true := by kernel_check_true
private theorem target115039 : target (flat 115039) = 50139 := of_decide_eq_true (by kernel_check_true)

private theorem move115040 : moveTest 115040 = true := by kernel_check_true
private theorem target115040 : target (flat 115040) = 50138 := of_decide_eq_true (by kernel_check_true)

private theorem move115041 : moveTest 115041 = true := by kernel_check_true
private theorem target115041 : target (flat 115041) = 50138 := of_decide_eq_true (by kernel_check_true)

private theorem move115042 : moveTest 115042 = true := by kernel_check_true
private theorem target115042 : target (flat 115042) = 50194 := of_decide_eq_true (by kernel_check_true)

theorem moves18 (a : ℕ) (lo : 115027 ≤ a) (hi : a < 115043) :
    CheckedAddress a := by
  have choice : a = 115027 ∨ a = 115028 ∨ a = 115029 ∨ a = 115030 ∨ a = 115031 ∨ a = 115032 ∨ a = 115033 ∨ a = 115034 ∨ a = 115035 ∨ a = 115036 ∨ a = 115037 ∨ a = 115038 ∨ a = 115039 ∨ a = 115040 ∨ a = 115041 ∨ a = 115042 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115027]
    exact ⟨move115027, price50195⟩
  · unfold CheckedAddress
    rw [target115028]
    exact ⟨move115028, price50160⟩
  · unfold CheckedAddress
    rw [target115029]
    exact ⟨move115029, price50150⟩
  · unfold CheckedAddress
    rw [target115030]
    exact ⟨move115030, price50164⟩
  · unfold CheckedAddress
    rw [target115031]
    exact ⟨move115031, price50155⟩
  · unfold CheckedAddress
    rw [target115032]
    exact ⟨move115032, price50158⟩
  · unfold CheckedAddress
    rw [target115033]
    exact ⟨move115033, price50148⟩
  · unfold CheckedAddress
    rw [target115034]
    exact ⟨move115034, price50162⟩
  · unfold CheckedAddress
    rw [target115035]
    exact ⟨move115035, price50153⟩
  · unfold CheckedAddress
    rw [target115036]
    exact ⟨move115036, price50139⟩
  · unfold CheckedAddress
    rw [target115037]
    exact ⟨move115037, price50140⟩
  · unfold CheckedAddress
    rw [target115038]
    exact ⟨move115038, price50140⟩
  · unfold CheckedAddress
    rw [target115039]
    exact ⟨move115039, price50139⟩
  · unfold CheckedAddress
    rw [target115040]
    exact ⟨move115040, price50138⟩
  · unfold CheckedAddress
    rw [target115041]
    exact ⟨move115041, price50138⟩
  · unfold CheckedAddress
    rw [target115042]
    exact ⟨move115042, price50194⟩

end Levine.RankThreeLowCharts.Chart1472
