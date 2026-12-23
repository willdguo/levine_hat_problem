import Levine.RankThreeLowCharts.Chart637SharedShards.Input
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart637SharedShards.Prices007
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

private theorem move88653 : moveTest 88653 = true := by kernel_check_true
private theorem target88653 : target (flat 88653) = 36174 := of_decide_eq_true (by kernel_check_true)

private theorem move88654 : moveTest 88654 = true := by kernel_check_true
private theorem target88654 : target (flat 88654) = 36123 := of_decide_eq_true (by kernel_check_true)

private theorem move88655 : moveTest 88655 = true := by kernel_check_true
private theorem target88655 : target (flat 88655) = 36144 := of_decide_eq_true (by kernel_check_true)

private theorem move88656 : moveTest 88656 = true := by kernel_check_true
private theorem target88656 : target (flat 88656) = 36179 := of_decide_eq_true (by kernel_check_true)

private theorem move88657 : moveTest 88657 = true := by kernel_check_true
private theorem target88657 : target (flat 88657) = 36140 := of_decide_eq_true (by kernel_check_true)

private theorem move88658 : moveTest 88658 = true := by kernel_check_true
private theorem target88658 : target (flat 88658) = 36169 := of_decide_eq_true (by kernel_check_true)

private theorem move88659 : moveTest 88659 = true := by kernel_check_true
private theorem target88659 : target (flat 88659) = 36121 := of_decide_eq_true (by kernel_check_true)

private theorem move88660 : moveTest 88660 = true := by kernel_check_true
private theorem target88660 : target (flat 88660) = 36163 := of_decide_eq_true (by kernel_check_true)

private theorem move88661 : moveTest 88661 = true := by kernel_check_true
private theorem target88661 : target (flat 88661) = 36183 := of_decide_eq_true (by kernel_check_true)

private theorem move88662 : moveTest 88662 = true := by kernel_check_true
private theorem target88662 : target (flat 88662) = 36181 := of_decide_eq_true (by kernel_check_true)

private theorem move88663 : moveTest 88663 = true := by kernel_check_true
private theorem target88663 : target (flat 88663) = 36149 := of_decide_eq_true (by kernel_check_true)

private theorem move88664 : moveTest 88664 = true := by kernel_check_true
private theorem target88664 : target (flat 88664) = 36147 := of_decide_eq_true (by kernel_check_true)

private theorem move88665 : moveTest 88665 = true := by kernel_check_true
private theorem target88665 : target (flat 88665) = 36175 := of_decide_eq_true (by kernel_check_true)

private theorem move88666 : moveTest 88666 = true := by kernel_check_true
private theorem target88666 : target (flat 88666) = 36123 := of_decide_eq_true (by kernel_check_true)

private theorem move88667 : moveTest 88667 = true := by kernel_check_true
private theorem target88667 : target (flat 88667) = 36144 := of_decide_eq_true (by kernel_check_true)

private theorem move88668 : moveTest 88668 = true := by kernel_check_true
private theorem target88668 : target (flat 88668) = 36179 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 88653 ≤ a) (hi : a < 88669) :
    CheckedAddress a := by
  have choice : a = 88653 ∨ a = 88654 ∨ a = 88655 ∨ a = 88656 ∨ a = 88657 ∨ a = 88658 ∨ a = 88659 ∨ a = 88660 ∨ a = 88661 ∨ a = 88662 ∨ a = 88663 ∨ a = 88664 ∨ a = 88665 ∨ a = 88666 ∨ a = 88667 ∨ a = 88668 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88653]
    exact ⟨move88653, price36174⟩
  · unfold CheckedAddress
    rw [target88654]
    exact ⟨move88654, price36123⟩
  · unfold CheckedAddress
    rw [target88655]
    exact ⟨move88655, price36144⟩
  · unfold CheckedAddress
    rw [target88656]
    exact ⟨move88656, price36179⟩
  · unfold CheckedAddress
    rw [target88657]
    exact ⟨move88657, price36140⟩
  · unfold CheckedAddress
    rw [target88658]
    exact ⟨move88658, price36169⟩
  · unfold CheckedAddress
    rw [target88659]
    exact ⟨move88659, price36121⟩
  · unfold CheckedAddress
    rw [target88660]
    exact ⟨move88660, price36163⟩
  · unfold CheckedAddress
    rw [target88661]
    exact ⟨move88661, price36183⟩
  · unfold CheckedAddress
    rw [target88662]
    exact ⟨move88662, price36181⟩
  · unfold CheckedAddress
    rw [target88663]
    exact ⟨move88663, price36149⟩
  · unfold CheckedAddress
    rw [target88664]
    exact ⟨move88664, price36147⟩
  · unfold CheckedAddress
    rw [target88665]
    exact ⟨move88665, price36175⟩
  · unfold CheckedAddress
    rw [target88666]
    exact ⟨move88666, price36123⟩
  · unfold CheckedAddress
    rw [target88667]
    exact ⟨move88667, price36144⟩
  · unfold CheckedAddress
    rw [target88668]
    exact ⟨move88668, price36179⟩

end Levine.RankThreeLowCharts.Chart637
