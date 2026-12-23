import Levine.RankThreeLowCharts.Chart406SharedShards.Input
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart406SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart406
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67358 : moveTest 67358 = true := by kernel_check_true
private theorem target67358 : target (flat 67358) = 23854 := of_decide_eq_true (by kernel_check_true)

private theorem move67359 : moveTest 67359 = true := by kernel_check_true
private theorem target67359 : target (flat 67359) = 23858 := of_decide_eq_true (by kernel_check_true)

private theorem move67360 : moveTest 67360 = true := by kernel_check_true
private theorem target67360 : target (flat 67360) = 23868 := of_decide_eq_true (by kernel_check_true)

private theorem move67361 : moveTest 67361 = true := by kernel_check_true
private theorem target67361 : target (flat 67361) = 23868 := of_decide_eq_true (by kernel_check_true)

private theorem move67362 : moveTest 67362 = true := by kernel_check_true
private theorem target67362 : target (flat 67362) = 23892 := of_decide_eq_true (by kernel_check_true)

private theorem move67363 : moveTest 67363 = true := by kernel_check_true
private theorem target67363 : target (flat 67363) = 23818 := of_decide_eq_true (by kernel_check_true)

private theorem move67364 : moveTest 67364 = true := by kernel_check_true
private theorem target67364 : target (flat 67364) = 23812 := of_decide_eq_true (by kernel_check_true)

private theorem move67365 : moveTest 67365 = true := by kernel_check_true
private theorem target67365 : target (flat 67365) = 23812 := of_decide_eq_true (by kernel_check_true)

private theorem move67366 : moveTest 67366 = true := by kernel_check_true
private theorem target67366 : target (flat 67366) = 23803 := of_decide_eq_true (by kernel_check_true)

private theorem move67367 : moveTest 67367 = true := by kernel_check_true
private theorem target67367 : target (flat 67367) = 23853 := of_decide_eq_true (by kernel_check_true)

private theorem move67368 : moveTest 67368 = true := by kernel_check_true
private theorem target67368 : target (flat 67368) = 23853 := of_decide_eq_true (by kernel_check_true)

private theorem move67369 : moveTest 67369 = true := by kernel_check_true
private theorem target67369 : target (flat 67369) = 23866 := of_decide_eq_true (by kernel_check_true)

private theorem move67370 : moveTest 67370 = true := by kernel_check_true
private theorem target67370 : target (flat 67370) = 23882 := of_decide_eq_true (by kernel_check_true)

private theorem move67371 : moveTest 67371 = true := by kernel_check_true
private theorem target67371 : target (flat 67371) = 23882 := of_decide_eq_true (by kernel_check_true)

private theorem move67372 : moveTest 67372 = true := by kernel_check_true
private theorem target67372 : target (flat 67372) = 23805 := of_decide_eq_true (by kernel_check_true)

private theorem move67373 : moveTest 67373 = true := by kernel_check_true
private theorem target67373 : target (flat 67373) = 23820 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 67358 ≤ a) (hi : a < 67374) :
    CheckedAddress a := by
  have choice : a = 67358 ∨ a = 67359 ∨ a = 67360 ∨ a = 67361 ∨ a = 67362 ∨ a = 67363 ∨ a = 67364 ∨ a = 67365 ∨ a = 67366 ∨ a = 67367 ∨ a = 67368 ∨ a = 67369 ∨ a = 67370 ∨ a = 67371 ∨ a = 67372 ∨ a = 67373 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67358]
    exact ⟨move67358, price23854⟩
  · unfold CheckedAddress
    rw [target67359]
    exact ⟨move67359, price23858⟩
  · unfold CheckedAddress
    rw [target67360]
    exact ⟨move67360, price23868⟩
  · unfold CheckedAddress
    rw [target67361]
    exact ⟨move67361, price23868⟩
  · unfold CheckedAddress
    rw [target67362]
    exact ⟨move67362, price23892⟩
  · unfold CheckedAddress
    rw [target67363]
    exact ⟨move67363, price23818⟩
  · unfold CheckedAddress
    rw [target67364]
    exact ⟨move67364, price23812⟩
  · unfold CheckedAddress
    rw [target67365]
    exact ⟨move67365, price23812⟩
  · unfold CheckedAddress
    rw [target67366]
    exact ⟨move67366, price23803⟩
  · unfold CheckedAddress
    rw [target67367]
    exact ⟨move67367, price23853⟩
  · unfold CheckedAddress
    rw [target67368]
    exact ⟨move67368, price23853⟩
  · unfold CheckedAddress
    rw [target67369]
    exact ⟨move67369, price23866⟩
  · unfold CheckedAddress
    rw [target67370]
    exact ⟨move67370, price23882⟩
  · unfold CheckedAddress
    rw [target67371]
    exact ⟨move67371, price23882⟩
  · unfold CheckedAddress
    rw [target67372]
    exact ⟨move67372, price23805⟩
  · unfold CheckedAddress
    rw [target67373]
    exact ⟨move67373, price23820⟩

end Levine.RankThreeLowCharts.Chart406
