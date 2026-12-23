import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48552 : moveTest 48552 = true := by kernel_check_true
private theorem target48552 : target (flat 48552) = 16971 := of_decide_eq_true (by kernel_check_true)

private theorem move48553 : moveTest 48553 = true := by kernel_check_true
private theorem target48553 : target (flat 48553) = 16971 := of_decide_eq_true (by kernel_check_true)

private theorem move48554 : moveTest 48554 = true := by kernel_check_true
private theorem target48554 : target (flat 48554) = 16938 := of_decide_eq_true (by kernel_check_true)

private theorem move48555 : moveTest 48555 = true := by kernel_check_true
private theorem target48555 : target (flat 48555) = 16970 := of_decide_eq_true (by kernel_check_true)

private theorem move48556 : moveTest 48556 = true := by kernel_check_true
private theorem target48556 : target (flat 48556) = 16979 := of_decide_eq_true (by kernel_check_true)

private theorem move48557 : moveTest 48557 = true := by kernel_check_true
private theorem target48557 : target (flat 48557) = 16981 := of_decide_eq_true (by kernel_check_true)

private theorem move48558 : moveTest 48558 = true := by kernel_check_true
private theorem target48558 : target (flat 48558) = 16981 := of_decide_eq_true (by kernel_check_true)

private theorem move48559 : moveTest 48559 = true := by kernel_check_true
private theorem target48559 : target (flat 48559) = 16970 := of_decide_eq_true (by kernel_check_true)

private theorem move48560 : moveTest 48560 = true := by kernel_check_true
private theorem target48560 : target (flat 48560) = 16979 := of_decide_eq_true (by kernel_check_true)

private theorem move48561 : moveTest 48561 = true := by kernel_check_true
private theorem target48561 : target (flat 48561) = 16935 := of_decide_eq_true (by kernel_check_true)

private theorem move48562 : moveTest 48562 = true := by kernel_check_true
private theorem target48562 : target (flat 48562) = 16964 := of_decide_eq_true (by kernel_check_true)

private theorem move48563 : moveTest 48563 = true := by kernel_check_true
private theorem target48563 : target (flat 48563) = 16976 := of_decide_eq_true (by kernel_check_true)

private theorem move48564 : moveTest 48564 = true := by kernel_check_true
private theorem target48564 : target (flat 48564) = 16964 := of_decide_eq_true (by kernel_check_true)

private theorem move48565 : moveTest 48565 = true := by kernel_check_true
private theorem target48565 : target (flat 48565) = 16976 := of_decide_eq_true (by kernel_check_true)

private theorem move48566 : moveTest 48566 = true := by kernel_check_true
private theorem target48566 : target (flat 48566) = 16967 := of_decide_eq_true (by kernel_check_true)

private theorem move48567 : moveTest 48567 = true := by kernel_check_true
private theorem target48567 : target (flat 48567) = 16967 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 48552 ≤ a) (hi : a < 48568) :
    CheckedAddress a := by
  have choice : a = 48552 ∨ a = 48553 ∨ a = 48554 ∨ a = 48555 ∨ a = 48556 ∨ a = 48557 ∨ a = 48558 ∨ a = 48559 ∨ a = 48560 ∨ a = 48561 ∨ a = 48562 ∨ a = 48563 ∨ a = 48564 ∨ a = 48565 ∨ a = 48566 ∨ a = 48567 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48552]
    exact ⟨move48552, price16971⟩
  · unfold CheckedAddress
    rw [target48553]
    exact ⟨move48553, price16971⟩
  · unfold CheckedAddress
    rw [target48554]
    exact ⟨move48554, price16938⟩
  · unfold CheckedAddress
    rw [target48555]
    exact ⟨move48555, price16970⟩
  · unfold CheckedAddress
    rw [target48556]
    exact ⟨move48556, price16979⟩
  · unfold CheckedAddress
    rw [target48557]
    exact ⟨move48557, price16981⟩
  · unfold CheckedAddress
    rw [target48558]
    exact ⟨move48558, price16981⟩
  · unfold CheckedAddress
    rw [target48559]
    exact ⟨move48559, price16970⟩
  · unfold CheckedAddress
    rw [target48560]
    exact ⟨move48560, price16979⟩
  · unfold CheckedAddress
    rw [target48561]
    exact ⟨move48561, price16935⟩
  · unfold CheckedAddress
    rw [target48562]
    exact ⟨move48562, price16964⟩
  · unfold CheckedAddress
    rw [target48563]
    exact ⟨move48563, price16976⟩
  · unfold CheckedAddress
    rw [target48564]
    exact ⟨move48564, price16964⟩
  · unfold CheckedAddress
    rw [target48565]
    exact ⟨move48565, price16976⟩
  · unfold CheckedAddress
    rw [target48566]
    exact ⟨move48566, price16967⟩
  · unfold CheckedAddress
    rw [target48567]
    exact ⟨move48567, price16967⟩

end Levine.RankThreeLowCharts.Chart239
