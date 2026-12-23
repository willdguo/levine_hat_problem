import Levine.RankThreeLowCharts.Chart560SharedShards.Input
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart560SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart560
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84107 : moveTest 84107 = true := by kernel_check_true
private theorem target84107 : target (flat 84107) = 33210 := of_decide_eq_true (by kernel_check_true)

private theorem move84108 : moveTest 84108 = true := by kernel_check_true
private theorem target84108 : target (flat 84108) = 33209 := of_decide_eq_true (by kernel_check_true)

private theorem move84109 : moveTest 84109 = true := by kernel_check_true
private theorem target84109 : target (flat 84109) = 33213 := of_decide_eq_true (by kernel_check_true)

private theorem move84110 : moveTest 84110 = true := by kernel_check_true
private theorem target84110 : target (flat 84110) = 33194 := of_decide_eq_true (by kernel_check_true)

private theorem move84111 : moveTest 84111 = true := by kernel_check_true
private theorem target84111 : target (flat 84111) = 33211 := of_decide_eq_true (by kernel_check_true)

private theorem move84112 : moveTest 84112 = true := by kernel_check_true
private theorem target84112 : target (flat 84112) = 33175 := of_decide_eq_true (by kernel_check_true)

private theorem move84113 : moveTest 84113 = true := by kernel_check_true
private theorem target84113 : target (flat 84113) = 33183 := of_decide_eq_true (by kernel_check_true)

private theorem move84114 : moveTest 84114 = true := by kernel_check_true
private theorem target84114 : target (flat 84114) = 33202 := of_decide_eq_true (by kernel_check_true)

private theorem move84115 : moveTest 84115 = true := by kernel_check_true
private theorem target84115 : target (flat 84115) = 33206 := of_decide_eq_true (by kernel_check_true)

private theorem move84116 : moveTest 84116 = true := by kernel_check_true
private theorem target84116 : target (flat 84116) = 33203 := of_decide_eq_true (by kernel_check_true)

private theorem move84117 : moveTest 84117 = true := by kernel_check_true
private theorem target84117 : target (flat 84117) = 33207 := of_decide_eq_true (by kernel_check_true)

private theorem move84118 : moveTest 84118 = true := by kernel_check_true
private theorem target84118 : target (flat 84118) = 33223 := of_decide_eq_true (by kernel_check_true)

private theorem move84119 : moveTest 84119 = true := by kernel_check_true
private theorem target84119 : target (flat 84119) = 33229 := of_decide_eq_true (by kernel_check_true)

private theorem move84120 : moveTest 84120 = true := by kernel_check_true
private theorem target84120 : target (flat 84120) = 33173 := of_decide_eq_true (by kernel_check_true)

private theorem move84121 : moveTest 84121 = true := by kernel_check_true
private theorem target84121 : target (flat 84121) = 33174 := of_decide_eq_true (by kernel_check_true)

private theorem move84122 : moveTest 84122 = true := by kernel_check_true
private theorem target84122 : target (flat 84122) = 33165 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 84107 ≤ a) (hi : a < 84123) :
    CheckedAddress a := by
  have choice : a = 84107 ∨ a = 84108 ∨ a = 84109 ∨ a = 84110 ∨ a = 84111 ∨ a = 84112 ∨ a = 84113 ∨ a = 84114 ∨ a = 84115 ∨ a = 84116 ∨ a = 84117 ∨ a = 84118 ∨ a = 84119 ∨ a = 84120 ∨ a = 84121 ∨ a = 84122 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84107]
    exact ⟨move84107, price33210⟩
  · unfold CheckedAddress
    rw [target84108]
    exact ⟨move84108, price33209⟩
  · unfold CheckedAddress
    rw [target84109]
    exact ⟨move84109, price33213⟩
  · unfold CheckedAddress
    rw [target84110]
    exact ⟨move84110, price33194⟩
  · unfold CheckedAddress
    rw [target84111]
    exact ⟨move84111, price33211⟩
  · unfold CheckedAddress
    rw [target84112]
    exact ⟨move84112, price33175⟩
  · unfold CheckedAddress
    rw [target84113]
    exact ⟨move84113, price33183⟩
  · unfold CheckedAddress
    rw [target84114]
    exact ⟨move84114, price33202⟩
  · unfold CheckedAddress
    rw [target84115]
    exact ⟨move84115, price33206⟩
  · unfold CheckedAddress
    rw [target84116]
    exact ⟨move84116, price33203⟩
  · unfold CheckedAddress
    rw [target84117]
    exact ⟨move84117, price33207⟩
  · unfold CheckedAddress
    rw [target84118]
    exact ⟨move84118, price33223⟩
  · unfold CheckedAddress
    rw [target84119]
    exact ⟨move84119, price33229⟩
  · unfold CheckedAddress
    rw [target84120]
    exact ⟨move84120, price33173⟩
  · unfold CheckedAddress
    rw [target84121]
    exact ⟨move84121, price33174⟩
  · unfold CheckedAddress
    rw [target84122]
    exact ⟨move84122, price33165⟩

end Levine.RankThreeLowCharts.Chart560
