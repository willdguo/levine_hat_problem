import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55709 : moveTest 55709 = true := by kernel_check_true
private theorem target55709 : target (flat 55709) = 18278 := of_decide_eq_true (by kernel_check_true)

private theorem move55710 : moveTest 55710 = true := by kernel_check_true
private theorem target55710 : target (flat 55710) = 18260 := of_decide_eq_true (by kernel_check_true)

private theorem move55711 : moveTest 55711 = true := by kernel_check_true
private theorem target55711 : target (flat 55711) = 18267 := of_decide_eq_true (by kernel_check_true)

private theorem move55712 : moveTest 55712 = true := by kernel_check_true
private theorem target55712 : target (flat 55712) = 18273 := of_decide_eq_true (by kernel_check_true)

private theorem move55713 : moveTest 55713 = true := by kernel_check_true
private theorem target55713 : target (flat 55713) = 18268 := of_decide_eq_true (by kernel_check_true)

private theorem move55714 : moveTest 55714 = true := by kernel_check_true
private theorem target55714 : target (flat 55714) = 18276 := of_decide_eq_true (by kernel_check_true)

private theorem move55715 : moveTest 55715 = true := by kernel_check_true
private theorem target55715 : target (flat 55715) = 18273 := of_decide_eq_true (by kernel_check_true)

private theorem move55716 : moveTest 55716 = true := by kernel_check_true
private theorem target55716 : target (flat 55716) = 18268 := of_decide_eq_true (by kernel_check_true)

private theorem move55717 : moveTest 55717 = true := by kernel_check_true
private theorem target55717 : target (flat 55717) = 18267 := of_decide_eq_true (by kernel_check_true)

private theorem move55718 : moveTest 55718 = true := by kernel_check_true
private theorem target55718 : target (flat 55718) = 18276 := of_decide_eq_true (by kernel_check_true)

theorem moves32 (a : ℕ) (lo : 55709 ≤ a) (hi : a < 55719) :
    CheckedAddress a := by
  have choice : a = 55709 ∨ a = 55710 ∨ a = 55711 ∨ a = 55712 ∨ a = 55713 ∨ a = 55714 ∨ a = 55715 ∨ a = 55716 ∨ a = 55717 ∨ a = 55718 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55709]
    exact ⟨move55709, price18278⟩
  · unfold CheckedAddress
    rw [target55710]
    exact ⟨move55710, price18260⟩
  · unfold CheckedAddress
    rw [target55711]
    exact ⟨move55711, price18267⟩
  · unfold CheckedAddress
    rw [target55712]
    exact ⟨move55712, price18273⟩
  · unfold CheckedAddress
    rw [target55713]
    exact ⟨move55713, price18268⟩
  · unfold CheckedAddress
    rw [target55714]
    exact ⟨move55714, price18276⟩
  · unfold CheckedAddress
    rw [target55715]
    exact ⟨move55715, price18273⟩
  · unfold CheckedAddress
    rw [target55716]
    exact ⟨move55716, price18268⟩
  · unfold CheckedAddress
    rw [target55717]
    exact ⟨move55717, price18267⟩
  · unfold CheckedAddress
    rw [target55718]
    exact ⟨move55718, price18276⟩

end Levine.RankThreeLowCharts.Chart265
