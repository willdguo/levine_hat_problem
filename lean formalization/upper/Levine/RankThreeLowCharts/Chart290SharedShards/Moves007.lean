import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58265 : moveTest 58265 = true := by kernel_check_true
private theorem target58265 : target (flat 58265) = 19143 := of_decide_eq_true (by kernel_check_true)

private theorem move58266 : moveTest 58266 = true := by kernel_check_true
private theorem target58266 : target (flat 58266) = 19156 := of_decide_eq_true (by kernel_check_true)

private theorem move58267 : moveTest 58267 = true := by kernel_check_true
private theorem target58267 : target (flat 58267) = 19156 := of_decide_eq_true (by kernel_check_true)

private theorem move58268 : moveTest 58268 = true := by kernel_check_true
private theorem target58268 : target (flat 58268) = 19152 := of_decide_eq_true (by kernel_check_true)

private theorem move58269 : moveTest 58269 = true := by kernel_check_true
private theorem target58269 : target (flat 58269) = 19163 := of_decide_eq_true (by kernel_check_true)

private theorem move58270 : moveTest 58270 = true := by kernel_check_true
private theorem target58270 : target (flat 58270) = 19145 := of_decide_eq_true (by kernel_check_true)

private theorem move58271 : moveTest 58271 = true := by kernel_check_true
private theorem target58271 : target (flat 58271) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58272 : moveTest 58272 = true := by kernel_check_true
private theorem target58272 : target (flat 58272) = 19160 := of_decide_eq_true (by kernel_check_true)


theorem moves7 (a : ℕ) (lo : 58265 ≤ a) (hi : a < 58273) :
    CheckedAddress a := by
  have choice : a = 58265 ∨ a = 58266 ∨ a = 58267 ∨ a = 58268 ∨ a = 58269 ∨ a = 58270 ∨ a = 58271 ∨ a = 58272 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58265]
    exact ⟨move58265, price19143⟩
  · unfold CheckedAddress
    rw [target58266]
    exact ⟨move58266, price19156⟩
  · unfold CheckedAddress
    rw [target58267]
    exact ⟨move58267, price19156⟩
  · unfold CheckedAddress
    rw [target58268]
    exact ⟨move58268, price19152⟩
  · unfold CheckedAddress
    rw [target58269]
    exact ⟨move58269, price19163⟩
  · unfold CheckedAddress
    rw [target58270]
    exact ⟨move58270, price19145⟩
  · unfold CheckedAddress
    rw [target58271]
    exact ⟨move58271, price19160⟩
  · unfold CheckedAddress
    rw [target58272]
    exact ⟨move58272, price19160⟩

end Levine.RankThreeLowCharts.Chart290
