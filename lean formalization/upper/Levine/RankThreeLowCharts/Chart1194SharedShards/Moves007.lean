import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110516 : moveTest 110516 = true := by kernel_check_true
private theorem target110516 : target (flat 110516) = 46750 := of_decide_eq_true (by kernel_check_true)

private theorem move110517 : moveTest 110517 = true := by kernel_check_true
private theorem target110517 : target (flat 110517) = 46732 := of_decide_eq_true (by kernel_check_true)

private theorem move110518 : moveTest 110518 = true := by kernel_check_true
private theorem target110518 : target (flat 110518) = 46766 := of_decide_eq_true (by kernel_check_true)

private theorem move110519 : moveTest 110519 = true := by kernel_check_true
private theorem target110519 : target (flat 110519) = 46743 := of_decide_eq_true (by kernel_check_true)

private theorem move110520 : moveTest 110520 = true := by kernel_check_true
private theorem target110520 : target (flat 110520) = 46755 := of_decide_eq_true (by kernel_check_true)

private theorem move110521 : moveTest 110521 = true := by kernel_check_true
private theorem target110521 : target (flat 110521) = 46764 := of_decide_eq_true (by kernel_check_true)

private theorem move110522 : moveTest 110522 = true := by kernel_check_true
private theorem target110522 : target (flat 110522) = 46740 := of_decide_eq_true (by kernel_check_true)

private theorem move110523 : moveTest 110523 = true := by kernel_check_true
private theorem target110523 : target (flat 110523) = 46748 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 110516 ≤ a) (hi : a < 110524) :
    CheckedAddress a := by
  have choice : a = 110516 ∨ a = 110517 ∨ a = 110518 ∨ a = 110519 ∨ a = 110520 ∨ a = 110521 ∨ a = 110522 ∨ a = 110523 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110516]
    exact ⟨move110516, price46750⟩
  · unfold CheckedAddress
    rw [target110517]
    exact ⟨move110517, price46732⟩
  · unfold CheckedAddress
    rw [target110518]
    exact ⟨move110518, price46766⟩
  · unfold CheckedAddress
    rw [target110519]
    exact ⟨move110519, price46743⟩
  · unfold CheckedAddress
    rw [target110520]
    exact ⟨move110520, price46755⟩
  · unfold CheckedAddress
    rw [target110521]
    exact ⟨move110521, price46764⟩
  · unfold CheckedAddress
    rw [target110522]
    exact ⟨move110522, price46740⟩
  · unfold CheckedAddress
    rw [target110523]
    exact ⟨move110523, price46748⟩

end Levine.RankThreeLowCharts.Chart1194
