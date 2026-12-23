import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61559 : moveTest 61559 = true := by kernel_check_true
private theorem target61559 : target (flat 61559) = 20551 := of_decide_eq_true (by kernel_check_true)

private theorem move61560 : moveTest 61560 = true := by kernel_check_true
private theorem target61560 : target (flat 61560) = 20492 := of_decide_eq_true (by kernel_check_true)

private theorem move61561 : moveTest 61561 = true := by kernel_check_true
private theorem target61561 : target (flat 61561) = 20576 := of_decide_eq_true (by kernel_check_true)

private theorem move61562 : moveTest 61562 = true := by kernel_check_true
private theorem target61562 : target (flat 61562) = 20544 := of_decide_eq_true (by kernel_check_true)

private theorem move61563 : moveTest 61563 = true := by kernel_check_true
private theorem target61563 : target (flat 61563) = 20564 := of_decide_eq_true (by kernel_check_true)

private theorem move61564 : moveTest 61564 = true := by kernel_check_true
private theorem target61564 : target (flat 61564) = 20531 := of_decide_eq_true (by kernel_check_true)

private theorem move61565 : moveTest 61565 = true := by kernel_check_true
private theorem target61565 : target (flat 61565) = 20534 := of_decide_eq_true (by kernel_check_true)

private theorem move61566 : moveTest 61566 = true := by kernel_check_true
private theorem target61566 : target (flat 61566) = 20495 := of_decide_eq_true (by kernel_check_true)

private theorem move61567 : moveTest 61567 = true := by kernel_check_true
private theorem target61567 : target (flat 61567) = 20582 := of_decide_eq_true (by kernel_check_true)

private theorem move61568 : moveTest 61568 = true := by kernel_check_true
private theorem target61568 : target (flat 61568) = 20547 := of_decide_eq_true (by kernel_check_true)

private theorem move61569 : moveTest 61569 = true := by kernel_check_true
private theorem target61569 : target (flat 61569) = 20552 := of_decide_eq_true (by kernel_check_true)

private theorem move61570 : moveTest 61570 = true := by kernel_check_true
private theorem target61570 : target (flat 61570) = 20490 := of_decide_eq_true (by kernel_check_true)

private theorem move61571 : moveTest 61571 = true := by kernel_check_true
private theorem target61571 : target (flat 61571) = 20491 := of_decide_eq_true (by kernel_check_true)

private theorem move61572 : moveTest 61572 = true := by kernel_check_true
private theorem target61572 : target (flat 61572) = 20489 := of_decide_eq_true (by kernel_check_true)

private theorem move61573 : moveTest 61573 = true := by kernel_check_true
private theorem target61573 : target (flat 61573) = 20575 := of_decide_eq_true (by kernel_check_true)

private theorem move61574 : moveTest 61574 = true := by kernel_check_true
private theorem target61574 : target (flat 61574) = 20543 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 61559 ≤ a) (hi : a < 61575) :
    CheckedAddress a := by
  have choice : a = 61559 ∨ a = 61560 ∨ a = 61561 ∨ a = 61562 ∨ a = 61563 ∨ a = 61564 ∨ a = 61565 ∨ a = 61566 ∨ a = 61567 ∨ a = 61568 ∨ a = 61569 ∨ a = 61570 ∨ a = 61571 ∨ a = 61572 ∨ a = 61573 ∨ a = 61574 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61559]
    exact ⟨move61559, price20551⟩
  · unfold CheckedAddress
    rw [target61560]
    exact ⟨move61560, price20492⟩
  · unfold CheckedAddress
    rw [target61561]
    exact ⟨move61561, price20576⟩
  · unfold CheckedAddress
    rw [target61562]
    exact ⟨move61562, price20544⟩
  · unfold CheckedAddress
    rw [target61563]
    exact ⟨move61563, price20564⟩
  · unfold CheckedAddress
    rw [target61564]
    exact ⟨move61564, price20531⟩
  · unfold CheckedAddress
    rw [target61565]
    exact ⟨move61565, price20534⟩
  · unfold CheckedAddress
    rw [target61566]
    exact ⟨move61566, price20495⟩
  · unfold CheckedAddress
    rw [target61567]
    exact ⟨move61567, price20582⟩
  · unfold CheckedAddress
    rw [target61568]
    exact ⟨move61568, price20547⟩
  · unfold CheckedAddress
    rw [target61569]
    exact ⟨move61569, price20552⟩
  · unfold CheckedAddress
    rw [target61570]
    exact ⟨move61570, price20490⟩
  · unfold CheckedAddress
    rw [target61571]
    exact ⟨move61571, price20491⟩
  · unfold CheckedAddress
    rw [target61572]
    exact ⟨move61572, price20489⟩
  · unfold CheckedAddress
    rw [target61573]
    exact ⟨move61573, price20575⟩
  · unfold CheckedAddress
    rw [target61574]
    exact ⟨move61574, price20543⟩

end Levine.RankThreeLowCharts.Chart312
