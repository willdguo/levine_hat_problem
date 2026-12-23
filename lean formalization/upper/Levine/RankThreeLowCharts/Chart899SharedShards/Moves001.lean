import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101223 : moveTest 101223 = true := by kernel_check_true
private theorem target101223 : target (flat 101223) = 43607 := of_decide_eq_true (by kernel_check_true)

private theorem move101224 : moveTest 101224 = true := by kernel_check_true
private theorem target101224 : target (flat 101224) = 43611 := of_decide_eq_true (by kernel_check_true)

private theorem move101225 : moveTest 101225 = true := by kernel_check_true
private theorem target101225 : target (flat 101225) = 43611 := of_decide_eq_true (by kernel_check_true)

private theorem move101226 : moveTest 101226 = true := by kernel_check_true
private theorem target101226 : target (flat 101226) = 43605 := of_decide_eq_true (by kernel_check_true)

private theorem move101227 : moveTest 101227 = true := by kernel_check_true
private theorem target101227 : target (flat 101227) = 43612 := of_decide_eq_true (by kernel_check_true)

private theorem move101228 : moveTest 101228 = true := by kernel_check_true
private theorem target101228 : target (flat 101228) = 43605 := of_decide_eq_true (by kernel_check_true)

private theorem move101229 : moveTest 101229 = true := by kernel_check_true
private theorem target101229 : target (flat 101229) = 43612 := of_decide_eq_true (by kernel_check_true)

private theorem move101230 : moveTest 101230 = true := by kernel_check_true
private theorem target101230 : target (flat 101230) = 43613 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 101223 ≤ a) (hi : a < 101231) :
    CheckedAddress a := by
  have choice : a = 101223 ∨ a = 101224 ∨ a = 101225 ∨ a = 101226 ∨ a = 101227 ∨ a = 101228 ∨ a = 101229 ∨ a = 101230 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101223]
    exact ⟨move101223, price43607⟩
  · unfold CheckedAddress
    rw [target101224]
    exact ⟨move101224, price43611⟩
  · unfold CheckedAddress
    rw [target101225]
    exact ⟨move101225, price43611⟩
  · unfold CheckedAddress
    rw [target101226]
    exact ⟨move101226, price43605⟩
  · unfold CheckedAddress
    rw [target101227]
    exact ⟨move101227, price43612⟩
  · unfold CheckedAddress
    rw [target101228]
    exact ⟨move101228, price43605⟩
  · unfold CheckedAddress
    rw [target101229]
    exact ⟨move101229, price43612⟩
  · unfold CheckedAddress
    rw [target101230]
    exact ⟨move101230, price43613⟩

end Levine.RankThreeLowCharts.Chart899
