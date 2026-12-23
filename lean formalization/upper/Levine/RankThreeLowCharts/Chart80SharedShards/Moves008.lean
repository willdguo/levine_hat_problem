import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29458 : moveTest 29458 = true := by kernel_check_true
private theorem target29458 : target (flat 29458) = 8387 := of_decide_eq_true (by kernel_check_true)

private theorem move29459 : moveTest 29459 = true := by kernel_check_true
private theorem target29459 : target (flat 29459) = 8414 := of_decide_eq_true (by kernel_check_true)

private theorem move29460 : moveTest 29460 = true := by kernel_check_true
private theorem target29460 : target (flat 29460) = 8383 := of_decide_eq_true (by kernel_check_true)

private theorem move29461 : moveTest 29461 = true := by kernel_check_true
private theorem target29461 : target (flat 29461) = 8397 := of_decide_eq_true (by kernel_check_true)

private theorem move29462 : moveTest 29462 = true := by kernel_check_true
private theorem target29462 : target (flat 29462) = 8391 := of_decide_eq_true (by kernel_check_true)

private theorem move29463 : moveTest 29463 = true := by kernel_check_true
private theorem target29463 : target (flat 29463) = 8430 := of_decide_eq_true (by kernel_check_true)

private theorem move29464 : moveTest 29464 = true := by kernel_check_true
private theorem target29464 : target (flat 29464) = 8383 := of_decide_eq_true (by kernel_check_true)

private theorem move29465 : moveTest 29465 = true := by kernel_check_true
private theorem target29465 : target (flat 29465) = 8397 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 29458 ≤ a) (hi : a < 29466) :
    CheckedAddress a := by
  have choice : a = 29458 ∨ a = 29459 ∨ a = 29460 ∨ a = 29461 ∨ a = 29462 ∨ a = 29463 ∨ a = 29464 ∨ a = 29465 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29458]
    exact ⟨move29458, price8387⟩
  · unfold CheckedAddress
    rw [target29459]
    exact ⟨move29459, price8414⟩
  · unfold CheckedAddress
    rw [target29460]
    exact ⟨move29460, price8383⟩
  · unfold CheckedAddress
    rw [target29461]
    exact ⟨move29461, price8397⟩
  · unfold CheckedAddress
    rw [target29462]
    exact ⟨move29462, price8391⟩
  · unfold CheckedAddress
    rw [target29463]
    exact ⟨move29463, price8430⟩
  · unfold CheckedAddress
    rw [target29464]
    exact ⟨move29464, price8383⟩
  · unfold CheckedAddress
    rw [target29465]
    exact ⟨move29465, price8397⟩

end Levine.RankThreeLowCharts.Chart80
