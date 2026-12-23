import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115505 : moveTest 115505 = true := by kernel_check_true
private theorem target115505 : target (flat 115505) = 50426 := of_decide_eq_true (by kernel_check_true)

private theorem move115506 : moveTest 115506 = true := by kernel_check_true
private theorem target115506 : target (flat 115506) = 50432 := of_decide_eq_true (by kernel_check_true)

private theorem move115507 : moveTest 115507 = true := by kernel_check_true
private theorem target115507 : target (flat 115507) = 50404 := of_decide_eq_true (by kernel_check_true)

private theorem move115508 : moveTest 115508 = true := by kernel_check_true
private theorem target115508 : target (flat 115508) = 50438 := of_decide_eq_true (by kernel_check_true)

private theorem move115509 : moveTest 115509 = true := by kernel_check_true
private theorem target115509 : target (flat 115509) = 50432 := of_decide_eq_true (by kernel_check_true)

private theorem move115510 : moveTest 115510 = true := by kernel_check_true
private theorem target115510 : target (flat 115510) = 50435 := of_decide_eq_true (by kernel_check_true)

private theorem move115511 : moveTest 115511 = true := by kernel_check_true
private theorem target115511 : target (flat 115511) = 50430 := of_decide_eq_true (by kernel_check_true)

private theorem move115512 : moveTest 115512 = true := by kernel_check_true
private theorem target115512 : target (flat 115512) = 50424 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 115505 ≤ a) (hi : a < 115513) :
    CheckedAddress a := by
  have choice : a = 115505 ∨ a = 115506 ∨ a = 115507 ∨ a = 115508 ∨ a = 115509 ∨ a = 115510 ∨ a = 115511 ∨ a = 115512 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115505]
    exact ⟨move115505, price50426⟩
  · unfold CheckedAddress
    rw [target115506]
    exact ⟨move115506, price50432⟩
  · unfold CheckedAddress
    rw [target115507]
    exact ⟨move115507, price50404⟩
  · unfold CheckedAddress
    rw [target115508]
    exact ⟨move115508, price50438⟩
  · unfold CheckedAddress
    rw [target115509]
    exact ⟨move115509, price50432⟩
  · unfold CheckedAddress
    rw [target115510]
    exact ⟨move115510, price50435⟩
  · unfold CheckedAddress
    rw [target115511]
    exact ⟨move115511, price50430⟩
  · unfold CheckedAddress
    rw [target115512]
    exact ⟨move115512, price50424⟩

end Levine.RankThreeLowCharts.Chart1500
