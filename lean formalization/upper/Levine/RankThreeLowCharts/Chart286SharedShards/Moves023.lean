import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57841 : moveTest 57841 = true := by kernel_check_true
private theorem target57841 : target (flat 57841) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57842 : moveTest 57842 = true := by kernel_check_true
private theorem target57842 : target (flat 57842) = 19074 := of_decide_eq_true (by kernel_check_true)

private theorem move57843 : moveTest 57843 = true := by kernel_check_true
private theorem target57843 : target (flat 57843) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57844 : moveTest 57844 = true := by kernel_check_true
private theorem target57844 : target (flat 57844) = 19076 := of_decide_eq_true (by kernel_check_true)

private theorem move57845 : moveTest 57845 = true := by kernel_check_true
private theorem target57845 : target (flat 57845) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57846 : moveTest 57846 = true := by kernel_check_true
private theorem target57846 : target (flat 57846) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57847 : moveTest 57847 = true := by kernel_check_true
private theorem target57847 : target (flat 57847) = 19052 := of_decide_eq_true (by kernel_check_true)

private theorem move57848 : moveTest 57848 = true := by kernel_check_true
private theorem target57848 : target (flat 57848) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57849 : moveTest 57849 = true := by kernel_check_true
private theorem target57849 : target (flat 57849) = 19052 := of_decide_eq_true (by kernel_check_true)

private theorem move57850 : moveTest 57850 = true := by kernel_check_true
private theorem target57850 : target (flat 57850) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57851 : moveTest 57851 = true := by kernel_check_true
private theorem target57851 : target (flat 57851) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57852 : moveTest 57852 = true := by kernel_check_true
private theorem target57852 : target (flat 57852) = 19064 := of_decide_eq_true (by kernel_check_true)

private theorem move57853 : moveTest 57853 = true := by kernel_check_true
private theorem target57853 : target (flat 57853) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57854 : moveTest 57854 = true := by kernel_check_true
private theorem target57854 : target (flat 57854) = 19052 := of_decide_eq_true (by kernel_check_true)

private theorem move57855 : moveTest 57855 = true := by kernel_check_true
private theorem target57855 : target (flat 57855) = 19057 := of_decide_eq_true (by kernel_check_true)

private theorem move57856 : moveTest 57856 = true := by kernel_check_true
private theorem target57856 : target (flat 57856) = 19052 := of_decide_eq_true (by kernel_check_true)

theorem moves23 (a : ℕ) (lo : 57841 ≤ a) (hi : a < 57857) :
    CheckedAddress a := by
  have choice : a = 57841 ∨ a = 57842 ∨ a = 57843 ∨ a = 57844 ∨ a = 57845 ∨ a = 57846 ∨ a = 57847 ∨ a = 57848 ∨ a = 57849 ∨ a = 57850 ∨ a = 57851 ∨ a = 57852 ∨ a = 57853 ∨ a = 57854 ∨ a = 57855 ∨ a = 57856 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57841]
    exact ⟨move57841, price19074⟩
  · unfold CheckedAddress
    rw [target57842]
    exact ⟨move57842, price19074⟩
  · unfold CheckedAddress
    rw [target57843]
    exact ⟨move57843, price19076⟩
  · unfold CheckedAddress
    rw [target57844]
    exact ⟨move57844, price19076⟩
  · unfold CheckedAddress
    rw [target57845]
    exact ⟨move57845, price19057⟩
  · unfold CheckedAddress
    rw [target57846]
    exact ⟨move57846, price19057⟩
  · unfold CheckedAddress
    rw [target57847]
    exact ⟨move57847, price19052⟩
  · unfold CheckedAddress
    rw [target57848]
    exact ⟨move57848, price19064⟩
  · unfold CheckedAddress
    rw [target57849]
    exact ⟨move57849, price19052⟩
  · unfold CheckedAddress
    rw [target57850]
    exact ⟨move57850, price19064⟩
  · unfold CheckedAddress
    rw [target57851]
    exact ⟨move57851, price19064⟩
  · unfold CheckedAddress
    rw [target57852]
    exact ⟨move57852, price19064⟩
  · unfold CheckedAddress
    rw [target57853]
    exact ⟨move57853, price19057⟩
  · unfold CheckedAddress
    rw [target57854]
    exact ⟨move57854, price19052⟩
  · unfold CheckedAddress
    rw [target57855]
    exact ⟨move57855, price19057⟩
  · unfold CheckedAddress
    rw [target57856]
    exact ⟨move57856, price19052⟩

end Levine.RankThreeLowCharts.Chart286
