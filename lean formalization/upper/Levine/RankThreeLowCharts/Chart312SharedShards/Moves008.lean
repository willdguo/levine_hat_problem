import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61607 : moveTest 61607 = true := by kernel_check_true
private theorem target61607 : target (flat 61607) = 20541 := of_decide_eq_true (by kernel_check_true)

private theorem move61608 : moveTest 61608 = true := by kernel_check_true
private theorem target61608 : target (flat 61608) = 20493 := of_decide_eq_true (by kernel_check_true)

private theorem move61609 : moveTest 61609 = true := by kernel_check_true
private theorem target61609 : target (flat 61609) = 20579 := of_decide_eq_true (by kernel_check_true)

private theorem move61610 : moveTest 61610 = true := by kernel_check_true
private theorem target61610 : target (flat 61610) = 20483 := of_decide_eq_true (by kernel_check_true)

private theorem move61611 : moveTest 61611 = true := by kernel_check_true
private theorem target61611 : target (flat 61611) = 20465 := of_decide_eq_true (by kernel_check_true)

private theorem move61612 : moveTest 61612 = true := by kernel_check_true
private theorem target61612 : target (flat 61612) = 20503 := of_decide_eq_true (by kernel_check_true)

private theorem move61613 : moveTest 61613 = true := by kernel_check_true
private theorem target61613 : target (flat 61613) = 20523 := of_decide_eq_true (by kernel_check_true)

private theorem move61614 : moveTest 61614 = true := by kernel_check_true
private theorem target61614 : target (flat 61614) = 20477 := of_decide_eq_true (by kernel_check_true)

private theorem move61615 : moveTest 61615 = true := by kernel_check_true
private theorem target61615 : target (flat 61615) = 20603 := of_decide_eq_true (by kernel_check_true)

private theorem move61616 : moveTest 61616 = true := by kernel_check_true
private theorem target61616 : target (flat 61616) = 20517 := of_decide_eq_true (by kernel_check_true)

private theorem move61617 : moveTest 61617 = true := by kernel_check_true
private theorem target61617 : target (flat 61617) = 20471 := of_decide_eq_true (by kernel_check_true)

private theorem move61618 : moveTest 61618 = true := by kernel_check_true
private theorem target61618 : target (flat 61618) = 20597 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 61607 ≤ a) (hi : a < 61619) :
    CheckedAddress a := by
  have choice : a = 61607 ∨ a = 61608 ∨ a = 61609 ∨ a = 61610 ∨ a = 61611 ∨ a = 61612 ∨ a = 61613 ∨ a = 61614 ∨ a = 61615 ∨ a = 61616 ∨ a = 61617 ∨ a = 61618 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61607]
    exact ⟨move61607, price20541⟩
  · unfold CheckedAddress
    rw [target61608]
    exact ⟨move61608, price20493⟩
  · unfold CheckedAddress
    rw [target61609]
    exact ⟨move61609, price20579⟩
  · unfold CheckedAddress
    rw [target61610]
    exact ⟨move61610, price20483⟩
  · unfold CheckedAddress
    rw [target61611]
    exact ⟨move61611, price20465⟩
  · unfold CheckedAddress
    rw [target61612]
    exact ⟨move61612, price20503⟩
  · unfold CheckedAddress
    rw [target61613]
    exact ⟨move61613, price20523⟩
  · unfold CheckedAddress
    rw [target61614]
    exact ⟨move61614, price20477⟩
  · unfold CheckedAddress
    rw [target61615]
    exact ⟨move61615, price20603⟩
  · unfold CheckedAddress
    rw [target61616]
    exact ⟨move61616, price20517⟩
  · unfold CheckedAddress
    rw [target61617]
    exact ⟨move61617, price20471⟩
  · unfold CheckedAddress
    rw [target61618]
    exact ⟨move61618, price20597⟩

end Levine.RankThreeLowCharts.Chart312
