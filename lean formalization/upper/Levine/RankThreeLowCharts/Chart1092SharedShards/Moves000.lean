import Levine.RankThreeLowCharts.Chart1092SharedShards.Input
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1092SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1092
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move108997 : moveTest 108997 = true := by kernel_check_true
private theorem target108997 : target (flat 108997) = 45823 := of_decide_eq_true (by kernel_check_true)

private theorem move108998 : moveTest 108998 = true := by kernel_check_true
private theorem target108998 : target (flat 108998) = 45824 := of_decide_eq_true (by kernel_check_true)

private theorem move108999 : moveTest 108999 = true := by kernel_check_true
private theorem target108999 : target (flat 108999) = 45811 := of_decide_eq_true (by kernel_check_true)

private theorem move109000 : moveTest 109000 = true := by kernel_check_true
private theorem target109000 : target (flat 109000) = 45812 := of_decide_eq_true (by kernel_check_true)

private theorem move109001 : moveTest 109001 = true := by kernel_check_true
private theorem target109001 : target (flat 109001) = 45825 := of_decide_eq_true (by kernel_check_true)

private theorem move109002 : moveTest 109002 = true := by kernel_check_true
private theorem target109002 : target (flat 109002) = 45826 := of_decide_eq_true (by kernel_check_true)

private theorem move109003 : moveTest 109003 = true := by kernel_check_true
private theorem target109003 : target (flat 109003) = 45791 := of_decide_eq_true (by kernel_check_true)

private theorem move109004 : moveTest 109004 = true := by kernel_check_true
private theorem target109004 : target (flat 109004) = 45792 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 108997 ≤ a) (hi : a < 109005) :
    CheckedAddress a := by
  have choice : a = 108997 ∨ a = 108998 ∨ a = 108999 ∨ a = 109000 ∨ a = 109001 ∨ a = 109002 ∨ a = 109003 ∨ a = 109004 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target108997]
    exact ⟨move108997, price45823⟩
  · unfold CheckedAddress
    rw [target108998]
    exact ⟨move108998, price45824⟩
  · unfold CheckedAddress
    rw [target108999]
    exact ⟨move108999, price45811⟩
  · unfold CheckedAddress
    rw [target109000]
    exact ⟨move109000, price45812⟩
  · unfold CheckedAddress
    rw [target109001]
    exact ⟨move109001, price45825⟩
  · unfold CheckedAddress
    rw [target109002]
    exact ⟨move109002, price45826⟩
  · unfold CheckedAddress
    rw [target109003]
    exact ⟨move109003, price45791⟩
  · unfold CheckedAddress
    rw [target109004]
    exact ⟨move109004, price45792⟩

end Levine.RankThreeLowCharts.Chart1092
