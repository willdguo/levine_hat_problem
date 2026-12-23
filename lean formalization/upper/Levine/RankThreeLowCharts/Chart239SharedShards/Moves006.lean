import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48488 : moveTest 48488 = true := by kernel_check_true
private theorem target48488 : target (flat 48488) = 16982 := of_decide_eq_true (by kernel_check_true)

private theorem move48489 : moveTest 48489 = true := by kernel_check_true
private theorem target48489 : target (flat 48489) = 16958 := of_decide_eq_true (by kernel_check_true)

private theorem move48490 : moveTest 48490 = true := by kernel_check_true
private theorem target48490 : target (flat 48490) = 16992 := of_decide_eq_true (by kernel_check_true)

private theorem move48491 : moveTest 48491 = true := by kernel_check_true
private theorem target48491 : target (flat 48491) = 16953 := of_decide_eq_true (by kernel_check_true)

private theorem move48492 : moveTest 48492 = true := by kernel_check_true
private theorem target48492 : target (flat 48492) = 16992 := of_decide_eq_true (by kernel_check_true)

private theorem move48493 : moveTest 48493 = true := by kernel_check_true
private theorem target48493 : target (flat 48493) = 16998 := of_decide_eq_true (by kernel_check_true)

private theorem move48494 : moveTest 48494 = true := by kernel_check_true
private theorem target48494 : target (flat 48494) = 16982 := of_decide_eq_true (by kernel_check_true)

private theorem move48495 : moveTest 48495 = true := by kernel_check_true
private theorem target48495 : target (flat 48495) = 16958 := of_decide_eq_true (by kernel_check_true)

private theorem move48496 : moveTest 48496 = true := by kernel_check_true
private theorem target48496 : target (flat 48496) = 16982 := of_decide_eq_true (by kernel_check_true)

private theorem move48497 : moveTest 48497 = true := by kernel_check_true
private theorem target48497 : target (flat 48497) = 16958 := of_decide_eq_true (by kernel_check_true)

private theorem move48498 : moveTest 48498 = true := by kernel_check_true
private theorem target48498 : target (flat 48498) = 16998 := of_decide_eq_true (by kernel_check_true)

private theorem move48499 : moveTest 48499 = true := by kernel_check_true
private theorem target48499 : target (flat 48499) = 17007 := of_decide_eq_true (by kernel_check_true)

private theorem move48500 : moveTest 48500 = true := by kernel_check_true
private theorem target48500 : target (flat 48500) = 17007 := of_decide_eq_true (by kernel_check_true)

private theorem move48501 : moveTest 48501 = true := by kernel_check_true
private theorem target48501 : target (flat 48501) = 17007 := of_decide_eq_true (by kernel_check_true)

private theorem move48502 : moveTest 48502 = true := by kernel_check_true
private theorem target48502 : target (flat 48502) = 17007 := of_decide_eq_true (by kernel_check_true)

private theorem move48503 : moveTest 48503 = true := by kernel_check_true
private theorem target48503 : target (flat 48503) = 16943 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 48488 ≤ a) (hi : a < 48504) :
    CheckedAddress a := by
  have choice : a = 48488 ∨ a = 48489 ∨ a = 48490 ∨ a = 48491 ∨ a = 48492 ∨ a = 48493 ∨ a = 48494 ∨ a = 48495 ∨ a = 48496 ∨ a = 48497 ∨ a = 48498 ∨ a = 48499 ∨ a = 48500 ∨ a = 48501 ∨ a = 48502 ∨ a = 48503 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48488]
    exact ⟨move48488, price16982⟩
  · unfold CheckedAddress
    rw [target48489]
    exact ⟨move48489, price16958⟩
  · unfold CheckedAddress
    rw [target48490]
    exact ⟨move48490, price16992⟩
  · unfold CheckedAddress
    rw [target48491]
    exact ⟨move48491, price16953⟩
  · unfold CheckedAddress
    rw [target48492]
    exact ⟨move48492, price16992⟩
  · unfold CheckedAddress
    rw [target48493]
    exact ⟨move48493, price16998⟩
  · unfold CheckedAddress
    rw [target48494]
    exact ⟨move48494, price16982⟩
  · unfold CheckedAddress
    rw [target48495]
    exact ⟨move48495, price16958⟩
  · unfold CheckedAddress
    rw [target48496]
    exact ⟨move48496, price16982⟩
  · unfold CheckedAddress
    rw [target48497]
    exact ⟨move48497, price16958⟩
  · unfold CheckedAddress
    rw [target48498]
    exact ⟨move48498, price16998⟩
  · unfold CheckedAddress
    rw [target48499]
    exact ⟨move48499, price17007⟩
  · unfold CheckedAddress
    rw [target48500]
    exact ⟨move48500, price17007⟩
  · unfold CheckedAddress
    rw [target48501]
    exact ⟨move48501, price17007⟩
  · unfold CheckedAddress
    rw [target48502]
    exact ⟨move48502, price17007⟩
  · unfold CheckedAddress
    rw [target48503]
    exact ⟨move48503, price16943⟩

end Levine.RankThreeLowCharts.Chart239
