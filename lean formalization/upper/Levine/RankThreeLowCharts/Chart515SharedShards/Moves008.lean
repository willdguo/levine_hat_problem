import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80882 : moveTest 80882 = true := by kernel_check_true
private theorem target80882 : target (flat 80882) = 30893 := of_decide_eq_true (by kernel_check_true)

private theorem move80883 : moveTest 80883 = true := by kernel_check_true
private theorem target80883 : target (flat 80883) = 30916 := of_decide_eq_true (by kernel_check_true)

private theorem move80884 : moveTest 80884 = true := by kernel_check_true
private theorem target80884 : target (flat 80884) = 30932 := of_decide_eq_true (by kernel_check_true)

private theorem move80885 : moveTest 80885 = true := by kernel_check_true
private theorem target80885 : target (flat 80885) = 30915 := of_decide_eq_true (by kernel_check_true)

private theorem move80886 : moveTest 80886 = true := by kernel_check_true
private theorem target80886 : target (flat 80886) = 30931 := of_decide_eq_true (by kernel_check_true)

private theorem move80887 : moveTest 80887 = true := by kernel_check_true
private theorem target80887 : target (flat 80887) = 30932 := of_decide_eq_true (by kernel_check_true)

private theorem move80888 : moveTest 80888 = true := by kernel_check_true
private theorem target80888 : target (flat 80888) = 30931 := of_decide_eq_true (by kernel_check_true)

private theorem move80889 : moveTest 80889 = true := by kernel_check_true
private theorem target80889 : target (flat 80889) = 30907 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 80882 ≤ a) (hi : a < 80890) :
    CheckedAddress a := by
  have choice : a = 80882 ∨ a = 80883 ∨ a = 80884 ∨ a = 80885 ∨ a = 80886 ∨ a = 80887 ∨ a = 80888 ∨ a = 80889 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80882]
    exact ⟨move80882, price30893⟩
  · unfold CheckedAddress
    rw [target80883]
    exact ⟨move80883, price30916⟩
  · unfold CheckedAddress
    rw [target80884]
    exact ⟨move80884, price30932⟩
  · unfold CheckedAddress
    rw [target80885]
    exact ⟨move80885, price30915⟩
  · unfold CheckedAddress
    rw [target80886]
    exact ⟨move80886, price30931⟩
  · unfold CheckedAddress
    rw [target80887]
    exact ⟨move80887, price30932⟩
  · unfold CheckedAddress
    rw [target80888]
    exact ⟨move80888, price30931⟩
  · unfold CheckedAddress
    rw [target80889]
    exact ⟨move80889, price30907⟩

end Levine.RankThreeLowCharts.Chart515
