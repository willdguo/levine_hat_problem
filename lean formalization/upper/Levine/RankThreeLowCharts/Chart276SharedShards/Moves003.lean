import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56587 : moveTest 56587 = true := by kernel_check_true
private theorem target56587 : target (flat 56587) = 18723 := of_decide_eq_true (by kernel_check_true)

private theorem move56588 : moveTest 56588 = true := by kernel_check_true
private theorem target56588 : target (flat 56588) = 18774 := of_decide_eq_true (by kernel_check_true)

private theorem move56589 : moveTest 56589 = true := by kernel_check_true
private theorem target56589 : target (flat 56589) = 18759 := of_decide_eq_true (by kernel_check_true)

private theorem move56590 : moveTest 56590 = true := by kernel_check_true
private theorem target56590 : target (flat 56590) = 18738 := of_decide_eq_true (by kernel_check_true)

private theorem move56591 : moveTest 56591 = true := by kernel_check_true
private theorem target56591 : target (flat 56591) = 18729 := of_decide_eq_true (by kernel_check_true)

private theorem move56592 : moveTest 56592 = true := by kernel_check_true
private theorem target56592 : target (flat 56592) = 18769 := of_decide_eq_true (by kernel_check_true)

private theorem move56593 : moveTest 56593 = true := by kernel_check_true
private theorem target56593 : target (flat 56593) = 18724 := of_decide_eq_true (by kernel_check_true)

private theorem move56594 : moveTest 56594 = true := by kernel_check_true
private theorem target56594 : target (flat 56594) = 18721 := of_decide_eq_true (by kernel_check_true)

private theorem move56595 : moveTest 56595 = true := by kernel_check_true
private theorem target56595 : target (flat 56595) = 18750 := of_decide_eq_true (by kernel_check_true)

private theorem move56596 : moveTest 56596 = true := by kernel_check_true
private theorem target56596 : target (flat 56596) = 18743 := of_decide_eq_true (by kernel_check_true)

private theorem move56597 : moveTest 56597 = true := by kernel_check_true
private theorem target56597 : target (flat 56597) = 18716 := of_decide_eq_true (by kernel_check_true)

private theorem move56598 : moveTest 56598 = true := by kernel_check_true
private theorem target56598 : target (flat 56598) = 18755 := of_decide_eq_true (by kernel_check_true)

private theorem move56599 : moveTest 56599 = true := by kernel_check_true
private theorem target56599 : target (flat 56599) = 18796 := of_decide_eq_true (by kernel_check_true)

private theorem move56600 : moveTest 56600 = true := by kernel_check_true
private theorem target56600 : target (flat 56600) = 18793 := of_decide_eq_true (by kernel_check_true)

private theorem move56601 : moveTest 56601 = true := by kernel_check_true
private theorem target56601 : target (flat 56601) = 18794 := of_decide_eq_true (by kernel_check_true)

private theorem move56602 : moveTest 56602 = true := by kernel_check_true
private theorem target56602 : target (flat 56602) = 18750 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 56587 ≤ a) (hi : a < 56603) :
    CheckedAddress a := by
  have choice : a = 56587 ∨ a = 56588 ∨ a = 56589 ∨ a = 56590 ∨ a = 56591 ∨ a = 56592 ∨ a = 56593 ∨ a = 56594 ∨ a = 56595 ∨ a = 56596 ∨ a = 56597 ∨ a = 56598 ∨ a = 56599 ∨ a = 56600 ∨ a = 56601 ∨ a = 56602 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56587]
    exact ⟨move56587, price18723⟩
  · unfold CheckedAddress
    rw [target56588]
    exact ⟨move56588, price18774⟩
  · unfold CheckedAddress
    rw [target56589]
    exact ⟨move56589, price18759⟩
  · unfold CheckedAddress
    rw [target56590]
    exact ⟨move56590, price18738⟩
  · unfold CheckedAddress
    rw [target56591]
    exact ⟨move56591, price18729⟩
  · unfold CheckedAddress
    rw [target56592]
    exact ⟨move56592, price18769⟩
  · unfold CheckedAddress
    rw [target56593]
    exact ⟨move56593, price18724⟩
  · unfold CheckedAddress
    rw [target56594]
    exact ⟨move56594, price18721⟩
  · unfold CheckedAddress
    rw [target56595]
    exact ⟨move56595, price18750⟩
  · unfold CheckedAddress
    rw [target56596]
    exact ⟨move56596, price18743⟩
  · unfold CheckedAddress
    rw [target56597]
    exact ⟨move56597, price18716⟩
  · unfold CheckedAddress
    rw [target56598]
    exact ⟨move56598, price18755⟩
  · unfold CheckedAddress
    rw [target56599]
    exact ⟨move56599, price18796⟩
  · unfold CheckedAddress
    rw [target56600]
    exact ⟨move56600, price18793⟩
  · unfold CheckedAddress
    rw [target56601]
    exact ⟨move56601, price18794⟩
  · unfold CheckedAddress
    rw [target56602]
    exact ⟨move56602, price18750⟩

end Levine.RankThreeLowCharts.Chart276
