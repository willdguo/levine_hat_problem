import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107059 : moveTest 107059 = true := by kernel_check_true
private theorem target107059 : target (flat 107059) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107060 : moveTest 107060 = true := by kernel_check_true
private theorem target107060 : target (flat 107060) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107061 : moveTest 107061 = true := by kernel_check_true
private theorem target107061 : target (flat 107061) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107062 : moveTest 107062 = true := by kernel_check_true
private theorem target107062 : target (flat 107062) = 45370 := of_decide_eq_true (by kernel_check_true)

private theorem move107063 : moveTest 107063 = true := by kernel_check_true
private theorem target107063 : target (flat 107063) = 45362 := of_decide_eq_true (by kernel_check_true)

private theorem move107064 : moveTest 107064 = true := by kernel_check_true
private theorem target107064 : target (flat 107064) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107065 : moveTest 107065 = true := by kernel_check_true
private theorem target107065 : target (flat 107065) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107066 : moveTest 107066 = true := by kernel_check_true
private theorem target107066 : target (flat 107066) = 45367 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 107059 ≤ a) (hi : a < 107067) :
    CheckedAddress a := by
  have choice : a = 107059 ∨ a = 107060 ∨ a = 107061 ∨ a = 107062 ∨ a = 107063 ∨ a = 107064 ∨ a = 107065 ∨ a = 107066 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107059]
    exact ⟨move107059, price45369⟩
  · unfold CheckedAddress
    rw [target107060]
    exact ⟨move107060, price45370⟩
  · unfold CheckedAddress
    rw [target107061]
    exact ⟨move107061, price45369⟩
  · unfold CheckedAddress
    rw [target107062]
    exact ⟨move107062, price45370⟩
  · unfold CheckedAddress
    rw [target107063]
    exact ⟨move107063, price45362⟩
  · unfold CheckedAddress
    rw [target107064]
    exact ⟨move107064, price45365⟩
  · unfold CheckedAddress
    rw [target107065]
    exact ⟨move107065, price45369⟩
  · unfold CheckedAddress
    rw [target107066]
    exact ⟨move107066, price45367⟩

end Levine.RankThreeLowCharts.Chart1043
