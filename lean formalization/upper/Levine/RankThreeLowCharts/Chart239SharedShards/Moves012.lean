import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48584 : moveTest 48584 = true := by kernel_check_true
private theorem target48584 : target (flat 48584) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48585 : moveTest 48585 = true := by kernel_check_true
private theorem target48585 : target (flat 48585) = 16947 := of_decide_eq_true (by kernel_check_true)

private theorem move48586 : moveTest 48586 = true := by kernel_check_true
private theorem target48586 : target (flat 48586) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48587 : moveTest 48587 = true := by kernel_check_true
private theorem target48587 : target (flat 48587) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48588 : moveTest 48588 = true := by kernel_check_true
private theorem target48588 : target (flat 48588) = 16945 := of_decide_eq_true (by kernel_check_true)

private theorem move48589 : moveTest 48589 = true := by kernel_check_true
private theorem target48589 : target (flat 48589) = 16933 := of_decide_eq_true (by kernel_check_true)

private theorem move48590 : moveTest 48590 = true := by kernel_check_true
private theorem target48590 : target (flat 48590) = 16959 := of_decide_eq_true (by kernel_check_true)

private theorem move48591 : moveTest 48591 = true := by kernel_check_true
private theorem target48591 : target (flat 48591) = 16945 := of_decide_eq_true (by kernel_check_true)

private theorem move48592 : moveTest 48592 = true := by kernel_check_true
private theorem target48592 : target (flat 48592) = 16959 := of_decide_eq_true (by kernel_check_true)

private theorem move48593 : moveTest 48593 = true := by kernel_check_true
private theorem target48593 : target (flat 48593) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48594 : moveTest 48594 = true := by kernel_check_true
private theorem target48594 : target (flat 48594) = 16969 := of_decide_eq_true (by kernel_check_true)

private theorem move48595 : moveTest 48595 = true := by kernel_check_true
private theorem target48595 : target (flat 48595) = 16989 := of_decide_eq_true (by kernel_check_true)

private theorem move48596 : moveTest 48596 = true := by kernel_check_true
private theorem target48596 : target (flat 48596) = 16968 := of_decide_eq_true (by kernel_check_true)

private theorem move48597 : moveTest 48597 = true := by kernel_check_true
private theorem target48597 : target (flat 48597) = 16952 := of_decide_eq_true (by kernel_check_true)

private theorem move48598 : moveTest 48598 = true := by kernel_check_true
private theorem target48598 : target (flat 48598) = 16991 := of_decide_eq_true (by kernel_check_true)

private theorem move48599 : moveTest 48599 = true := by kernel_check_true
private theorem target48599 : target (flat 48599) = 17004 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 48584 ≤ a) (hi : a < 48600) :
    CheckedAddress a := by
  have choice : a = 48584 ∨ a = 48585 ∨ a = 48586 ∨ a = 48587 ∨ a = 48588 ∨ a = 48589 ∨ a = 48590 ∨ a = 48591 ∨ a = 48592 ∨ a = 48593 ∨ a = 48594 ∨ a = 48595 ∨ a = 48596 ∨ a = 48597 ∨ a = 48598 ∨ a = 48599 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48584]
    exact ⟨move48584, price16961⟩
  · unfold CheckedAddress
    rw [target48585]
    exact ⟨move48585, price16947⟩
  · unfold CheckedAddress
    rw [target48586]
    exact ⟨move48586, price16962⟩
  · unfold CheckedAddress
    rw [target48587]
    exact ⟨move48587, price16962⟩
  · unfold CheckedAddress
    rw [target48588]
    exact ⟨move48588, price16945⟩
  · unfold CheckedAddress
    rw [target48589]
    exact ⟨move48589, price16933⟩
  · unfold CheckedAddress
    rw [target48590]
    exact ⟨move48590, price16959⟩
  · unfold CheckedAddress
    rw [target48591]
    exact ⟨move48591, price16945⟩
  · unfold CheckedAddress
    rw [target48592]
    exact ⟨move48592, price16959⟩
  · unfold CheckedAddress
    rw [target48593]
    exact ⟨move48593, price16961⟩
  · unfold CheckedAddress
    rw [target48594]
    exact ⟨move48594, price16969⟩
  · unfold CheckedAddress
    rw [target48595]
    exact ⟨move48595, price16989⟩
  · unfold CheckedAddress
    rw [target48596]
    exact ⟨move48596, price16968⟩
  · unfold CheckedAddress
    rw [target48597]
    exact ⟨move48597, price16952⟩
  · unfold CheckedAddress
    rw [target48598]
    exact ⟨move48598, price16991⟩
  · unfold CheckedAddress
    rw [target48599]
    exact ⟨move48599, price17004⟩

end Levine.RankThreeLowCharts.Chart239
