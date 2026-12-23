import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48536 : moveTest 48536 = true := by kernel_check_true
private theorem target48536 : target (flat 48536) = 17004 := of_decide_eq_true (by kernel_check_true)

private theorem move48537 : moveTest 48537 = true := by kernel_check_true
private theorem target48537 : target (flat 48537) = 16991 := of_decide_eq_true (by kernel_check_true)

private theorem move48538 : moveTest 48538 = true := by kernel_check_true
private theorem target48538 : target (flat 48538) = 16952 := of_decide_eq_true (by kernel_check_true)

private theorem move48539 : moveTest 48539 = true := by kernel_check_true
private theorem target48539 : target (flat 48539) = 16989 := of_decide_eq_true (by kernel_check_true)

private theorem move48540 : moveTest 48540 = true := by kernel_check_true
private theorem target48540 : target (flat 48540) = 16968 := of_decide_eq_true (by kernel_check_true)

private theorem move48541 : moveTest 48541 = true := by kernel_check_true
private theorem target48541 : target (flat 48541) = 17004 := of_decide_eq_true (by kernel_check_true)

private theorem move48542 : moveTest 48542 = true := by kernel_check_true
private theorem target48542 : target (flat 48542) = 17006 := of_decide_eq_true (by kernel_check_true)

private theorem move48543 : moveTest 48543 = true := by kernel_check_true
private theorem target48543 : target (flat 48543) = 16938 := of_decide_eq_true (by kernel_check_true)

private theorem move48544 : moveTest 48544 = true := by kernel_check_true
private theorem target48544 : target (flat 48544) = 16981 := of_decide_eq_true (by kernel_check_true)

private theorem move48545 : moveTest 48545 = true := by kernel_check_true
private theorem target48545 : target (flat 48545) = 16979 := of_decide_eq_true (by kernel_check_true)

private theorem move48546 : moveTest 48546 = true := by kernel_check_true
private theorem target48546 : target (flat 48546) = 16970 := of_decide_eq_true (by kernel_check_true)

private theorem move48547 : moveTest 48547 = true := by kernel_check_true
private theorem target48547 : target (flat 48547) = 16979 := of_decide_eq_true (by kernel_check_true)

private theorem move48548 : moveTest 48548 = true := by kernel_check_true
private theorem target48548 : target (flat 48548) = 16970 := of_decide_eq_true (by kernel_check_true)

private theorem move48549 : moveTest 48549 = true := by kernel_check_true
private theorem target48549 : target (flat 48549) = 16981 := of_decide_eq_true (by kernel_check_true)

private theorem move48550 : moveTest 48550 = true := by kernel_check_true
private theorem target48550 : target (flat 48550) = 16959 := of_decide_eq_true (by kernel_check_true)

private theorem move48551 : moveTest 48551 = true := by kernel_check_true
private theorem target48551 : target (flat 48551) = 16959 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 48536 ≤ a) (hi : a < 48552) :
    CheckedAddress a := by
  have choice : a = 48536 ∨ a = 48537 ∨ a = 48538 ∨ a = 48539 ∨ a = 48540 ∨ a = 48541 ∨ a = 48542 ∨ a = 48543 ∨ a = 48544 ∨ a = 48545 ∨ a = 48546 ∨ a = 48547 ∨ a = 48548 ∨ a = 48549 ∨ a = 48550 ∨ a = 48551 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48536]
    exact ⟨move48536, price17004⟩
  · unfold CheckedAddress
    rw [target48537]
    exact ⟨move48537, price16991⟩
  · unfold CheckedAddress
    rw [target48538]
    exact ⟨move48538, price16952⟩
  · unfold CheckedAddress
    rw [target48539]
    exact ⟨move48539, price16989⟩
  · unfold CheckedAddress
    rw [target48540]
    exact ⟨move48540, price16968⟩
  · unfold CheckedAddress
    rw [target48541]
    exact ⟨move48541, price17004⟩
  · unfold CheckedAddress
    rw [target48542]
    exact ⟨move48542, price17006⟩
  · unfold CheckedAddress
    rw [target48543]
    exact ⟨move48543, price16938⟩
  · unfold CheckedAddress
    rw [target48544]
    exact ⟨move48544, price16981⟩
  · unfold CheckedAddress
    rw [target48545]
    exact ⟨move48545, price16979⟩
  · unfold CheckedAddress
    rw [target48546]
    exact ⟨move48546, price16970⟩
  · unfold CheckedAddress
    rw [target48547]
    exact ⟨move48547, price16979⟩
  · unfold CheckedAddress
    rw [target48548]
    exact ⟨move48548, price16970⟩
  · unfold CheckedAddress
    rw [target48549]
    exact ⟨move48549, price16981⟩
  · unfold CheckedAddress
    rw [target48550]
    exact ⟨move48550, price16959⟩
  · unfold CheckedAddress
    rw [target48551]
    exact ⟨move48551, price16959⟩

end Levine.RankThreeLowCharts.Chart239
