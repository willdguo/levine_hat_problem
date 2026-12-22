import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58329 : moveTest 58329 = true := by kernel_check_true
private theorem target58329 : target (flat 58329) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58330 : moveTest 58330 = true := by kernel_check_true
private theorem target58330 : target (flat 58330) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58331 : moveTest 58331 = true := by kernel_check_true
private theorem target58331 : target (flat 58331) = 19152 := of_decide_eq_true (by kernel_check_true)

private theorem move58332 : moveTest 58332 = true := by kernel_check_true
private theorem target58332 : target (flat 58332) = 19158 := of_decide_eq_true (by kernel_check_true)

private theorem move58333 : moveTest 58333 = true := by kernel_check_true
private theorem target58333 : target (flat 58333) = 19157 := of_decide_eq_true (by kernel_check_true)

private theorem move58334 : moveTest 58334 = true := by kernel_check_true
private theorem target58334 : target (flat 58334) = 19164 := of_decide_eq_true (by kernel_check_true)

private theorem move58335 : moveTest 58335 = true := by kernel_check_true
private theorem target58335 : target (flat 58335) = 19148 := of_decide_eq_true (by kernel_check_true)

private theorem move58336 : moveTest 58336 = true := by kernel_check_true
private theorem target58336 : target (flat 58336) = 19161 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 58329 ≤ a) (hi : a < 58337) :
    CheckedAddress a := by
  have choice : a = 58329 ∨ a = 58330 ∨ a = 58331 ∨ a = 58332 ∨ a = 58333 ∨ a = 58334 ∨ a = 58335 ∨ a = 58336 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58329]
    exact ⟨move58329, price19160⟩
  · unfold CheckedAddress
    rw [target58330]
    exact ⟨move58330, price19160⟩
  · unfold CheckedAddress
    rw [target58331]
    exact ⟨move58331, price19152⟩
  · unfold CheckedAddress
    rw [target58332]
    exact ⟨move58332, price19158⟩
  · unfold CheckedAddress
    rw [target58333]
    exact ⟨move58333, price19157⟩
  · unfold CheckedAddress
    rw [target58334]
    exact ⟨move58334, price19164⟩
  · unfold CheckedAddress
    rw [target58335]
    exact ⟨move58335, price19148⟩
  · unfold CheckedAddress
    rw [target58336]
    exact ⟨move58336, price19161⟩

end Levine.RankThreeLowCharts.Chart290
