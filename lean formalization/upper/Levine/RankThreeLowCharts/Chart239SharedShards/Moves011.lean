import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48568 : moveTest 48568 = true := by kernel_check_true
private theorem target48568 : target (flat 48568) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48569 : moveTest 48569 = true := by kernel_check_true
private theorem target48569 : target (flat 48569) = 16960 := of_decide_eq_true (by kernel_check_true)

private theorem move48570 : moveTest 48570 = true := by kernel_check_true
private theorem target48570 : target (flat 48570) = 16969 := of_decide_eq_true (by kernel_check_true)

private theorem move48571 : moveTest 48571 = true := by kernel_check_true
private theorem target48571 : target (flat 48571) = 16989 := of_decide_eq_true (by kernel_check_true)

private theorem move48572 : moveTest 48572 = true := by kernel_check_true
private theorem target48572 : target (flat 48572) = 16968 := of_decide_eq_true (by kernel_check_true)

private theorem move48573 : moveTest 48573 = true := by kernel_check_true
private theorem target48573 : target (flat 48573) = 16952 := of_decide_eq_true (by kernel_check_true)

private theorem move48574 : moveTest 48574 = true := by kernel_check_true
private theorem target48574 : target (flat 48574) = 16991 := of_decide_eq_true (by kernel_check_true)

private theorem move48575 : moveTest 48575 = true := by kernel_check_true
private theorem target48575 : target (flat 48575) = 17006 := of_decide_eq_true (by kernel_check_true)

private theorem move48576 : moveTest 48576 = true := by kernel_check_true
private theorem target48576 : target (flat 48576) = 17004 := of_decide_eq_true (by kernel_check_true)

private theorem move48577 : moveTest 48577 = true := by kernel_check_true
private theorem target48577 : target (flat 48577) = 16949 := of_decide_eq_true (by kernel_check_true)

private theorem move48578 : moveTest 48578 = true := by kernel_check_true
private theorem target48578 : target (flat 48578) = 16963 := of_decide_eq_true (by kernel_check_true)

private theorem move48579 : moveTest 48579 = true := by kernel_check_true
private theorem target48579 : target (flat 48579) = 16986 := of_decide_eq_true (by kernel_check_true)

private theorem move48580 : moveTest 48580 = true := by kernel_check_true
private theorem target48580 : target (flat 48580) = 17000 := of_decide_eq_true (by kernel_check_true)

private theorem move48581 : moveTest 48581 = true := by kernel_check_true
private theorem target48581 : target (flat 48581) = 17003 := of_decide_eq_true (by kernel_check_true)

private theorem move48582 : moveTest 48582 = true := by kernel_check_true
private theorem target48582 : target (flat 48582) = 16967 := of_decide_eq_true (by kernel_check_true)

private theorem move48583 : moveTest 48583 = true := by kernel_check_true
private theorem target48583 : target (flat 48583) = 16947 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 48568 ≤ a) (hi : a < 48584) :
    CheckedAddress a := by
  have choice : a = 48568 ∨ a = 48569 ∨ a = 48570 ∨ a = 48571 ∨ a = 48572 ∨ a = 48573 ∨ a = 48574 ∨ a = 48575 ∨ a = 48576 ∨ a = 48577 ∨ a = 48578 ∨ a = 48579 ∨ a = 48580 ∨ a = 48581 ∨ a = 48582 ∨ a = 48583 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48568]
    exact ⟨move48568, price16961⟩
  · unfold CheckedAddress
    rw [target48569]
    exact ⟨move48569, price16960⟩
  · unfold CheckedAddress
    rw [target48570]
    exact ⟨move48570, price16969⟩
  · unfold CheckedAddress
    rw [target48571]
    exact ⟨move48571, price16989⟩
  · unfold CheckedAddress
    rw [target48572]
    exact ⟨move48572, price16968⟩
  · unfold CheckedAddress
    rw [target48573]
    exact ⟨move48573, price16952⟩
  · unfold CheckedAddress
    rw [target48574]
    exact ⟨move48574, price16991⟩
  · unfold CheckedAddress
    rw [target48575]
    exact ⟨move48575, price17006⟩
  · unfold CheckedAddress
    rw [target48576]
    exact ⟨move48576, price17004⟩
  · unfold CheckedAddress
    rw [target48577]
    exact ⟨move48577, price16949⟩
  · unfold CheckedAddress
    rw [target48578]
    exact ⟨move48578, price16963⟩
  · unfold CheckedAddress
    rw [target48579]
    exact ⟨move48579, price16986⟩
  · unfold CheckedAddress
    rw [target48580]
    exact ⟨move48580, price17000⟩
  · unfold CheckedAddress
    rw [target48581]
    exact ⟨move48581, price17003⟩
  · unfold CheckedAddress
    rw [target48582]
    exact ⟨move48582, price16967⟩
  · unfold CheckedAddress
    rw [target48583]
    exact ⟨move48583, price16947⟩

end Levine.RankThreeLowCharts.Chart239
