import Levine.RankThreeLowCharts.Chart634SharedShards.Input
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart634SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart634
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move88599 : moveTest 88599 = true := by kernel_check_true
private theorem target88599 : target (flat 88599) = 36090 := of_decide_eq_true (by kernel_check_true)

private theorem move88600 : moveTest 88600 = true := by kernel_check_true
private theorem target88600 : target (flat 88600) = 36091 := of_decide_eq_true (by kernel_check_true)

private theorem move88601 : moveTest 88601 = true := by kernel_check_true
private theorem target88601 : target (flat 88601) = 36085 := of_decide_eq_true (by kernel_check_true)

private theorem move88602 : moveTest 88602 = true := by kernel_check_true
private theorem target88602 : target (flat 88602) = 36082 := of_decide_eq_true (by kernel_check_true)

private theorem move88603 : moveTest 88603 = true := by kernel_check_true
private theorem target88603 : target (flat 88603) = 36073 := of_decide_eq_true (by kernel_check_true)

private theorem move88604 : moveTest 88604 = true := by kernel_check_true
private theorem target88604 : target (flat 88604) = 36087 := of_decide_eq_true (by kernel_check_true)

private theorem move88605 : moveTest 88605 = true := by kernel_check_true
private theorem target88605 : target (flat 88605) = 36077 := of_decide_eq_true (by kernel_check_true)

private theorem move88606 : moveTest 88606 = true := by kernel_check_true
private theorem target88606 : target (flat 88606) = 36088 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 88599 ≤ a) (hi : a < 88607) :
    CheckedAddress a := by
  have choice : a = 88599 ∨ a = 88600 ∨ a = 88601 ∨ a = 88602 ∨ a = 88603 ∨ a = 88604 ∨ a = 88605 ∨ a = 88606 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target88599]
    exact ⟨move88599, price36090⟩
  · unfold CheckedAddress
    rw [target88600]
    exact ⟨move88600, price36091⟩
  · unfold CheckedAddress
    rw [target88601]
    exact ⟨move88601, price36085⟩
  · unfold CheckedAddress
    rw [target88602]
    exact ⟨move88602, price36082⟩
  · unfold CheckedAddress
    rw [target88603]
    exact ⟨move88603, price36073⟩
  · unfold CheckedAddress
    rw [target88604]
    exact ⟨move88604, price36087⟩
  · unfold CheckedAddress
    rw [target88605]
    exact ⟨move88605, price36077⟩
  · unfold CheckedAddress
    rw [target88606]
    exact ⟨move88606, price36088⟩

end Levine.RankThreeLowCharts.Chart634
