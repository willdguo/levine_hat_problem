import Levine.RankThreeLowCharts.Chart85SharedShards.Input
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart85SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart85
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move30847 : moveTest 30847 = true := by kernel_check_true
private theorem target30847 : target (flat 30847) = 9315 := of_decide_eq_true (by kernel_check_true)

private theorem move30848 : moveTest 30848 = true := by kernel_check_true
private theorem target30848 : target (flat 30848) = 9319 := of_decide_eq_true (by kernel_check_true)

private theorem move30849 : moveTest 30849 = true := by kernel_check_true
private theorem target30849 : target (flat 30849) = 9304 := of_decide_eq_true (by kernel_check_true)

private theorem move30850 : moveTest 30850 = true := by kernel_check_true
private theorem target30850 : target (flat 30850) = 9314 := of_decide_eq_true (by kernel_check_true)

private theorem move30851 : moveTest 30851 = true := by kernel_check_true
private theorem target30851 : target (flat 30851) = 9321 := of_decide_eq_true (by kernel_check_true)

private theorem move30852 : moveTest 30852 = true := by kernel_check_true
private theorem target30852 : target (flat 30852) = 9323 := of_decide_eq_true (by kernel_check_true)

private theorem move30853 : moveTest 30853 = true := by kernel_check_true
private theorem target30853 : target (flat 30853) = 9313 := of_decide_eq_true (by kernel_check_true)

private theorem move30854 : moveTest 30854 = true := by kernel_check_true
private theorem target30854 : target (flat 30854) = 9307 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 30847 ≤ a) (hi : a < 30855) :
    CheckedAddress a := by
  have choice : a = 30847 ∨ a = 30848 ∨ a = 30849 ∨ a = 30850 ∨ a = 30851 ∨ a = 30852 ∨ a = 30853 ∨ a = 30854 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target30847]
    exact ⟨move30847, price9315⟩
  · unfold CheckedAddress
    rw [target30848]
    exact ⟨move30848, price9319⟩
  · unfold CheckedAddress
    rw [target30849]
    exact ⟨move30849, price9304⟩
  · unfold CheckedAddress
    rw [target30850]
    exact ⟨move30850, price9314⟩
  · unfold CheckedAddress
    rw [target30851]
    exact ⟨move30851, price9321⟩
  · unfold CheckedAddress
    rw [target30852]
    exact ⟨move30852, price9323⟩
  · unfold CheckedAddress
    rw [target30853]
    exact ⟨move30853, price9313⟩
  · unfold CheckedAddress
    rw [target30854]
    exact ⟨move30854, price9307⟩

end Levine.RankThreeLowCharts.Chart85
