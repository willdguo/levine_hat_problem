import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77193 : moveTest 77193 = true := by kernel_check_true
private theorem target77193 : target (flat 77193) = 29470 := of_decide_eq_true (by kernel_check_true)

private theorem move77194 : moveTest 77194 = true := by kernel_check_true
private theorem target77194 : target (flat 77194) = 29443 := of_decide_eq_true (by kernel_check_true)

private theorem move77195 : moveTest 77195 = true := by kernel_check_true
private theorem target77195 : target (flat 77195) = 29431 := of_decide_eq_true (by kernel_check_true)

private theorem move77196 : moveTest 77196 = true := by kernel_check_true
private theorem target77196 : target (flat 77196) = 29433 := of_decide_eq_true (by kernel_check_true)

private theorem move77197 : moveTest 77197 = true := by kernel_check_true
private theorem target77197 : target (flat 77197) = 29446 := of_decide_eq_true (by kernel_check_true)

private theorem move77198 : moveTest 77198 = true := by kernel_check_true
private theorem target77198 : target (flat 77198) = 29432 := of_decide_eq_true (by kernel_check_true)

private theorem move77199 : moveTest 77199 = true := by kernel_check_true
private theorem target77199 : target (flat 77199) = 29434 := of_decide_eq_true (by kernel_check_true)

private theorem move77200 : moveTest 77200 = true := by kernel_check_true
private theorem target77200 : target (flat 77200) = 29453 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 77193 ≤ a) (hi : a < 77201) :
    CheckedAddress a := by
  have choice : a = 77193 ∨ a = 77194 ∨ a = 77195 ∨ a = 77196 ∨ a = 77197 ∨ a = 77198 ∨ a = 77199 ∨ a = 77200 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77193]
    exact ⟨move77193, price29470⟩
  · unfold CheckedAddress
    rw [target77194]
    exact ⟨move77194, price29443⟩
  · unfold CheckedAddress
    rw [target77195]
    exact ⟨move77195, price29431⟩
  · unfold CheckedAddress
    rw [target77196]
    exact ⟨move77196, price29433⟩
  · unfold CheckedAddress
    rw [target77197]
    exact ⟨move77197, price29446⟩
  · unfold CheckedAddress
    rw [target77198]
    exact ⟨move77198, price29432⟩
  · unfold CheckedAddress
    rw [target77199]
    exact ⟨move77199, price29434⟩
  · unfold CheckedAddress
    rw [target77200]
    exact ⟨move77200, price29453⟩

end Levine.RankThreeLowCharts.Chart481
