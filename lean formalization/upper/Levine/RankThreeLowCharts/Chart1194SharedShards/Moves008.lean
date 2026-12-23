import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices010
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

private theorem move110524 : moveTest 110524 = true := by kernel_check_true
private theorem target110524 : target (flat 110524) = 46750 := of_decide_eq_true (by kernel_check_true)

private theorem move110525 : moveTest 110525 = true := by kernel_check_true
private theorem target110525 : target (flat 110525) = 46751 := of_decide_eq_true (by kernel_check_true)

private theorem move110526 : moveTest 110526 = true := by kernel_check_true
private theorem target110526 : target (flat 110526) = 46725 := of_decide_eq_true (by kernel_check_true)

private theorem move110527 : moveTest 110527 = true := by kernel_check_true
private theorem target110527 : target (flat 110527) = 46766 := of_decide_eq_true (by kernel_check_true)

private theorem move110528 : moveTest 110528 = true := by kernel_check_true
private theorem target110528 : target (flat 110528) = 46743 := of_decide_eq_true (by kernel_check_true)

private theorem move110529 : moveTest 110529 = true := by kernel_check_true
private theorem target110529 : target (flat 110529) = 46755 := of_decide_eq_true (by kernel_check_true)

private theorem move110530 : moveTest 110530 = true := by kernel_check_true
private theorem target110530 : target (flat 110530) = 46765 := of_decide_eq_true (by kernel_check_true)

private theorem move110531 : moveTest 110531 = true := by kernel_check_true
private theorem target110531 : target (flat 110531) = 46741 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 110524 ≤ a) (hi : a < 110532) :
    CheckedAddress a := by
  have choice : a = 110524 ∨ a = 110525 ∨ a = 110526 ∨ a = 110527 ∨ a = 110528 ∨ a = 110529 ∨ a = 110530 ∨ a = 110531 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110524]
    exact ⟨move110524, price46750⟩
  · unfold CheckedAddress
    rw [target110525]
    exact ⟨move110525, price46751⟩
  · unfold CheckedAddress
    rw [target110526]
    exact ⟨move110526, price46725⟩
  · unfold CheckedAddress
    rw [target110527]
    exact ⟨move110527, price46766⟩
  · unfold CheckedAddress
    rw [target110528]
    exact ⟨move110528, price46743⟩
  · unfold CheckedAddress
    rw [target110529]
    exact ⟨move110529, price46755⟩
  · unfold CheckedAddress
    rw [target110530]
    exact ⟨move110530, price46765⟩
  · unfold CheckedAddress
    rw [target110531]
    exact ⟨move110531, price46741⟩

end Levine.RankThreeLowCharts.Chart1194
