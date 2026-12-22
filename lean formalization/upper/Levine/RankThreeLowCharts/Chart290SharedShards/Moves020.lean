import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58369 : moveTest 58369 = true := by kernel_check_true
private theorem target58369 : target (flat 58369) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58370 : moveTest 58370 = true := by kernel_check_true
private theorem target58370 : target (flat 58370) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58371 : moveTest 58371 = true := by kernel_check_true
private theorem target58371 : target (flat 58371) = 19165 := of_decide_eq_true (by kernel_check_true)

private theorem move58372 : moveTest 58372 = true := by kernel_check_true
private theorem target58372 : target (flat 58372) = 19165 := of_decide_eq_true (by kernel_check_true)

private theorem move58373 : moveTest 58373 = true := by kernel_check_true
private theorem target58373 : target (flat 58373) = 19158 := of_decide_eq_true (by kernel_check_true)

private theorem move58374 : moveTest 58374 = true := by kernel_check_true
private theorem target58374 : target (flat 58374) = 19158 := of_decide_eq_true (by kernel_check_true)

private theorem move58375 : moveTest 58375 = true := by kernel_check_true
private theorem target58375 : target (flat 58375) = 19157 := of_decide_eq_true (by kernel_check_true)

private theorem move58376 : moveTest 58376 = true := by kernel_check_true
private theorem target58376 : target (flat 58376) = 19157 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 58369 ≤ a) (hi : a < 58377) :
    CheckedAddress a := by
  have choice : a = 58369 ∨ a = 58370 ∨ a = 58371 ∨ a = 58372 ∨ a = 58373 ∨ a = 58374 ∨ a = 58375 ∨ a = 58376 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58369]
    exact ⟨move58369, price19161⟩
  · unfold CheckedAddress
    rw [target58370]
    exact ⟨move58370, price19161⟩
  · unfold CheckedAddress
    rw [target58371]
    exact ⟨move58371, price19165⟩
  · unfold CheckedAddress
    rw [target58372]
    exact ⟨move58372, price19165⟩
  · unfold CheckedAddress
    rw [target58373]
    exact ⟨move58373, price19158⟩
  · unfold CheckedAddress
    rw [target58374]
    exact ⟨move58374, price19158⟩
  · unfold CheckedAddress
    rw [target58375]
    exact ⟨move58375, price19157⟩
  · unfold CheckedAddress
    rw [target58376]
    exact ⟨move58376, price19157⟩

end Levine.RankThreeLowCharts.Chart290
