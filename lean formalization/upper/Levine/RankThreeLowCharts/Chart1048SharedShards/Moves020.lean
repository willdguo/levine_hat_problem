import Levine.RankThreeLowCharts.Chart1048SharedShards.Input
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1048SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart1048
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107747 : moveTest 107747 = true := by kernel_check_true
private theorem target107747 : target (flat 107747) = 45393 := of_decide_eq_true (by kernel_check_true)

private theorem move107748 : moveTest 107748 = true := by kernel_check_true
private theorem target107748 : target (flat 107748) = 45393 := of_decide_eq_true (by kernel_check_true)

private theorem move107749 : moveTest 107749 = true := by kernel_check_true
private theorem target107749 : target (flat 107749) = 45401 := of_decide_eq_true (by kernel_check_true)

private theorem move107750 : moveTest 107750 = true := by kernel_check_true
private theorem target107750 : target (flat 107750) = 45401 := of_decide_eq_true (by kernel_check_true)

private theorem move107751 : moveTest 107751 = true := by kernel_check_true
private theorem target107751 : target (flat 107751) = 45405 := of_decide_eq_true (by kernel_check_true)

private theorem move107752 : moveTest 107752 = true := by kernel_check_true
private theorem target107752 : target (flat 107752) = 45405 := of_decide_eq_true (by kernel_check_true)

private theorem move107753 : moveTest 107753 = true := by kernel_check_true
private theorem target107753 : target (flat 107753) = 45392 := of_decide_eq_true (by kernel_check_true)

private theorem move107754 : moveTest 107754 = true := by kernel_check_true
private theorem target107754 : target (flat 107754) = 45392 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 107747 ≤ a) (hi : a < 107755) :
    CheckedAddress a := by
  have choice : a = 107747 ∨ a = 107748 ∨ a = 107749 ∨ a = 107750 ∨ a = 107751 ∨ a = 107752 ∨ a = 107753 ∨ a = 107754 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107747]
    exact ⟨move107747, price45393⟩
  · unfold CheckedAddress
    rw [target107748]
    exact ⟨move107748, price45393⟩
  · unfold CheckedAddress
    rw [target107749]
    exact ⟨move107749, price45401⟩
  · unfold CheckedAddress
    rw [target107750]
    exact ⟨move107750, price45401⟩
  · unfold CheckedAddress
    rw [target107751]
    exact ⟨move107751, price45405⟩
  · unfold CheckedAddress
    rw [target107752]
    exact ⟨move107752, price45405⟩
  · unfold CheckedAddress
    rw [target107753]
    exact ⟨move107753, price45392⟩
  · unfold CheckedAddress
    rw [target107754]
    exact ⟨move107754, price45392⟩

end Levine.RankThreeLowCharts.Chart1048
