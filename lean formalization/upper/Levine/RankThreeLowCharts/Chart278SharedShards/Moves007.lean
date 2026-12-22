import Levine.RankThreeLowCharts.Chart278SharedShards.Input
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart278SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart278
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56823 : moveTest 56823 = true := by kernel_check_true
private theorem target56823 : target (flat 56823) = 18836 := of_decide_eq_true (by kernel_check_true)

private theorem move56824 : moveTest 56824 = true := by kernel_check_true
private theorem target56824 : target (flat 56824) = 18838 := of_decide_eq_true (by kernel_check_true)

private theorem move56825 : moveTest 56825 = true := by kernel_check_true
private theorem target56825 : target (flat 56825) = 18832 := of_decide_eq_true (by kernel_check_true)

private theorem move56826 : moveTest 56826 = true := by kernel_check_true
private theorem target56826 : target (flat 56826) = 18832 := of_decide_eq_true (by kernel_check_true)

private theorem move56827 : moveTest 56827 = true := by kernel_check_true
private theorem target56827 : target (flat 56827) = 18838 := of_decide_eq_true (by kernel_check_true)

private theorem move56828 : moveTest 56828 = true := by kernel_check_true
private theorem target56828 : target (flat 56828) = 18847 := of_decide_eq_true (by kernel_check_true)

private theorem move56829 : moveTest 56829 = true := by kernel_check_true
private theorem target56829 : target (flat 56829) = 18836 := of_decide_eq_true (by kernel_check_true)

private theorem move56830 : moveTest 56830 = true := by kernel_check_true
private theorem target56830 : target (flat 56830) = 18842 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 56823 ≤ a) (hi : a < 56831) :
    CheckedAddress a := by
  have choice : a = 56823 ∨ a = 56824 ∨ a = 56825 ∨ a = 56826 ∨ a = 56827 ∨ a = 56828 ∨ a = 56829 ∨ a = 56830 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56823]
    exact ⟨move56823, price18836⟩
  · unfold CheckedAddress
    rw [target56824]
    exact ⟨move56824, price18838⟩
  · unfold CheckedAddress
    rw [target56825]
    exact ⟨move56825, price18832⟩
  · unfold CheckedAddress
    rw [target56826]
    exact ⟨move56826, price18832⟩
  · unfold CheckedAddress
    rw [target56827]
    exact ⟨move56827, price18838⟩
  · unfold CheckedAddress
    rw [target56828]
    exact ⟨move56828, price18847⟩
  · unfold CheckedAddress
    rw [target56829]
    exact ⟨move56829, price18836⟩
  · unfold CheckedAddress
    rw [target56830]
    exact ⟨move56830, price18842⟩

end Levine.RankThreeLowCharts.Chart278
