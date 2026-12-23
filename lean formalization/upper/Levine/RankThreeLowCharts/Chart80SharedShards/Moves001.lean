import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29402 : moveTest 29402 = true := by kernel_check_true
private theorem target29402 : target (flat 29402) = 8416 := of_decide_eq_true (by kernel_check_true)

private theorem move29403 : moveTest 29403 = true := by kernel_check_true
private theorem target29403 : target (flat 29403) = 8389 := of_decide_eq_true (by kernel_check_true)

private theorem move29404 : moveTest 29404 = true := by kernel_check_true
private theorem target29404 : target (flat 29404) = 8428 := of_decide_eq_true (by kernel_check_true)

private theorem move29405 : moveTest 29405 = true := by kernel_check_true
private theorem target29405 : target (flat 29405) = 8416 := of_decide_eq_true (by kernel_check_true)

private theorem move29406 : moveTest 29406 = true := by kernel_check_true
private theorem target29406 : target (flat 29406) = 8419 := of_decide_eq_true (by kernel_check_true)

private theorem move29407 : moveTest 29407 = true := by kernel_check_true
private theorem target29407 : target (flat 29407) = 8419 := of_decide_eq_true (by kernel_check_true)

private theorem move29408 : moveTest 29408 = true := by kernel_check_true
private theorem target29408 : target (flat 29408) = 8394 := of_decide_eq_true (by kernel_check_true)

private theorem move29409 : moveTest 29409 = true := by kernel_check_true
private theorem target29409 : target (flat 29409) = 8433 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 29402 ≤ a) (hi : a < 29410) :
    CheckedAddress a := by
  have choice : a = 29402 ∨ a = 29403 ∨ a = 29404 ∨ a = 29405 ∨ a = 29406 ∨ a = 29407 ∨ a = 29408 ∨ a = 29409 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29402]
    exact ⟨move29402, price8416⟩
  · unfold CheckedAddress
    rw [target29403]
    exact ⟨move29403, price8389⟩
  · unfold CheckedAddress
    rw [target29404]
    exact ⟨move29404, price8428⟩
  · unfold CheckedAddress
    rw [target29405]
    exact ⟨move29405, price8416⟩
  · unfold CheckedAddress
    rw [target29406]
    exact ⟨move29406, price8419⟩
  · unfold CheckedAddress
    rw [target29407]
    exact ⟨move29407, price8419⟩
  · unfold CheckedAddress
    rw [target29408]
    exact ⟨move29408, price8394⟩
  · unfold CheckedAddress
    rw [target29409]
    exact ⟨move29409, price8433⟩

end Levine.RankThreeLowCharts.Chart80
