import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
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

private theorem move58353 : moveTest 58353 = true := by kernel_check_true
private theorem target58353 : target (flat 58353) = 19162 := of_decide_eq_true (by kernel_check_true)

private theorem move58354 : moveTest 58354 = true := by kernel_check_true
private theorem target58354 : target (flat 58354) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58355 : moveTest 58355 = true := by kernel_check_true
private theorem target58355 : target (flat 58355) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58356 : moveTest 58356 = true := by kernel_check_true
private theorem target58356 : target (flat 58356) = 19158 := of_decide_eq_true (by kernel_check_true)

private theorem move58357 : moveTest 58357 = true := by kernel_check_true
private theorem target58357 : target (flat 58357) = 19163 := of_decide_eq_true (by kernel_check_true)

private theorem move58358 : moveTest 58358 = true := by kernel_check_true
private theorem target58358 : target (flat 58358) = 19145 := of_decide_eq_true (by kernel_check_true)

private theorem move58359 : moveTest 58359 = true := by kernel_check_true
private theorem target58359 : target (flat 58359) = 19160 := of_decide_eq_true (by kernel_check_true)

private theorem move58360 : moveTest 58360 = true := by kernel_check_true
private theorem target58360 : target (flat 58360) = 19160 := of_decide_eq_true (by kernel_check_true)


theorem moves18 (a : ℕ) (lo : 58353 ≤ a) (hi : a < 58361) :
    CheckedAddress a := by
  have choice : a = 58353 ∨ a = 58354 ∨ a = 58355 ∨ a = 58356 ∨ a = 58357 ∨ a = 58358 ∨ a = 58359 ∨ a = 58360 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58353]
    exact ⟨move58353, price19162⟩
  · unfold CheckedAddress
    rw [target58354]
    exact ⟨move58354, price19159⟩
  · unfold CheckedAddress
    rw [target58355]
    exact ⟨move58355, price19159⟩
  · unfold CheckedAddress
    rw [target58356]
    exact ⟨move58356, price19158⟩
  · unfold CheckedAddress
    rw [target58357]
    exact ⟨move58357, price19163⟩
  · unfold CheckedAddress
    rw [target58358]
    exact ⟨move58358, price19145⟩
  · unfold CheckedAddress
    rw [target58359]
    exact ⟨move58359, price19160⟩
  · unfold CheckedAddress
    rw [target58360]
    exact ⟨move58360, price19160⟩

end Levine.RankThreeLowCharts.Chart290
