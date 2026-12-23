import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61575 : moveTest 61575 = true := by kernel_check_true
private theorem target61575 : target (flat 61575) = 20494 := of_decide_eq_true (by kernel_check_true)

private theorem move61576 : moveTest 61576 = true := by kernel_check_true
private theorem target61576 : target (flat 61576) = 20580 := of_decide_eq_true (by kernel_check_true)

private theorem move61577 : moveTest 61577 = true := by kernel_check_true
private theorem target61577 : target (flat 61577) = 20488 := of_decide_eq_true (by kernel_check_true)

private theorem move61578 : moveTest 61578 = true := by kernel_check_true
private theorem target61578 : target (flat 61578) = 20466 := of_decide_eq_true (by kernel_check_true)

private theorem move61579 : moveTest 61579 = true := by kernel_check_true
private theorem target61579 : target (flat 61579) = 20504 := of_decide_eq_true (by kernel_check_true)

private theorem move61580 : moveTest 61580 = true := by kernel_check_true
private theorem target61580 : target (flat 61580) = 20524 := of_decide_eq_true (by kernel_check_true)

private theorem move61581 : moveTest 61581 = true := by kernel_check_true
private theorem target61581 : target (flat 61581) = 20478 := of_decide_eq_true (by kernel_check_true)

private theorem move61582 : moveTest 61582 = true := by kernel_check_true
private theorem target61582 : target (flat 61582) = 20604 := of_decide_eq_true (by kernel_check_true)

private theorem move61583 : moveTest 61583 = true := by kernel_check_true
private theorem target61583 : target (flat 61583) = 20518 := of_decide_eq_true (by kernel_check_true)

private theorem move61584 : moveTest 61584 = true := by kernel_check_true
private theorem target61584 : target (flat 61584) = 20472 := of_decide_eq_true (by kernel_check_true)

private theorem move61585 : moveTest 61585 = true := by kernel_check_true
private theorem target61585 : target (flat 61585) = 20598 := of_decide_eq_true (by kernel_check_true)

private theorem move61586 : moveTest 61586 = true := by kernel_check_true
private theorem target61586 : target (flat 61586) = 20565 := of_decide_eq_true (by kernel_check_true)

private theorem move61587 : moveTest 61587 = true := by kernel_check_true
private theorem target61587 : target (flat 61587) = 20568 := of_decide_eq_true (by kernel_check_true)

private theorem move61588 : moveTest 61588 = true := by kernel_check_true
private theorem target61588 : target (flat 61588) = 20535 := of_decide_eq_true (by kernel_check_true)

private theorem move61589 : moveTest 61589 = true := by kernel_check_true
private theorem target61589 : target (flat 61589) = 20583 := of_decide_eq_true (by kernel_check_true)

private theorem move61590 : moveTest 61590 = true := by kernel_check_true
private theorem target61590 : target (flat 61590) = 20500 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 61575 ≤ a) (hi : a < 61591) :
    CheckedAddress a := by
  have choice : a = 61575 ∨ a = 61576 ∨ a = 61577 ∨ a = 61578 ∨ a = 61579 ∨ a = 61580 ∨ a = 61581 ∨ a = 61582 ∨ a = 61583 ∨ a = 61584 ∨ a = 61585 ∨ a = 61586 ∨ a = 61587 ∨ a = 61588 ∨ a = 61589 ∨ a = 61590 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61575]
    exact ⟨move61575, price20494⟩
  · unfold CheckedAddress
    rw [target61576]
    exact ⟨move61576, price20580⟩
  · unfold CheckedAddress
    rw [target61577]
    exact ⟨move61577, price20488⟩
  · unfold CheckedAddress
    rw [target61578]
    exact ⟨move61578, price20466⟩
  · unfold CheckedAddress
    rw [target61579]
    exact ⟨move61579, price20504⟩
  · unfold CheckedAddress
    rw [target61580]
    exact ⟨move61580, price20524⟩
  · unfold CheckedAddress
    rw [target61581]
    exact ⟨move61581, price20478⟩
  · unfold CheckedAddress
    rw [target61582]
    exact ⟨move61582, price20604⟩
  · unfold CheckedAddress
    rw [target61583]
    exact ⟨move61583, price20518⟩
  · unfold CheckedAddress
    rw [target61584]
    exact ⟨move61584, price20472⟩
  · unfold CheckedAddress
    rw [target61585]
    exact ⟨move61585, price20598⟩
  · unfold CheckedAddress
    rw [target61586]
    exact ⟨move61586, price20565⟩
  · unfold CheckedAddress
    rw [target61587]
    exact ⟨move61587, price20568⟩
  · unfold CheckedAddress
    rw [target61588]
    exact ⟨move61588, price20535⟩
  · unfold CheckedAddress
    rw [target61589]
    exact ⟨move61589, price20583⟩
  · unfold CheckedAddress
    rw [target61590]
    exact ⟨move61590, price20500⟩

end Levine.RankThreeLowCharts.Chart312
