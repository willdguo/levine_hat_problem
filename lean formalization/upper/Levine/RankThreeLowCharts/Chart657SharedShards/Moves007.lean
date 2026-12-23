import Levine.RankThreeLowCharts.Chart657SharedShards.Input
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart657SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart657
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89649 : moveTest 89649 = true := by kernel_check_true
private theorem target89649 : target (flat 89649) = 36661 := of_decide_eq_true (by kernel_check_true)

private theorem move89650 : moveTest 89650 = true := by kernel_check_true
private theorem target89650 : target (flat 89650) = 36695 := of_decide_eq_true (by kernel_check_true)

private theorem move89651 : moveTest 89651 = true := by kernel_check_true
private theorem target89651 : target (flat 89651) = 36663 := of_decide_eq_true (by kernel_check_true)

private theorem move89652 : moveTest 89652 = true := by kernel_check_true
private theorem target89652 : target (flat 89652) = 36698 := of_decide_eq_true (by kernel_check_true)

private theorem move89653 : moveTest 89653 = true := by kernel_check_true
private theorem target89653 : target (flat 89653) = 36697 := of_decide_eq_true (by kernel_check_true)

private theorem move89654 : moveTest 89654 = true := by kernel_check_true
private theorem target89654 : target (flat 89654) = 36677 := of_decide_eq_true (by kernel_check_true)

private theorem move89655 : moveTest 89655 = true := by kernel_check_true
private theorem target89655 : target (flat 89655) = 36669 := of_decide_eq_true (by kernel_check_true)

private theorem move89656 : moveTest 89656 = true := by kernel_check_true
private theorem target89656 : target (flat 89656) = 36662 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 89649 ≤ a) (hi : a < 89657) :
    CheckedAddress a := by
  have choice : a = 89649 ∨ a = 89650 ∨ a = 89651 ∨ a = 89652 ∨ a = 89653 ∨ a = 89654 ∨ a = 89655 ∨ a = 89656 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89649]
    exact ⟨move89649, price36661⟩
  · unfold CheckedAddress
    rw [target89650]
    exact ⟨move89650, price36695⟩
  · unfold CheckedAddress
    rw [target89651]
    exact ⟨move89651, price36663⟩
  · unfold CheckedAddress
    rw [target89652]
    exact ⟨move89652, price36698⟩
  · unfold CheckedAddress
    rw [target89653]
    exact ⟨move89653, price36697⟩
  · unfold CheckedAddress
    rw [target89654]
    exact ⟨move89654, price36677⟩
  · unfold CheckedAddress
    rw [target89655]
    exact ⟨move89655, price36669⟩
  · unfold CheckedAddress
    rw [target89656]
    exact ⟨move89656, price36662⟩

end Levine.RankThreeLowCharts.Chart657
