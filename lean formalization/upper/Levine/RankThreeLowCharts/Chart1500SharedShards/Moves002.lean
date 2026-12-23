import Levine.RankThreeLowCharts.Chart1500SharedShards.Input
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1500SharedShards.Prices026

namespace Levine.RankThreeLowCharts.Chart1500
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move115513 : moveTest 115513 = true := by kernel_check_true
private theorem target115513 : target (flat 115513) = 50397 := of_decide_eq_true (by kernel_check_true)

private theorem move115514 : moveTest 115514 = true := by kernel_check_true
private theorem target115514 : target (flat 115514) = 50439 := of_decide_eq_true (by kernel_check_true)

private theorem move115515 : moveTest 115515 = true := by kernel_check_true
private theorem target115515 : target (flat 115515) = 50429 := of_decide_eq_true (by kernel_check_true)

private theorem move115516 : moveTest 115516 = true := by kernel_check_true
private theorem target115516 : target (flat 115516) = 50435 := of_decide_eq_true (by kernel_check_true)

private theorem move115517 : moveTest 115517 = true := by kernel_check_true
private theorem target115517 : target (flat 115517) = 50436 := of_decide_eq_true (by kernel_check_true)

private theorem move115518 : moveTest 115518 = true := by kernel_check_true
private theorem target115518 : target (flat 115518) = 50428 := of_decide_eq_true (by kernel_check_true)

private theorem move115519 : moveTest 115519 = true := by kernel_check_true
private theorem target115519 : target (flat 115519) = 50412 := of_decide_eq_true (by kernel_check_true)

private theorem move115520 : moveTest 115520 = true := by kernel_check_true
private theorem target115520 : target (flat 115520) = 50412 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 115513 ≤ a) (hi : a < 115521) :
    CheckedAddress a := by
  have choice : a = 115513 ∨ a = 115514 ∨ a = 115515 ∨ a = 115516 ∨ a = 115517 ∨ a = 115518 ∨ a = 115519 ∨ a = 115520 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target115513]
    exact ⟨move115513, price50397⟩
  · unfold CheckedAddress
    rw [target115514]
    exact ⟨move115514, price50439⟩
  · unfold CheckedAddress
    rw [target115515]
    exact ⟨move115515, price50429⟩
  · unfold CheckedAddress
    rw [target115516]
    exact ⟨move115516, price50435⟩
  · unfold CheckedAddress
    rw [target115517]
    exact ⟨move115517, price50436⟩
  · unfold CheckedAddress
    rw [target115518]
    exact ⟨move115518, price50428⟩
  · unfold CheckedAddress
    rw [target115519]
    exact ⟨move115519, price50412⟩
  · unfold CheckedAddress
    rw [target115520]
    exact ⟨move115520, price50412⟩

end Levine.RankThreeLowCharts.Chart1500
