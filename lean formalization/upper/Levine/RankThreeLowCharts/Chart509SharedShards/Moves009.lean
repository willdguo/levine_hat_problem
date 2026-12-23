import Levine.RankThreeLowCharts.Chart509SharedShards.Input
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart509SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart509
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80360 : moveTest 80360 = true := by kernel_check_true
private theorem target80360 : target (flat 80360) = 30772 := of_decide_eq_true (by kernel_check_true)

private theorem move80361 : moveTest 80361 = true := by kernel_check_true
private theorem target80361 : target (flat 80361) = 30778 := of_decide_eq_true (by kernel_check_true)

private theorem move80362 : moveTest 80362 = true := by kernel_check_true
private theorem target80362 : target (flat 80362) = 30757 := of_decide_eq_true (by kernel_check_true)

private theorem move80363 : moveTest 80363 = true := by kernel_check_true
private theorem target80363 : target (flat 80363) = 30741 := of_decide_eq_true (by kernel_check_true)

private theorem move80364 : moveTest 80364 = true := by kernel_check_true
private theorem target80364 : target (flat 80364) = 30756 := of_decide_eq_true (by kernel_check_true)

private theorem move80365 : moveTest 80365 = true := by kernel_check_true
private theorem target80365 : target (flat 80365) = 30741 := of_decide_eq_true (by kernel_check_true)

private theorem move80366 : moveTest 80366 = true := by kernel_check_true
private theorem target80366 : target (flat 80366) = 30743 := of_decide_eq_true (by kernel_check_true)

private theorem move80367 : moveTest 80367 = true := by kernel_check_true
private theorem target80367 : target (flat 80367) = 30757 := of_decide_eq_true (by kernel_check_true)

private theorem move80368 : moveTest 80368 = true := by kernel_check_true
private theorem target80368 : target (flat 80368) = 30777 := of_decide_eq_true (by kernel_check_true)

private theorem move80369 : moveTest 80369 = true := by kernel_check_true
private theorem target80369 : target (flat 80369) = 30734 := of_decide_eq_true (by kernel_check_true)

private theorem move80370 : moveTest 80370 = true := by kernel_check_true
private theorem target80370 : target (flat 80370) = 30771 := of_decide_eq_true (by kernel_check_true)

private theorem move80371 : moveTest 80371 = true := by kernel_check_true
private theorem target80371 : target (flat 80371) = 30774 := of_decide_eq_true (by kernel_check_true)

private theorem move80372 : moveTest 80372 = true := by kernel_check_true
private theorem target80372 : target (flat 80372) = 30736 := of_decide_eq_true (by kernel_check_true)

private theorem move80373 : moveTest 80373 = true := by kernel_check_true
private theorem target80373 : target (flat 80373) = 30771 := of_decide_eq_true (by kernel_check_true)

private theorem move80374 : moveTest 80374 = true := by kernel_check_true
private theorem target80374 : target (flat 80374) = 30777 := of_decide_eq_true (by kernel_check_true)

private theorem move80375 : moveTest 80375 = true := by kernel_check_true
private theorem target80375 : target (flat 80375) = 30779 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 80360 ≤ a) (hi : a < 80376) :
    CheckedAddress a := by
  have choice : a = 80360 ∨ a = 80361 ∨ a = 80362 ∨ a = 80363 ∨ a = 80364 ∨ a = 80365 ∨ a = 80366 ∨ a = 80367 ∨ a = 80368 ∨ a = 80369 ∨ a = 80370 ∨ a = 80371 ∨ a = 80372 ∨ a = 80373 ∨ a = 80374 ∨ a = 80375 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80360]
    exact ⟨move80360, price30772⟩
  · unfold CheckedAddress
    rw [target80361]
    exact ⟨move80361, price30778⟩
  · unfold CheckedAddress
    rw [target80362]
    exact ⟨move80362, price30757⟩
  · unfold CheckedAddress
    rw [target80363]
    exact ⟨move80363, price30741⟩
  · unfold CheckedAddress
    rw [target80364]
    exact ⟨move80364, price30756⟩
  · unfold CheckedAddress
    rw [target80365]
    exact ⟨move80365, price30741⟩
  · unfold CheckedAddress
    rw [target80366]
    exact ⟨move80366, price30743⟩
  · unfold CheckedAddress
    rw [target80367]
    exact ⟨move80367, price30757⟩
  · unfold CheckedAddress
    rw [target80368]
    exact ⟨move80368, price30777⟩
  · unfold CheckedAddress
    rw [target80369]
    exact ⟨move80369, price30734⟩
  · unfold CheckedAddress
    rw [target80370]
    exact ⟨move80370, price30771⟩
  · unfold CheckedAddress
    rw [target80371]
    exact ⟨move80371, price30774⟩
  · unfold CheckedAddress
    rw [target80372]
    exact ⟨move80372, price30736⟩
  · unfold CheckedAddress
    rw [target80373]
    exact ⟨move80373, price30771⟩
  · unfold CheckedAddress
    rw [target80374]
    exact ⟨move80374, price30777⟩
  · unfold CheckedAddress
    rw [target80375]
    exact ⟨move80375, price30779⟩

end Levine.RankThreeLowCharts.Chart509
