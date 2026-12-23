import Levine.RankThreeLowCharts.Chart561SharedShards.Input
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart561SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart561
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move84178 : moveTest 84178 = true := by kernel_check_true
private theorem target84178 : target (flat 84178) = 33253 := of_decide_eq_true (by kernel_check_true)

private theorem move84179 : moveTest 84179 = true := by kernel_check_true
private theorem target84179 : target (flat 84179) = 33257 := of_decide_eq_true (by kernel_check_true)

private theorem move84180 : moveTest 84180 = true := by kernel_check_true
private theorem target84180 : target (flat 84180) = 33255 := of_decide_eq_true (by kernel_check_true)

private theorem move84181 : moveTest 84181 = true := by kernel_check_true
private theorem target84181 : target (flat 84181) = 33258 := of_decide_eq_true (by kernel_check_true)

private theorem move84182 : moveTest 84182 = true := by kernel_check_true
private theorem target84182 : target (flat 84182) = 33274 := of_decide_eq_true (by kernel_check_true)

private theorem move84183 : moveTest 84183 = true := by kernel_check_true
private theorem target84183 : target (flat 84183) = 33279 := of_decide_eq_true (by kernel_check_true)

private theorem move84184 : moveTest 84184 = true := by kernel_check_true
private theorem target84184 : target (flat 84184) = 33239 := of_decide_eq_true (by kernel_check_true)

private theorem move84185 : moveTest 84185 = true := by kernel_check_true
private theorem target84185 : target (flat 84185) = 33238 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 84178 ≤ a) (hi : a < 84186) :
    CheckedAddress a := by
  have choice : a = 84178 ∨ a = 84179 ∨ a = 84180 ∨ a = 84181 ∨ a = 84182 ∨ a = 84183 ∨ a = 84184 ∨ a = 84185 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target84178]
    exact ⟨move84178, price33253⟩
  · unfold CheckedAddress
    rw [target84179]
    exact ⟨move84179, price33257⟩
  · unfold CheckedAddress
    rw [target84180]
    exact ⟨move84180, price33255⟩
  · unfold CheckedAddress
    rw [target84181]
    exact ⟨move84181, price33258⟩
  · unfold CheckedAddress
    rw [target84182]
    exact ⟨move84182, price33274⟩
  · unfold CheckedAddress
    rw [target84183]
    exact ⟨move84183, price33279⟩
  · unfold CheckedAddress
    rw [target84184]
    exact ⟨move84184, price33239⟩
  · unfold CheckedAddress
    rw [target84185]
    exact ⟨move84185, price33238⟩

end Levine.RankThreeLowCharts.Chart561
