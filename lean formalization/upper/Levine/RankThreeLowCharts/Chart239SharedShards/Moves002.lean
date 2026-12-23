import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48424 : moveTest 48424 = true := by kernel_check_true
private theorem target48424 : target (flat 48424) = 16962 := of_decide_eq_true (by kernel_check_true)

private theorem move48425 : moveTest 48425 = true := by kernel_check_true
private theorem target48425 : target (flat 48425) = 16945 := of_decide_eq_true (by kernel_check_true)

private theorem move48426 : moveTest 48426 = true := by kernel_check_true
private theorem target48426 : target (flat 48426) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48427 : moveTest 48427 = true := by kernel_check_true
private theorem target48427 : target (flat 48427) = 16960 := of_decide_eq_true (by kernel_check_true)

private theorem move48428 : moveTest 48428 = true := by kernel_check_true
private theorem target48428 : target (flat 48428) = 16946 := of_decide_eq_true (by kernel_check_true)

private theorem move48429 : moveTest 48429 = true := by kernel_check_true
private theorem target48429 : target (flat 48429) = 16933 := of_decide_eq_true (by kernel_check_true)

private theorem move48430 : moveTest 48430 = true := by kernel_check_true
private theorem target48430 : target (flat 48430) = 16960 := of_decide_eq_true (by kernel_check_true)

private theorem move48431 : moveTest 48431 = true := by kernel_check_true
private theorem target48431 : target (flat 48431) = 16947 := of_decide_eq_true (by kernel_check_true)

private theorem move48432 : moveTest 48432 = true := by kernel_check_true
private theorem target48432 : target (flat 48432) = 16961 := of_decide_eq_true (by kernel_check_true)

private theorem move48433 : moveTest 48433 = true := by kernel_check_true
private theorem target48433 : target (flat 48433) = 16959 := of_decide_eq_true (by kernel_check_true)

private theorem move48434 : moveTest 48434 = true := by kernel_check_true
private theorem target48434 : target (flat 48434) = 16974 := of_decide_eq_true (by kernel_check_true)

private theorem move48435 : moveTest 48435 = true := by kernel_check_true
private theorem target48435 : target (flat 48435) = 16994 := of_decide_eq_true (by kernel_check_true)

private theorem move48436 : moveTest 48436 = true := by kernel_check_true
private theorem target48436 : target (flat 48436) = 16972 := of_decide_eq_true (by kernel_check_true)

private theorem move48437 : moveTest 48437 = true := by kernel_check_true
private theorem target48437 : target (flat 48437) = 16954 := of_decide_eq_true (by kernel_check_true)

private theorem move48438 : moveTest 48438 = true := by kernel_check_true
private theorem target48438 : target (flat 48438) = 16993 := of_decide_eq_true (by kernel_check_true)

private theorem move48439 : moveTest 48439 = true := by kernel_check_true
private theorem target48439 : target (flat 48439) = 17010 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 48424 ≤ a) (hi : a < 48440) :
    CheckedAddress a := by
  have choice : a = 48424 ∨ a = 48425 ∨ a = 48426 ∨ a = 48427 ∨ a = 48428 ∨ a = 48429 ∨ a = 48430 ∨ a = 48431 ∨ a = 48432 ∨ a = 48433 ∨ a = 48434 ∨ a = 48435 ∨ a = 48436 ∨ a = 48437 ∨ a = 48438 ∨ a = 48439 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48424]
    exact ⟨move48424, price16962⟩
  · unfold CheckedAddress
    rw [target48425]
    exact ⟨move48425, price16945⟩
  · unfold CheckedAddress
    rw [target48426]
    exact ⟨move48426, price16961⟩
  · unfold CheckedAddress
    rw [target48427]
    exact ⟨move48427, price16960⟩
  · unfold CheckedAddress
    rw [target48428]
    exact ⟨move48428, price16946⟩
  · unfold CheckedAddress
    rw [target48429]
    exact ⟨move48429, price16933⟩
  · unfold CheckedAddress
    rw [target48430]
    exact ⟨move48430, price16960⟩
  · unfold CheckedAddress
    rw [target48431]
    exact ⟨move48431, price16947⟩
  · unfold CheckedAddress
    rw [target48432]
    exact ⟨move48432, price16961⟩
  · unfold CheckedAddress
    rw [target48433]
    exact ⟨move48433, price16959⟩
  · unfold CheckedAddress
    rw [target48434]
    exact ⟨move48434, price16974⟩
  · unfold CheckedAddress
    rw [target48435]
    exact ⟨move48435, price16994⟩
  · unfold CheckedAddress
    rw [target48436]
    exact ⟨move48436, price16972⟩
  · unfold CheckedAddress
    rw [target48437]
    exact ⟨move48437, price16954⟩
  · unfold CheckedAddress
    rw [target48438]
    exact ⟨move48438, price16993⟩
  · unfold CheckedAddress
    rw [target48439]
    exact ⟨move48439, price17010⟩

end Levine.RankThreeLowCharts.Chart239
