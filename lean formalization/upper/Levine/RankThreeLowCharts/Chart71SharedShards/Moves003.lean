import Levine.RankThreeLowCharts.Chart71SharedShards.Input
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27475 : moveTest 27475 = true := by kernel_check_true
private theorem target27475 : target (flat 27475) = 6694 := of_decide_eq_true (by kernel_check_true)

private theorem move27476 : moveTest 27476 = true := by kernel_check_true
private theorem target27476 : target (flat 27476) = 6690 := of_decide_eq_true (by kernel_check_true)

private theorem move27477 : moveTest 27477 = true := by kernel_check_true
private theorem target27477 : target (flat 27477) = 6680 := of_decide_eq_true (by kernel_check_true)

private theorem move27478 : moveTest 27478 = true := by kernel_check_true
private theorem target27478 : target (flat 27478) = 6662 := of_decide_eq_true (by kernel_check_true)

private theorem move27479 : moveTest 27479 = true := by kernel_check_true
private theorem target27479 : target (flat 27479) = 6672 := of_decide_eq_true (by kernel_check_true)

private theorem move27480 : moveTest 27480 = true := by kernel_check_true
private theorem target27480 : target (flat 27480) = 6688 := of_decide_eq_true (by kernel_check_true)

private theorem move27481 : moveTest 27481 = true := by kernel_check_true
private theorem target27481 : target (flat 27481) = 6660 := of_decide_eq_true (by kernel_check_true)

private theorem move27482 : moveTest 27482 = true := by kernel_check_true
private theorem target27482 : target (flat 27482) = 6670 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 27475 ≤ a) (hi : a < 27483) :
    CheckedAddress a := by
  have choice : a = 27475 ∨ a = 27476 ∨ a = 27477 ∨ a = 27478 ∨ a = 27479 ∨ a = 27480 ∨ a = 27481 ∨ a = 27482 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27475]
    exact ⟨move27475, price6694⟩
  · unfold CheckedAddress
    rw [target27476]
    exact ⟨move27476, price6690⟩
  · unfold CheckedAddress
    rw [target27477]
    exact ⟨move27477, price6680⟩
  · unfold CheckedAddress
    rw [target27478]
    exact ⟨move27478, price6662⟩
  · unfold CheckedAddress
    rw [target27479]
    exact ⟨move27479, price6672⟩
  · unfold CheckedAddress
    rw [target27480]
    exact ⟨move27480, price6688⟩
  · unfold CheckedAddress
    rw [target27481]
    exact ⟨move27481, price6660⟩
  · unfold CheckedAddress
    rw [target27482]
    exact ⟨move27482, price6670⟩

end Levine.RankThreeLowCharts.Chart71
