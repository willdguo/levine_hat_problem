import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29490 : moveTest 29490 = true := by kernel_check_true
private theorem target29490 : target (flat 29490) = 8404 := of_decide_eq_true (by kernel_check_true)

private theorem move29491 : moveTest 29491 = true := by kernel_check_true
private theorem target29491 : target (flat 29491) = 8404 := of_decide_eq_true (by kernel_check_true)

private theorem move29492 : moveTest 29492 = true := by kernel_check_true
private theorem target29492 : target (flat 29492) = 8386 := of_decide_eq_true (by kernel_check_true)

private theorem move29493 : moveTest 29493 = true := by kernel_check_true
private theorem target29493 : target (flat 29493) = 8408 := of_decide_eq_true (by kernel_check_true)

private theorem move29494 : moveTest 29494 = true := by kernel_check_true
private theorem target29494 : target (flat 29494) = 8386 := of_decide_eq_true (by kernel_check_true)

private theorem move29495 : moveTest 29495 = true := by kernel_check_true
private theorem target29495 : target (flat 29495) = 8408 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 29490 ≤ a) (hi : a < 29496) :
    CheckedAddress a := by
  have choice : a = 29490 ∨ a = 29491 ∨ a = 29492 ∨ a = 29493 ∨ a = 29494 ∨ a = 29495 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29490]
    exact ⟨move29490, price8404⟩
  · unfold CheckedAddress
    rw [target29491]
    exact ⟨move29491, price8404⟩
  · unfold CheckedAddress
    rw [target29492]
    exact ⟨move29492, price8386⟩
  · unfold CheckedAddress
    rw [target29493]
    exact ⟨move29493, price8408⟩
  · unfold CheckedAddress
    rw [target29494]
    exact ⟨move29494, price8386⟩
  · unfold CheckedAddress
    rw [target29495]
    exact ⟨move29495, price8408⟩

end Levine.RankThreeLowCharts.Chart80
