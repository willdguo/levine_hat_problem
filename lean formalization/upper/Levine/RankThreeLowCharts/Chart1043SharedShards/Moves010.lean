import Levine.RankThreeLowCharts.Chart1043SharedShards.Input
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1043SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart1043
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move107123 : moveTest 107123 = true := by kernel_check_true
private theorem target107123 : target (flat 107123) = 45374 := of_decide_eq_true (by kernel_check_true)

private theorem move107124 : moveTest 107124 = true := by kernel_check_true
private theorem target107124 : target (flat 107124) = 45369 := of_decide_eq_true (by kernel_check_true)

private theorem move107125 : moveTest 107125 = true := by kernel_check_true
private theorem target107125 : target (flat 107125) = 45367 := of_decide_eq_true (by kernel_check_true)

private theorem move107126 : moveTest 107126 = true := by kernel_check_true
private theorem target107126 : target (flat 107126) = 45362 := of_decide_eq_true (by kernel_check_true)

private theorem move107127 : moveTest 107127 = true := by kernel_check_true
private theorem target107127 : target (flat 107127) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107128 : moveTest 107128 = true := by kernel_check_true
private theorem target107128 : target (flat 107128) = 45365 := of_decide_eq_true (by kernel_check_true)

private theorem move107129 : moveTest 107129 = true := by kernel_check_true
private theorem target107129 : target (flat 107129) = 45362 := of_decide_eq_true (by kernel_check_true)

private theorem move107130 : moveTest 107130 = true := by kernel_check_true
private theorem target107130 : target (flat 107130) = 45367 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 107123 ≤ a) (hi : a < 107131) :
    CheckedAddress a := by
  have choice : a = 107123 ∨ a = 107124 ∨ a = 107125 ∨ a = 107126 ∨ a = 107127 ∨ a = 107128 ∨ a = 107129 ∨ a = 107130 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target107123]
    exact ⟨move107123, price45374⟩
  · unfold CheckedAddress
    rw [target107124]
    exact ⟨move107124, price45369⟩
  · unfold CheckedAddress
    rw [target107125]
    exact ⟨move107125, price45367⟩
  · unfold CheckedAddress
    rw [target107126]
    exact ⟨move107126, price45362⟩
  · unfold CheckedAddress
    rw [target107127]
    exact ⟨move107127, price45365⟩
  · unfold CheckedAddress
    rw [target107128]
    exact ⟨move107128, price45365⟩
  · unfold CheckedAddress
    rw [target107129]
    exact ⟨move107129, price45362⟩
  · unfold CheckedAddress
    rw [target107130]
    exact ⟨move107130, price45367⟩

end Levine.RankThreeLowCharts.Chart1043
