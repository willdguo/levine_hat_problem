import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29394 : moveTest 29394 = true := by kernel_check_true
private theorem target29394 : target (flat 29394) = 8413 := of_decide_eq_true (by kernel_check_true)

private theorem move29395 : moveTest 29395 = true := by kernel_check_true
private theorem target29395 : target (flat 29395) = 8413 := of_decide_eq_true (by kernel_check_true)

private theorem move29396 : moveTest 29396 = true := by kernel_check_true
private theorem target29396 : target (flat 29396) = 8422 := of_decide_eq_true (by kernel_check_true)

private theorem move29397 : moveTest 29397 = true := by kernel_check_true
private theorem target29397 : target (flat 29397) = 8422 := of_decide_eq_true (by kernel_check_true)

private theorem move29398 : moveTest 29398 = true := by kernel_check_true
private theorem target29398 : target (flat 29398) = 8410 := of_decide_eq_true (by kernel_check_true)

private theorem move29399 : moveTest 29399 = true := by kernel_check_true
private theorem target29399 : target (flat 29399) = 8410 := of_decide_eq_true (by kernel_check_true)

private theorem move29400 : moveTest 29400 = true := by kernel_check_true
private theorem target29400 : target (flat 29400) = 8389 := of_decide_eq_true (by kernel_check_true)

private theorem move29401 : moveTest 29401 = true := by kernel_check_true
private theorem target29401 : target (flat 29401) = 8428 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 29394 ≤ a) (hi : a < 29402) :
    CheckedAddress a := by
  have choice : a = 29394 ∨ a = 29395 ∨ a = 29396 ∨ a = 29397 ∨ a = 29398 ∨ a = 29399 ∨ a = 29400 ∨ a = 29401 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29394]
    exact ⟨move29394, price8413⟩
  · unfold CheckedAddress
    rw [target29395]
    exact ⟨move29395, price8413⟩
  · unfold CheckedAddress
    rw [target29396]
    exact ⟨move29396, price8422⟩
  · unfold CheckedAddress
    rw [target29397]
    exact ⟨move29397, price8422⟩
  · unfold CheckedAddress
    rw [target29398]
    exact ⟨move29398, price8410⟩
  · unfold CheckedAddress
    rw [target29399]
    exact ⟨move29399, price8410⟩
  · unfold CheckedAddress
    rw [target29400]
    exact ⟨move29400, price8389⟩
  · unfold CheckedAddress
    rw [target29401]
    exact ⟨move29401, price8428⟩

end Levine.RankThreeLowCharts.Chart80
