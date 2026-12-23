import Levine.RankThreeLowCharts.Chart219SharedShards.Input
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart219SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart219
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move45617 : moveTest 45617 = true := by kernel_check_true
private theorem target45617 : target (flat 45617) = 16620 := of_decide_eq_true (by kernel_check_true)

private theorem move45618 : moveTest 45618 = true := by kernel_check_true
private theorem target45618 : target (flat 45618) = 16619 := of_decide_eq_true (by kernel_check_true)

private theorem move45619 : moveTest 45619 = true := by kernel_check_true
private theorem target45619 : target (flat 45619) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45620 : moveTest 45620 = true := by kernel_check_true
private theorem target45620 : target (flat 45620) = 16638 := of_decide_eq_true (by kernel_check_true)

private theorem move45621 : moveTest 45621 = true := by kernel_check_true
private theorem target45621 : target (flat 45621) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45622 : moveTest 45622 = true := by kernel_check_true
private theorem target45622 : target (flat 45622) = 16637 := of_decide_eq_true (by kernel_check_true)

private theorem move45623 : moveTest 45623 = true := by kernel_check_true
private theorem target45623 : target (flat 45623) = 16617 := of_decide_eq_true (by kernel_check_true)

private theorem move45624 : moveTest 45624 = true := by kernel_check_true
private theorem target45624 : target (flat 45624) = 16617 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 45617 ≤ a) (hi : a < 45625) :
    CheckedAddress a := by
  have choice : a = 45617 ∨ a = 45618 ∨ a = 45619 ∨ a = 45620 ∨ a = 45621 ∨ a = 45622 ∨ a = 45623 ∨ a = 45624 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target45617]
    exact ⟨move45617, price16620⟩
  · unfold CheckedAddress
    rw [target45618]
    exact ⟨move45618, price16619⟩
  · unfold CheckedAddress
    rw [target45619]
    exact ⟨move45619, price16638⟩
  · unfold CheckedAddress
    rw [target45620]
    exact ⟨move45620, price16638⟩
  · unfold CheckedAddress
    rw [target45621]
    exact ⟨move45621, price16637⟩
  · unfold CheckedAddress
    rw [target45622]
    exact ⟨move45622, price16637⟩
  · unfold CheckedAddress
    rw [target45623]
    exact ⟨move45623, price16617⟩
  · unfold CheckedAddress
    rw [target45624]
    exact ⟨move45624, price16617⟩

end Levine.RankThreeLowCharts.Chart219
