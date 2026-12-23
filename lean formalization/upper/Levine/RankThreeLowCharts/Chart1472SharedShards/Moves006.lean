import Levine.RankThreeLowCharts.Chart1472SharedShards.Input
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1472SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1472
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move114835 : moveTest 114835 = true := by kernel_check_true
private theorem target114835 : target (flat 114835) = 50170 := of_decide_eq_true (by kernel_check_true)

private theorem move114836 : moveTest 114836 = true := by kernel_check_true
private theorem target114836 : target (flat 114836) = 50166 := of_decide_eq_true (by kernel_check_true)

private theorem move114837 : moveTest 114837 = true := by kernel_check_true
private theorem target114837 : target (flat 114837) = 50186 := of_decide_eq_true (by kernel_check_true)

private theorem move114838 : moveTest 114838 = true := by kernel_check_true
private theorem target114838 : target (flat 114838) = 50182 := of_decide_eq_true (by kernel_check_true)

private theorem move114839 : moveTest 114839 = true := by kernel_check_true
private theorem target114839 : target (flat 114839) = 50184 := of_decide_eq_true (by kernel_check_true)

private theorem move114840 : moveTest 114840 = true := by kernel_check_true
private theorem target114840 : target (flat 114840) = 50200 := of_decide_eq_true (by kernel_check_true)

private theorem move114841 : moveTest 114841 = true := by kernel_check_true
private theorem target114841 : target (flat 114841) = 50180 := of_decide_eq_true (by kernel_check_true)

private theorem move114842 : moveTest 114842 = true := by kernel_check_true
private theorem target114842 : target (flat 114842) = 50203 := of_decide_eq_true (by kernel_check_true)

private theorem move114843 : moveTest 114843 = true := by kernel_check_true
private theorem target114843 : target (flat 114843) = 50182 := of_decide_eq_true (by kernel_check_true)

private theorem move114844 : moveTest 114844 = true := by kernel_check_true
private theorem target114844 : target (flat 114844) = 50184 := of_decide_eq_true (by kernel_check_true)

private theorem move114845 : moveTest 114845 = true := by kernel_check_true
private theorem target114845 : target (flat 114845) = 50203 := of_decide_eq_true (by kernel_check_true)

private theorem move114846 : moveTest 114846 = true := by kernel_check_true
private theorem target114846 : target (flat 114846) = 50180 := of_decide_eq_true (by kernel_check_true)

private theorem move114847 : moveTest 114847 = true := by kernel_check_true
private theorem target114847 : target (flat 114847) = 50200 := of_decide_eq_true (by kernel_check_true)

private theorem move114848 : moveTest 114848 = true := by kernel_check_true
private theorem target114848 : target (flat 114848) = 50185 := of_decide_eq_true (by kernel_check_true)

private theorem move114849 : moveTest 114849 = true := by kernel_check_true
private theorem target114849 : target (flat 114849) = 50168 := of_decide_eq_true (by kernel_check_true)

private theorem move114850 : moveTest 114850 = true := by kernel_check_true
private theorem target114850 : target (flat 114850) = 50169 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 114835 ≤ a) (hi : a < 114851) :
    CheckedAddress a := by
  have choice : a = 114835 ∨ a = 114836 ∨ a = 114837 ∨ a = 114838 ∨ a = 114839 ∨ a = 114840 ∨ a = 114841 ∨ a = 114842 ∨ a = 114843 ∨ a = 114844 ∨ a = 114845 ∨ a = 114846 ∨ a = 114847 ∨ a = 114848 ∨ a = 114849 ∨ a = 114850 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target114835]
    exact ⟨move114835, price50170⟩
  · unfold CheckedAddress
    rw [target114836]
    exact ⟨move114836, price50166⟩
  · unfold CheckedAddress
    rw [target114837]
    exact ⟨move114837, price50186⟩
  · unfold CheckedAddress
    rw [target114838]
    exact ⟨move114838, price50182⟩
  · unfold CheckedAddress
    rw [target114839]
    exact ⟨move114839, price50184⟩
  · unfold CheckedAddress
    rw [target114840]
    exact ⟨move114840, price50200⟩
  · unfold CheckedAddress
    rw [target114841]
    exact ⟨move114841, price50180⟩
  · unfold CheckedAddress
    rw [target114842]
    exact ⟨move114842, price50203⟩
  · unfold CheckedAddress
    rw [target114843]
    exact ⟨move114843, price50182⟩
  · unfold CheckedAddress
    rw [target114844]
    exact ⟨move114844, price50184⟩
  · unfold CheckedAddress
    rw [target114845]
    exact ⟨move114845, price50203⟩
  · unfold CheckedAddress
    rw [target114846]
    exact ⟨move114846, price50180⟩
  · unfold CheckedAddress
    rw [target114847]
    exact ⟨move114847, price50200⟩
  · unfold CheckedAddress
    rw [target114848]
    exact ⟨move114848, price50185⟩
  · unfold CheckedAddress
    rw [target114849]
    exact ⟨move114849, price50168⟩
  · unfold CheckedAddress
    rw [target114850]
    exact ⟨move114850, price50169⟩

end Levine.RankThreeLowCharts.Chart1472
