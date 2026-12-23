import Levine.RankThreeLowCharts.Chart561SharedShards.Input
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84162 : moveTest 84162 = true := by kernel_check_true
private theorem target84162 : target (flat 84162) = 33281 := of_decide_eq_true (by kernel_check_true)

private theorem move84163 : moveTest 84163 = true := by kernel_check_true
private theorem target84163 : target (flat 84163) = 33237 := of_decide_eq_true (by kernel_check_true)

private theorem move84164 : moveTest 84164 = true := by kernel_check_true
private theorem target84164 : target (flat 84164) = 33283 := of_decide_eq_true (by kernel_check_true)

private theorem move84165 : moveTest 84165 = true := by kernel_check_true
private theorem target84165 : target (flat 84165) = 33284 := of_decide_eq_true (by kernel_check_true)

private theorem move84166 : moveTest 84166 = true := by kernel_check_true
private theorem target84166 : target (flat 84166) = 33273 := of_decide_eq_true (by kernel_check_true)

private theorem move84167 : moveTest 84167 = true := by kernel_check_true
private theorem target84167 : target (flat 84167) = 33277 := of_decide_eq_true (by kernel_check_true)

private theorem move84168 : moveTest 84168 = true := by kernel_check_true
private theorem target84168 : target (flat 84168) = 33280 := of_decide_eq_true (by kernel_check_true)

private theorem move84169 : moveTest 84169 = true := by kernel_check_true
private theorem target84169 : target (flat 84169) = 33263 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 84162 ≤ a) (hi : a < 84170) :
    CheckedAddress a := by
  have choice : a = 84162 ∨ a = 84163 ∨ a = 84164 ∨ a = 84165 ∨ a = 84166 ∨ a = 84167 ∨ a = 84168 ∨ a = 84169 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84162]
    exact ⟨move84162, price33281⟩
  · unfold CheckedAddress
    rw [target84163]
    exact ⟨move84163, price33237⟩
  · unfold CheckedAddress
    rw [target84164]
    exact ⟨move84164, price33283⟩
  · unfold CheckedAddress
    rw [target84165]
    exact ⟨move84165, price33284⟩
  · unfold CheckedAddress
    rw [target84166]
    exact ⟨move84166, price33273⟩
  · unfold CheckedAddress
    rw [target84167]
    exact ⟨move84167, price33277⟩
  · unfold CheckedAddress
    rw [target84168]
    exact ⟨move84168, price33280⟩
  · unfold CheckedAddress
    rw [target84169]
    exact ⟨move84169, price33263⟩

end Levine.RankThreeLowCharts.Chart561
