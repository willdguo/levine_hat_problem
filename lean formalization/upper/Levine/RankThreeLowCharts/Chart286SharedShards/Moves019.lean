import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57777 : moveTest 57777 = true := by kernel_check_true
private theorem target57777 : target (flat 57777) = 19047 := of_decide_eq_true (by kernel_check_true)

private theorem move57778 : moveTest 57778 = true := by kernel_check_true
private theorem target57778 : target (flat 57778) = 19047 := of_decide_eq_true (by kernel_check_true)

private theorem move57779 : moveTest 57779 = true := by kernel_check_true
private theorem target57779 : target (flat 57779) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57780 : moveTest 57780 = true := by kernel_check_true
private theorem target57780 : target (flat 57780) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57781 : moveTest 57781 = true := by kernel_check_true
private theorem target57781 : target (flat 57781) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57782 : moveTest 57782 = true := by kernel_check_true
private theorem target57782 : target (flat 57782) = 19040 := of_decide_eq_true (by kernel_check_true)

private theorem move57783 : moveTest 57783 = true := by kernel_check_true
private theorem target57783 : target (flat 57783) = 19032 := of_decide_eq_true (by kernel_check_true)

private theorem move57784 : moveTest 57784 = true := by kernel_check_true
private theorem target57784 : target (flat 57784) = 19059 := of_decide_eq_true (by kernel_check_true)

private theorem move57785 : moveTest 57785 = true := by kernel_check_true
private theorem target57785 : target (flat 57785) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57786 : moveTest 57786 = true := by kernel_check_true
private theorem target57786 : target (flat 57786) = 19066 := of_decide_eq_true (by kernel_check_true)

private theorem move57787 : moveTest 57787 = true := by kernel_check_true
private theorem target57787 : target (flat 57787) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57788 : moveTest 57788 = true := by kernel_check_true
private theorem target57788 : target (flat 57788) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57789 : moveTest 57789 = true := by kernel_check_true
private theorem target57789 : target (flat 57789) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57790 : moveTest 57790 = true := by kernel_check_true
private theorem target57790 : target (flat 57790) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57791 : moveTest 57791 = true := by kernel_check_true
private theorem target57791 : target (flat 57791) = 19065 := of_decide_eq_true (by kernel_check_true)

private theorem move57792 : moveTest 57792 = true := by kernel_check_true
private theorem target57792 : target (flat 57792) = 19065 := of_decide_eq_true (by kernel_check_true)

theorem moves19 (a : ℕ) (lo : 57777 ≤ a) (hi : a < 57793) :
    CheckedAddress a := by
  have choice : a = 57777 ∨ a = 57778 ∨ a = 57779 ∨ a = 57780 ∨ a = 57781 ∨ a = 57782 ∨ a = 57783 ∨ a = 57784 ∨ a = 57785 ∨ a = 57786 ∨ a = 57787 ∨ a = 57788 ∨ a = 57789 ∨ a = 57790 ∨ a = 57791 ∨ a = 57792 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57777]
    exact ⟨move57777, price19047⟩
  · unfold CheckedAddress
    rw [target57778]
    exact ⟨move57778, price19047⟩
  · unfold CheckedAddress
    rw [target57779]
    exact ⟨move57779, price19040⟩
  · unfold CheckedAddress
    rw [target57780]
    exact ⟨move57780, price19032⟩
  · unfold CheckedAddress
    rw [target57781]
    exact ⟨move57781, price19059⟩
  · unfold CheckedAddress
    rw [target57782]
    exact ⟨move57782, price19040⟩
  · unfold CheckedAddress
    rw [target57783]
    exact ⟨move57783, price19032⟩
  · unfold CheckedAddress
    rw [target57784]
    exact ⟨move57784, price19059⟩
  · unfold CheckedAddress
    rw [target57785]
    exact ⟨move57785, price19066⟩
  · unfold CheckedAddress
    rw [target57786]
    exact ⟨move57786, price19066⟩
  · unfold CheckedAddress
    rw [target57787]
    exact ⟨move57787, price19076⟩
  · unfold CheckedAddress
    rw [target57788]
    exact ⟨move57788, price19076⟩
  · unfold CheckedAddress
    rw [target57789]
    exact ⟨move57789, price19074⟩
  · unfold CheckedAddress
    rw [target57790]
    exact ⟨move57790, price19074⟩
  · unfold CheckedAddress
    rw [target57791]
    exact ⟨move57791, price19065⟩
  · unfold CheckedAddress
    rw [target57792]
    exact ⟨move57792, price19065⟩

end Levine.RankThreeLowCharts.Chart286
