import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89168 : moveTest 89168 = true := by kernel_check_true
private theorem target89168 : target (flat 89168) = 36410 := of_decide_eq_true (by kernel_check_true)

private theorem move89169 : moveTest 89169 = true := by kernel_check_true
private theorem target89169 : target (flat 89169) = 36409 := of_decide_eq_true (by kernel_check_true)

private theorem move89170 : moveTest 89170 = true := by kernel_check_true
private theorem target89170 : target (flat 89170) = 36397 := of_decide_eq_true (by kernel_check_true)

private theorem move89171 : moveTest 89171 = true := by kernel_check_true
private theorem target89171 : target (flat 89171) = 36385 := of_decide_eq_true (by kernel_check_true)

private theorem move89172 : moveTest 89172 = true := by kernel_check_true
private theorem target89172 : target (flat 89172) = 36398 := of_decide_eq_true (by kernel_check_true)

private theorem move89173 : moveTest 89173 = true := by kernel_check_true
private theorem target89173 : target (flat 89173) = 36403 := of_decide_eq_true (by kernel_check_true)

private theorem move89174 : moveTest 89174 = true := by kernel_check_true
private theorem target89174 : target (flat 89174) = 36391 := of_decide_eq_true (by kernel_check_true)

private theorem move89175 : moveTest 89175 = true := by kernel_check_true
private theorem target89175 : target (flat 89175) = 36385 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 89168 ≤ a) (hi : a < 89176) :
    CheckedAddress a := by
  have choice : a = 89168 ∨ a = 89169 ∨ a = 89170 ∨ a = 89171 ∨ a = 89172 ∨ a = 89173 ∨ a = 89174 ∨ a = 89175 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89168]
    exact ⟨move89168, price36410⟩
  · unfold CheckedAddress
    rw [target89169]
    exact ⟨move89169, price36409⟩
  · unfold CheckedAddress
    rw [target89170]
    exact ⟨move89170, price36397⟩
  · unfold CheckedAddress
    rw [target89171]
    exact ⟨move89171, price36385⟩
  · unfold CheckedAddress
    rw [target89172]
    exact ⟨move89172, price36398⟩
  · unfold CheckedAddress
    rw [target89173]
    exact ⟨move89173, price36403⟩
  · unfold CheckedAddress
    rw [target89174]
    exact ⟨move89174, price36391⟩
  · unfold CheckedAddress
    rw [target89175]
    exact ⟨move89175, price36385⟩

end Levine.RankThreeLowCharts.Chart648
