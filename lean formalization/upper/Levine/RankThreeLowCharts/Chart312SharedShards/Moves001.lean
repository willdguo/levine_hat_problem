import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61495 : moveTest 61495 = true := by kernel_check_true
private theorem target61495 : target (flat 61495) = 20546 := of_decide_eq_true (by kernel_check_true)

private theorem move61496 : moveTest 61496 = true := by kernel_check_true
private theorem target61496 : target (flat 61496) = 20522 := of_decide_eq_true (by kernel_check_true)

private theorem move61497 : moveTest 61497 = true := by kernel_check_true
private theorem target61497 : target (flat 61497) = 20476 := of_decide_eq_true (by kernel_check_true)

private theorem move61498 : moveTest 61498 = true := by kernel_check_true
private theorem target61498 : target (flat 61498) = 20602 := of_decide_eq_true (by kernel_check_true)

private theorem move61499 : moveTest 61499 = true := by kernel_check_true
private theorem target61499 : target (flat 61499) = 20516 := of_decide_eq_true (by kernel_check_true)

private theorem move61500 : moveTest 61500 = true := by kernel_check_true
private theorem target61500 : target (flat 61500) = 20470 := of_decide_eq_true (by kernel_check_true)

private theorem move61501 : moveTest 61501 = true := by kernel_check_true
private theorem target61501 : target (flat 61501) = 20596 := of_decide_eq_true (by kernel_check_true)

private theorem move61502 : moveTest 61502 = true := by kernel_check_true
private theorem target61502 : target (flat 61502) = 20562 := of_decide_eq_true (by kernel_check_true)

private theorem move61503 : moveTest 61503 = true := by kernel_check_true
private theorem target61503 : target (flat 61503) = 20530 := of_decide_eq_true (by kernel_check_true)

private theorem move61504 : moveTest 61504 = true := by kernel_check_true
private theorem target61504 : target (flat 61504) = 20510 := of_decide_eq_true (by kernel_check_true)

private theorem move61505 : moveTest 61505 = true := by kernel_check_true
private theorem target61505 : target (flat 61505) = 20506 := of_decide_eq_true (by kernel_check_true)

private theorem move61506 : moveTest 61506 = true := by kernel_check_true
private theorem target61506 : target (flat 61506) = 20520 := of_decide_eq_true (by kernel_check_true)

private theorem move61507 : moveTest 61507 = true := by kernel_check_true
private theorem target61507 : target (flat 61507) = 20474 := of_decide_eq_true (by kernel_check_true)

private theorem move61508 : moveTest 61508 = true := by kernel_check_true
private theorem target61508 : target (flat 61508) = 20600 := of_decide_eq_true (by kernel_check_true)

private theorem move61509 : moveTest 61509 = true := by kernel_check_true
private theorem target61509 : target (flat 61509) = 20514 := of_decide_eq_true (by kernel_check_true)

private theorem move61510 : moveTest 61510 = true := by kernel_check_true
private theorem target61510 : target (flat 61510) = 20468 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 61495 ≤ a) (hi : a < 61511) :
    CheckedAddress a := by
  have choice : a = 61495 ∨ a = 61496 ∨ a = 61497 ∨ a = 61498 ∨ a = 61499 ∨ a = 61500 ∨ a = 61501 ∨ a = 61502 ∨ a = 61503 ∨ a = 61504 ∨ a = 61505 ∨ a = 61506 ∨ a = 61507 ∨ a = 61508 ∨ a = 61509 ∨ a = 61510 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61495]
    exact ⟨move61495, price20546⟩
  · unfold CheckedAddress
    rw [target61496]
    exact ⟨move61496, price20522⟩
  · unfold CheckedAddress
    rw [target61497]
    exact ⟨move61497, price20476⟩
  · unfold CheckedAddress
    rw [target61498]
    exact ⟨move61498, price20602⟩
  · unfold CheckedAddress
    rw [target61499]
    exact ⟨move61499, price20516⟩
  · unfold CheckedAddress
    rw [target61500]
    exact ⟨move61500, price20470⟩
  · unfold CheckedAddress
    rw [target61501]
    exact ⟨move61501, price20596⟩
  · unfold CheckedAddress
    rw [target61502]
    exact ⟨move61502, price20562⟩
  · unfold CheckedAddress
    rw [target61503]
    exact ⟨move61503, price20530⟩
  · unfold CheckedAddress
    rw [target61504]
    exact ⟨move61504, price20510⟩
  · unfold CheckedAddress
    rw [target61505]
    exact ⟨move61505, price20506⟩
  · unfold CheckedAddress
    rw [target61506]
    exact ⟨move61506, price20520⟩
  · unfold CheckedAddress
    rw [target61507]
    exact ⟨move61507, price20474⟩
  · unfold CheckedAddress
    rw [target61508]
    exact ⟨move61508, price20600⟩
  · unfold CheckedAddress
    rw [target61509]
    exact ⟨move61509, price20514⟩
  · unfold CheckedAddress
    rw [target61510]
    exact ⟨move61510, price20468⟩

end Levine.RankThreeLowCharts.Chart312
