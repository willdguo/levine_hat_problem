import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77209 : moveTest 77209 = true := by kernel_check_true
private theorem target77209 : target (flat 77209) = 29451 := of_decide_eq_true (by kernel_check_true)

private theorem move77210 : moveTest 77210 = true := by kernel_check_true
private theorem target77210 : target (flat 77210) = 29453 := of_decide_eq_true (by kernel_check_true)

private theorem move77211 : moveTest 77211 = true := by kernel_check_true
private theorem target77211 : target (flat 77211) = 29432 := of_decide_eq_true (by kernel_check_true)

private theorem move77212 : moveTest 77212 = true := by kernel_check_true
private theorem target77212 : target (flat 77212) = 29435 := of_decide_eq_true (by kernel_check_true)

private theorem move77213 : moveTest 77213 = true := by kernel_check_true
private theorem target77213 : target (flat 77213) = 29423 := of_decide_eq_true (by kernel_check_true)

private theorem move77214 : moveTest 77214 = true := by kernel_check_true
private theorem target77214 : target (flat 77214) = 29452 := of_decide_eq_true (by kernel_check_true)

private theorem move77215 : moveTest 77215 = true := by kernel_check_true
private theorem target77215 : target (flat 77215) = 29469 := of_decide_eq_true (by kernel_check_true)

private theorem move77216 : moveTest 77216 = true := by kernel_check_true
private theorem target77216 : target (flat 77216) = 29436 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 77209 ≤ a) (hi : a < 77217) :
    CheckedAddress a := by
  have choice : a = 77209 ∨ a = 77210 ∨ a = 77211 ∨ a = 77212 ∨ a = 77213 ∨ a = 77214 ∨ a = 77215 ∨ a = 77216 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77209]
    exact ⟨move77209, price29451⟩
  · unfold CheckedAddress
    rw [target77210]
    exact ⟨move77210, price29453⟩
  · unfold CheckedAddress
    rw [target77211]
    exact ⟨move77211, price29432⟩
  · unfold CheckedAddress
    rw [target77212]
    exact ⟨move77212, price29435⟩
  · unfold CheckedAddress
    rw [target77213]
    exact ⟨move77213, price29423⟩
  · unfold CheckedAddress
    rw [target77214]
    exact ⟨move77214, price29452⟩
  · unfold CheckedAddress
    rw [target77215]
    exact ⟨move77215, price29469⟩
  · unfold CheckedAddress
    rw [target77216]
    exact ⟨move77216, price29436⟩

end Levine.RankThreeLowCharts.Chart481
