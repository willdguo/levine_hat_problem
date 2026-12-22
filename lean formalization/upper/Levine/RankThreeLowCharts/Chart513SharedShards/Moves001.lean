import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80488 : moveTest 80488 = true := by kernel_check_true
private theorem target80488 : target (flat 80488) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80489 : moveTest 80489 = true := by kernel_check_true
private theorem target80489 : target (flat 80489) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80490 : moveTest 80490 = true := by kernel_check_true
private theorem target80490 : target (flat 80490) = 30830 := of_decide_eq_true (by kernel_check_true)

private theorem move80491 : moveTest 80491 = true := by kernel_check_true
private theorem target80491 : target (flat 80491) = 30824 := of_decide_eq_true (by kernel_check_true)

private theorem move80492 : moveTest 80492 = true := by kernel_check_true
private theorem target80492 : target (flat 80492) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80493 : moveTest 80493 = true := by kernel_check_true
private theorem target80493 : target (flat 80493) = 30825 := of_decide_eq_true (by kernel_check_true)

private theorem move80494 : moveTest 80494 = true := by kernel_check_true
private theorem target80494 : target (flat 80494) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80495 : moveTest 80495 = true := by kernel_check_true
private theorem target80495 : target (flat 80495) = 30828 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 80488 ≤ a) (hi : a < 80496) :
    CheckedAddress a := by
  have choice : a = 80488 ∨ a = 80489 ∨ a = 80490 ∨ a = 80491 ∨ a = 80492 ∨ a = 80493 ∨ a = 80494 ∨ a = 80495 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80488]
    exact ⟨move80488, price30824⟩
  · unfold CheckedAddress
    rw [target80489]
    exact ⟨move80489, price30830⟩
  · unfold CheckedAddress
    rw [target80490]
    exact ⟨move80490, price30830⟩
  · unfold CheckedAddress
    rw [target80491]
    exact ⟨move80491, price30824⟩
  · unfold CheckedAddress
    rw [target80492]
    exact ⟨move80492, price30819⟩
  · unfold CheckedAddress
    rw [target80493]
    exact ⟨move80493, price30825⟩
  · unfold CheckedAddress
    rw [target80494]
    exact ⟨move80494, price30822⟩
  · unfold CheckedAddress
    rw [target80495]
    exact ⟨move80495, price30828⟩

end Levine.RankThreeLowCharts.Chart513
