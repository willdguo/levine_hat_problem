import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48648 : moveTest 48648 = true := by kernel_check_true
private theorem target48648 : target (flat 48648) = 16957 := of_decide_eq_true (by kernel_check_true)

private theorem move48649 : moveTest 48649 = true := by kernel_check_true
private theorem target48649 : target (flat 48649) = 16987 := of_decide_eq_true (by kernel_check_true)

private theorem move48650 : moveTest 48650 = true := by kernel_check_true
private theorem target48650 : target (flat 48650) = 16950 := of_decide_eq_true (by kernel_check_true)

private theorem move48651 : moveTest 48651 = true := by kernel_check_true
private theorem target48651 : target (flat 48651) = 16990 := of_decide_eq_true (by kernel_check_true)

private theorem move48652 : moveTest 48652 = true := by kernel_check_true
private theorem target48652 : target (flat 48652) = 16977 := of_decide_eq_true (by kernel_check_true)

private theorem move48653 : moveTest 48653 = true := by kernel_check_true
private theorem target48653 : target (flat 48653) = 16956 := of_decide_eq_true (by kernel_check_true)

private theorem move48654 : moveTest 48654 = true := by kernel_check_true
private theorem target48654 : target (flat 48654) = 16997 := of_decide_eq_true (by kernel_check_true)

private theorem move48655 : moveTest 48655 = true := by kernel_check_true
private theorem target48655 : target (flat 48655) = 17005 := of_decide_eq_true (by kernel_check_true)

private theorem move48656 : moveTest 48656 = true := by kernel_check_true
private theorem target48656 : target (flat 48656) = 17012 := of_decide_eq_true (by kernel_check_true)

private theorem move48657 : moveTest 48657 = true := by kernel_check_true
private theorem target48657 : target (flat 48657) = 17001 := of_decide_eq_true (by kernel_check_true)

private theorem move48658 : moveTest 48658 = true := by kernel_check_true
private theorem target48658 : target (flat 48658) = 17005 := of_decide_eq_true (by kernel_check_true)

private theorem move48659 : moveTest 48659 = true := by kernel_check_true
private theorem target48659 : target (flat 48659) = 17012 := of_decide_eq_true (by kernel_check_true)

private theorem move48660 : moveTest 48660 = true := by kernel_check_true
private theorem target48660 : target (flat 48660) = 17001 := of_decide_eq_true (by kernel_check_true)

private theorem move48661 : moveTest 48661 = true := by kernel_check_true
private theorem target48661 : target (flat 48661) = 16941 := of_decide_eq_true (by kernel_check_true)

private theorem move48662 : moveTest 48662 = true := by kernel_check_true
private theorem target48662 : target (flat 48662) = 16930 := of_decide_eq_true (by kernel_check_true)

private theorem move48663 : moveTest 48663 = true := by kernel_check_true
private theorem target48663 : target (flat 48663) = 16934 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 48648 ≤ a) (hi : a < 48664) :
    CheckedAddress a := by
  have choice : a = 48648 ∨ a = 48649 ∨ a = 48650 ∨ a = 48651 ∨ a = 48652 ∨ a = 48653 ∨ a = 48654 ∨ a = 48655 ∨ a = 48656 ∨ a = 48657 ∨ a = 48658 ∨ a = 48659 ∨ a = 48660 ∨ a = 48661 ∨ a = 48662 ∨ a = 48663 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48648]
    exact ⟨move48648, price16957⟩
  · unfold CheckedAddress
    rw [target48649]
    exact ⟨move48649, price16987⟩
  · unfold CheckedAddress
    rw [target48650]
    exact ⟨move48650, price16950⟩
  · unfold CheckedAddress
    rw [target48651]
    exact ⟨move48651, price16990⟩
  · unfold CheckedAddress
    rw [target48652]
    exact ⟨move48652, price16977⟩
  · unfold CheckedAddress
    rw [target48653]
    exact ⟨move48653, price16956⟩
  · unfold CheckedAddress
    rw [target48654]
    exact ⟨move48654, price16997⟩
  · unfold CheckedAddress
    rw [target48655]
    exact ⟨move48655, price17005⟩
  · unfold CheckedAddress
    rw [target48656]
    exact ⟨move48656, price17012⟩
  · unfold CheckedAddress
    rw [target48657]
    exact ⟨move48657, price17001⟩
  · unfold CheckedAddress
    rw [target48658]
    exact ⟨move48658, price17005⟩
  · unfold CheckedAddress
    rw [target48659]
    exact ⟨move48659, price17012⟩
  · unfold CheckedAddress
    rw [target48660]
    exact ⟨move48660, price17001⟩
  · unfold CheckedAddress
    rw [target48661]
    exact ⟨move48661, price16941⟩
  · unfold CheckedAddress
    rw [target48662]
    exact ⟨move48662, price16930⟩
  · unfold CheckedAddress
    rw [target48663]
    exact ⟨move48663, price16934⟩

end Levine.RankThreeLowCharts.Chart239
