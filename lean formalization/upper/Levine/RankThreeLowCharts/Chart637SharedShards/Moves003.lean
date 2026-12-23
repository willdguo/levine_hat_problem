import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart637
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88685 : moveTest 88685 = true := by kernel_check_true
private theorem target88685 : target (flat 88685) = 36182 := of_decide_eq_true (by kernel_check_true)

private theorem move88686 : moveTest 88686 = true := by kernel_check_true
private theorem target88686 : target (flat 88686) = 36148 := of_decide_eq_true (by kernel_check_true)

private theorem move88687 : moveTest 88687 = true := by kernel_check_true
private theorem target88687 : target (flat 88687) = 36164 := of_decide_eq_true (by kernel_check_true)

private theorem move88688 : moveTest 88688 = true := by kernel_check_true
private theorem target88688 : target (flat 88688) = 36121 := of_decide_eq_true (by kernel_check_true)

private theorem move88689 : moveTest 88689 = true := by kernel_check_true
private theorem target88689 : target (flat 88689) = 36140 := of_decide_eq_true (by kernel_check_true)

private theorem move88690 : moveTest 88690 = true := by kernel_check_true
private theorem target88690 : target (flat 88690) = 36169 := of_decide_eq_true (by kernel_check_true)

private theorem move88691 : moveTest 88691 = true := by kernel_check_true
private theorem target88691 : target (flat 88691) = 36181 := of_decide_eq_true (by kernel_check_true)

private theorem move88692 : moveTest 88692 = true := by kernel_check_true
private theorem target88692 : target (flat 88692) = 36147 := of_decide_eq_true (by kernel_check_true)

private theorem move88693 : moveTest 88693 = true := by kernel_check_true
private theorem target88693 : target (flat 88693) = 36143 := of_decide_eq_true (by kernel_check_true)

private theorem move88694 : moveTest 88694 = true := by kernel_check_true
private theorem target88694 : target (flat 88694) = 36138 := of_decide_eq_true (by kernel_check_true)

private theorem move88695 : moveTest 88695 = true := by kernel_check_true
private theorem target88695 : target (flat 88695) = 36178 := of_decide_eq_true (by kernel_check_true)

private theorem move88696 : moveTest 88696 = true := by kernel_check_true
private theorem target88696 : target (flat 88696) = 36167 := of_decide_eq_true (by kernel_check_true)

private theorem move88697 : moveTest 88697 = true := by kernel_check_true
private theorem target88697 : target (flat 88697) = 36177 := of_decide_eq_true (by kernel_check_true)

private theorem move88698 : moveTest 88698 = true := by kernel_check_true
private theorem target88698 : target (flat 88698) = 36178 := of_decide_eq_true (by kernel_check_true)

private theorem move88699 : moveTest 88699 = true := by kernel_check_true
private theorem target88699 : target (flat 88699) = 36172 := of_decide_eq_true (by kernel_check_true)

private theorem move88700 : moveTest 88700 = true := by kernel_check_true
private theorem target88700 : target (flat 88700) = 36166 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 88685 ≤ a) (hi : a < 88701) :
    CheckedAddress a := by
  have choice : a = 88685 ∨ a = 88686 ∨ a = 88687 ∨ a = 88688 ∨ a = 88689 ∨ a = 88690 ∨ a = 88691 ∨ a = 88692 ∨ a = 88693 ∨ a = 88694 ∨ a = 88695 ∨ a = 88696 ∨ a = 88697 ∨ a = 88698 ∨ a = 88699 ∨ a = 88700 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88685]
    exact ⟨move88685, price36182⟩
  · unfold CheckedAddress
    rw [target88686]
    exact ⟨move88686, price36148⟩
  · unfold CheckedAddress
    rw [target88687]
    exact ⟨move88687, price36164⟩
  · unfold CheckedAddress
    rw [target88688]
    exact ⟨move88688, price36121⟩
  · unfold CheckedAddress
    rw [target88689]
    exact ⟨move88689, price36140⟩
  · unfold CheckedAddress
    rw [target88690]
    exact ⟨move88690, price36169⟩
  · unfold CheckedAddress
    rw [target88691]
    exact ⟨move88691, price36181⟩
  · unfold CheckedAddress
    rw [target88692]
    exact ⟨move88692, price36147⟩
  · unfold CheckedAddress
    rw [target88693]
    exact ⟨move88693, price36143⟩
  · unfold CheckedAddress
    rw [target88694]
    exact ⟨move88694, price36138⟩
  · unfold CheckedAddress
    rw [target88695]
    exact ⟨move88695, price36178⟩
  · unfold CheckedAddress
    rw [target88696]
    exact ⟨move88696, price36167⟩
  · unfold CheckedAddress
    rw [target88697]
    exact ⟨move88697, price36177⟩
  · unfold CheckedAddress
    rw [target88698]
    exact ⟨move88698, price36178⟩
  · unfold CheckedAddress
    rw [target88699]
    exact ⟨move88699, price36172⟩
  · unfold CheckedAddress
    rw [target88700]
    exact ⟨move88700, price36166⟩

end Levine.RankThreeLowCharts.Chart637
