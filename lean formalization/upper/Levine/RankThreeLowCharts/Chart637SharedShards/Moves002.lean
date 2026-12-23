import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88669 : moveTest 88669 = true := by kernel_check_true
private theorem target88669 : target (flat 88669) = 36141 := of_decide_eq_true (by kernel_check_true)

private theorem move88670 : moveTest 88670 = true := by kernel_check_true
private theorem target88670 : target (flat 88670) = 36173 := of_decide_eq_true (by kernel_check_true)

private theorem move88671 : moveTest 88671 = true := by kernel_check_true
private theorem target88671 : target (flat 88671) = 36122 := of_decide_eq_true (by kernel_check_true)

private theorem move88672 : moveTest 88672 = true := by kernel_check_true
private theorem target88672 : target (flat 88672) = 36170 := of_decide_eq_true (by kernel_check_true)

private theorem move88673 : moveTest 88673 = true := by kernel_check_true
private theorem target88673 : target (flat 88673) = 36183 := of_decide_eq_true (by kernel_check_true)

private theorem move88674 : moveTest 88674 = true := by kernel_check_true
private theorem target88674 : target (flat 88674) = 36182 := of_decide_eq_true (by kernel_check_true)

private theorem move88675 : moveTest 88675 = true := by kernel_check_true
private theorem target88675 : target (flat 88675) = 36149 := of_decide_eq_true (by kernel_check_true)

private theorem move88676 : moveTest 88676 = true := by kernel_check_true
private theorem target88676 : target (flat 88676) = 36148 := of_decide_eq_true (by kernel_check_true)

private theorem move88677 : moveTest 88677 = true := by kernel_check_true
private theorem target88677 : target (flat 88677) = 36135 := of_decide_eq_true (by kernel_check_true)

private theorem move88678 : moveTest 88678 = true := by kernel_check_true
private theorem target88678 : target (flat 88678) = 36136 := of_decide_eq_true (by kernel_check_true)

private theorem move88679 : moveTest 88679 = true := by kernel_check_true
private theorem target88679 : target (flat 88679) = 36118 := of_decide_eq_true (by kernel_check_true)

private theorem move88680 : moveTest 88680 = true := by kernel_check_true
private theorem target88680 : target (flat 88680) = 36139 := of_decide_eq_true (by kernel_check_true)

private theorem move88681 : moveTest 88681 = true := by kernel_check_true
private theorem target88681 : target (flat 88681) = 36146 := of_decide_eq_true (by kernel_check_true)

private theorem move88682 : moveTest 88682 = true := by kernel_check_true
private theorem target88682 : target (flat 88682) = 36122 := of_decide_eq_true (by kernel_check_true)

private theorem move88683 : moveTest 88683 = true := by kernel_check_true
private theorem target88683 : target (flat 88683) = 36141 := of_decide_eq_true (by kernel_check_true)

private theorem move88684 : moveTest 88684 = true := by kernel_check_true
private theorem target88684 : target (flat 88684) = 36173 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 88669 ≤ a) (hi : a < 88685) :
    CheckedAddress a := by
  have choice : a = 88669 ∨ a = 88670 ∨ a = 88671 ∨ a = 88672 ∨ a = 88673 ∨ a = 88674 ∨ a = 88675 ∨ a = 88676 ∨ a = 88677 ∨ a = 88678 ∨ a = 88679 ∨ a = 88680 ∨ a = 88681 ∨ a = 88682 ∨ a = 88683 ∨ a = 88684 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88669]
    exact ⟨move88669, price36141⟩
  · unfold CheckedAddress
    rw [target88670]
    exact ⟨move88670, price36173⟩
  · unfold CheckedAddress
    rw [target88671]
    exact ⟨move88671, price36122⟩
  · unfold CheckedAddress
    rw [target88672]
    exact ⟨move88672, price36170⟩
  · unfold CheckedAddress
    rw [target88673]
    exact ⟨move88673, price36183⟩
  · unfold CheckedAddress
    rw [target88674]
    exact ⟨move88674, price36182⟩
  · unfold CheckedAddress
    rw [target88675]
    exact ⟨move88675, price36149⟩
  · unfold CheckedAddress
    rw [target88676]
    exact ⟨move88676, price36148⟩
  · unfold CheckedAddress
    rw [target88677]
    exact ⟨move88677, price36135⟩
  · unfold CheckedAddress
    rw [target88678]
    exact ⟨move88678, price36136⟩
  · unfold CheckedAddress
    rw [target88679]
    exact ⟨move88679, price36118⟩
  · unfold CheckedAddress
    rw [target88680]
    exact ⟨move88680, price36139⟩
  · unfold CheckedAddress
    rw [target88681]
    exact ⟨move88681, price36146⟩
  · unfold CheckedAddress
    rw [target88682]
    exact ⟨move88682, price36122⟩
  · unfold CheckedAddress
    rw [target88683]
    exact ⟨move88683, price36141⟩
  · unfold CheckedAddress
    rw [target88684]
    exact ⟨move88684, price36173⟩

end Levine.RankThreeLowCharts.Chart637
