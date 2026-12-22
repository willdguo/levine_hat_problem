import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58361 : moveTest 58361 = true := by kernel_check_true
private theorem target58361 : target (flat 58361) = 19152 := of_decide_eq_true (by kernel_check_true)

private theorem move58362 : moveTest 58362 = true := by kernel_check_true
private theorem target58362 : target (flat 58362) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58363 : moveTest 58363 = true := by kernel_check_true
private theorem target58363 : target (flat 58363) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58364 : moveTest 58364 = true := by kernel_check_true
private theorem target58364 : target (flat 58364) = 19164 := of_decide_eq_true (by kernel_check_true)

private theorem move58365 : moveTest 58365 = true := by kernel_check_true
private theorem target58365 : target (flat 58365) = 19148 := of_decide_eq_true (by kernel_check_true)

private theorem move58366 : moveTest 58366 = true := by kernel_check_true
private theorem target58366 : target (flat 58366) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58367 : moveTest 58367 = true := by kernel_check_true
private theorem target58367 : target (flat 58367) = 19161 := of_decide_eq_true (by kernel_check_true)

private theorem move58368 : moveTest 58368 = true := by kernel_check_true
private theorem target58368 : target (flat 58368) = 19164 := of_decide_eq_true (by kernel_check_true)


theorem moves19 (a : ℕ) (lo : 58361 ≤ a) (hi : a < 58369) :
    CheckedAddress a := by
  have choice : a = 58361 ∨ a = 58362 ∨ a = 58363 ∨ a = 58364 ∨ a = 58365 ∨ a = 58366 ∨ a = 58367 ∨ a = 58368 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58361]
    exact ⟨move58361, price19152⟩
  · unfold CheckedAddress
    rw [target58362]
    exact ⟨move58362, price19153⟩
  · unfold CheckedAddress
    rw [target58363]
    exact ⟨move58363, price19153⟩
  · unfold CheckedAddress
    rw [target58364]
    exact ⟨move58364, price19164⟩
  · unfold CheckedAddress
    rw [target58365]
    exact ⟨move58365, price19148⟩
  · unfold CheckedAddress
    rw [target58366]
    exact ⟨move58366, price19161⟩
  · unfold CheckedAddress
    rw [target58367]
    exact ⟨move58367, price19161⟩
  · unfold CheckedAddress
    rw [target58368]
    exact ⟨move58368, price19164⟩

end Levine.RankThreeLowCharts.Chart290
