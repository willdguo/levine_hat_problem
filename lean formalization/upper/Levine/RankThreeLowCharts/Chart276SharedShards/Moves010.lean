import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56699 : moveTest 56699 = true := by kernel_check_true
private theorem target56699 : target (flat 56699) = 18771 := of_decide_eq_true (by kernel_check_true)

private theorem move56700 : moveTest 56700 = true := by kernel_check_true
private theorem target56700 : target (flat 56700) = 18763 := of_decide_eq_true (by kernel_check_true)

private theorem move56701 : moveTest 56701 = true := by kernel_check_true
private theorem target56701 : target (flat 56701) = 18714 := of_decide_eq_true (by kernel_check_true)

private theorem move56702 : moveTest 56702 = true := by kernel_check_true
private theorem target56702 : target (flat 56702) = 18720 := of_decide_eq_true (by kernel_check_true)

private theorem move56703 : moveTest 56703 = true := by kernel_check_true
private theorem target56703 : target (flat 56703) = 18715 := of_decide_eq_true (by kernel_check_true)

private theorem move56704 : moveTest 56704 = true := by kernel_check_true
private theorem target56704 : target (flat 56704) = 18725 := of_decide_eq_true (by kernel_check_true)

private theorem move56705 : moveTest 56705 = true := by kernel_check_true
private theorem target56705 : target (flat 56705) = 18748 := of_decide_eq_true (by kernel_check_true)

private theorem move56706 : moveTest 56706 = true := by kernel_check_true
private theorem target56706 : target (flat 56706) = 18748 := of_decide_eq_true (by kernel_check_true)

private theorem move56707 : moveTest 56707 = true := by kernel_check_true
private theorem target56707 : target (flat 56707) = 18783 := of_decide_eq_true (by kernel_check_true)

private theorem move56708 : moveTest 56708 = true := by kernel_check_true
private theorem target56708 : target (flat 56708) = 18733 := of_decide_eq_true (by kernel_check_true)

private theorem move56709 : moveTest 56709 = true := by kernel_check_true
private theorem target56709 : target (flat 56709) = 18733 := of_decide_eq_true (by kernel_check_true)

private theorem move56710 : moveTest 56710 = true := by kernel_check_true
private theorem target56710 : target (flat 56710) = 18783 := of_decide_eq_true (by kernel_check_true)

private theorem move56711 : moveTest 56711 = true := by kernel_check_true
private theorem target56711 : target (flat 56711) = 18765 := of_decide_eq_true (by kernel_check_true)

private theorem move56712 : moveTest 56712 = true := by kernel_check_true
private theorem target56712 : target (flat 56712) = 18765 := of_decide_eq_true (by kernel_check_true)

private theorem move56713 : moveTest 56713 = true := by kernel_check_true
private theorem target56713 : target (flat 56713) = 18715 := of_decide_eq_true (by kernel_check_true)

private theorem move56714 : moveTest 56714 = true := by kernel_check_true
private theorem target56714 : target (flat 56714) = 18725 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 56699 ≤ a) (hi : a < 56715) :
    CheckedAddress a := by
  have choice : a = 56699 ∨ a = 56700 ∨ a = 56701 ∨ a = 56702 ∨ a = 56703 ∨ a = 56704 ∨ a = 56705 ∨ a = 56706 ∨ a = 56707 ∨ a = 56708 ∨ a = 56709 ∨ a = 56710 ∨ a = 56711 ∨ a = 56712 ∨ a = 56713 ∨ a = 56714 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56699]
    exact ⟨move56699, price18771⟩
  · unfold CheckedAddress
    rw [target56700]
    exact ⟨move56700, price18763⟩
  · unfold CheckedAddress
    rw [target56701]
    exact ⟨move56701, price18714⟩
  · unfold CheckedAddress
    rw [target56702]
    exact ⟨move56702, price18720⟩
  · unfold CheckedAddress
    rw [target56703]
    exact ⟨move56703, price18715⟩
  · unfold CheckedAddress
    rw [target56704]
    exact ⟨move56704, price18725⟩
  · unfold CheckedAddress
    rw [target56705]
    exact ⟨move56705, price18748⟩
  · unfold CheckedAddress
    rw [target56706]
    exact ⟨move56706, price18748⟩
  · unfold CheckedAddress
    rw [target56707]
    exact ⟨move56707, price18783⟩
  · unfold CheckedAddress
    rw [target56708]
    exact ⟨move56708, price18733⟩
  · unfold CheckedAddress
    rw [target56709]
    exact ⟨move56709, price18733⟩
  · unfold CheckedAddress
    rw [target56710]
    exact ⟨move56710, price18783⟩
  · unfold CheckedAddress
    rw [target56711]
    exact ⟨move56711, price18765⟩
  · unfold CheckedAddress
    rw [target56712]
    exact ⟨move56712, price18765⟩
  · unfold CheckedAddress
    rw [target56713]
    exact ⟨move56713, price18715⟩
  · unfold CheckedAddress
    rw [target56714]
    exact ⟨move56714, price18725⟩

end Levine.RankThreeLowCharts.Chart276
