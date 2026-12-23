import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61511 : moveTest 61511 = true := by kernel_check_true
private theorem target61511 : target (flat 61511) = 20594 := of_decide_eq_true (by kernel_check_true)

private theorem move61512 : moveTest 61512 = true := by kernel_check_true
private theorem target61512 : target (flat 61512) = 20512 := of_decide_eq_true (by kernel_check_true)

private theorem move61513 : moveTest 61513 = true := by kernel_check_true
private theorem target61513 : target (flat 61513) = 20508 := of_decide_eq_true (by kernel_check_true)

private theorem move61514 : moveTest 61514 = true := by kernel_check_true
private theorem target61514 : target (flat 61514) = 20481 := of_decide_eq_true (by kernel_check_true)

private theorem move61515 : moveTest 61515 = true := by kernel_check_true
private theorem target61515 : target (flat 61515) = 20482 := of_decide_eq_true (by kernel_check_true)

private theorem move61516 : moveTest 61516 = true := by kernel_check_true
private theorem target61516 : target (flat 61516) = 20587 := of_decide_eq_true (by kernel_check_true)

private theorem move61517 : moveTest 61517 = true := by kernel_check_true
private theorem target61517 : target (flat 61517) = 20502 := of_decide_eq_true (by kernel_check_true)

private theorem move61518 : moveTest 61518 = true := by kernel_check_true
private theorem target61518 : target (flat 61518) = 20592 := of_decide_eq_true (by kernel_check_true)

private theorem move61519 : moveTest 61519 = true := by kernel_check_true
private theorem target61519 : target (flat 61519) = 20570 := of_decide_eq_true (by kernel_check_true)

private theorem move61520 : moveTest 61520 = true := by kernel_check_true
private theorem target61520 : target (flat 61520) = 20538 := of_decide_eq_true (by kernel_check_true)

private theorem move61521 : moveTest 61521 = true := by kernel_check_true
private theorem target61521 : target (flat 61521) = 20558 := of_decide_eq_true (by kernel_check_true)

private theorem move61522 : moveTest 61522 = true := by kernel_check_true
private theorem target61522 : target (flat 61522) = 20526 := of_decide_eq_true (by kernel_check_true)

private theorem move61523 : moveTest 61523 = true := by kernel_check_true
private theorem target61523 : target (flat 61523) = 20498 := of_decide_eq_true (by kernel_check_true)

private theorem move61524 : moveTest 61524 = true := by kernel_check_true
private theorem target61524 : target (flat 61524) = 20588 := of_decide_eq_true (by kernel_check_true)

private theorem move61525 : moveTest 61525 = true := by kernel_check_true
private theorem target61525 : target (flat 61525) = 20550 := of_decide_eq_true (by kernel_check_true)

private theorem move61526 : moveTest 61526 = true := by kernel_check_true
private theorem target61526 : target (flat 61526) = 20556 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 61511 ≤ a) (hi : a < 61527) :
    CheckedAddress a := by
  have choice : a = 61511 ∨ a = 61512 ∨ a = 61513 ∨ a = 61514 ∨ a = 61515 ∨ a = 61516 ∨ a = 61517 ∨ a = 61518 ∨ a = 61519 ∨ a = 61520 ∨ a = 61521 ∨ a = 61522 ∨ a = 61523 ∨ a = 61524 ∨ a = 61525 ∨ a = 61526 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61511]
    exact ⟨move61511, price20594⟩
  · unfold CheckedAddress
    rw [target61512]
    exact ⟨move61512, price20512⟩
  · unfold CheckedAddress
    rw [target61513]
    exact ⟨move61513, price20508⟩
  · unfold CheckedAddress
    rw [target61514]
    exact ⟨move61514, price20481⟩
  · unfold CheckedAddress
    rw [target61515]
    exact ⟨move61515, price20482⟩
  · unfold CheckedAddress
    rw [target61516]
    exact ⟨move61516, price20587⟩
  · unfold CheckedAddress
    rw [target61517]
    exact ⟨move61517, price20502⟩
  · unfold CheckedAddress
    rw [target61518]
    exact ⟨move61518, price20592⟩
  · unfold CheckedAddress
    rw [target61519]
    exact ⟨move61519, price20570⟩
  · unfold CheckedAddress
    rw [target61520]
    exact ⟨move61520, price20538⟩
  · unfold CheckedAddress
    rw [target61521]
    exact ⟨move61521, price20558⟩
  · unfold CheckedAddress
    rw [target61522]
    exact ⟨move61522, price20526⟩
  · unfold CheckedAddress
    rw [target61523]
    exact ⟨move61523, price20498⟩
  · unfold CheckedAddress
    rw [target61524]
    exact ⟨move61524, price20588⟩
  · unfold CheckedAddress
    rw [target61525]
    exact ⟨move61525, price20550⟩
  · unfold CheckedAddress
    rw [target61526]
    exact ⟨move61526, price20556⟩

end Levine.RankThreeLowCharts.Chart312
