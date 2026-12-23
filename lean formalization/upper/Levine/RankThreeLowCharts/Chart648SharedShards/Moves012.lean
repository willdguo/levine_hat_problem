import Levine.RankThreeLowCharts.Chart648SharedShards.Input
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart648SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart648
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move89224 : moveTest 89224 = true := by kernel_check_true
private theorem target89224 : target (flat 89224) = 36391 := of_decide_eq_true (by kernel_check_true)

private theorem move89225 : moveTest 89225 = true := by kernel_check_true
private theorem target89225 : target (flat 89225) = 36390 := of_decide_eq_true (by kernel_check_true)

private theorem move89226 : moveTest 89226 = true := by kernel_check_true
private theorem target89226 : target (flat 89226) = 36389 := of_decide_eq_true (by kernel_check_true)

private theorem move89227 : moveTest 89227 = true := by kernel_check_true
private theorem target89227 : target (flat 89227) = 36415 := of_decide_eq_true (by kernel_check_true)

private theorem move89228 : moveTest 89228 = true := by kernel_check_true
private theorem target89228 : target (flat 89228) = 36402 := of_decide_eq_true (by kernel_check_true)

private theorem move89229 : moveTest 89229 = true := by kernel_check_true
private theorem target89229 : target (flat 89229) = 36390 := of_decide_eq_true (by kernel_check_true)

private theorem move89230 : moveTest 89230 = true := by kernel_check_true
private theorem target89230 : target (flat 89230) = 36386 := of_decide_eq_true (by kernel_check_true)

private theorem move89231 : moveTest 89231 = true := by kernel_check_true
private theorem target89231 : target (flat 89231) = 36408 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 89224 ≤ a) (hi : a < 89232) :
    CheckedAddress a := by
  have choice : a = 89224 ∨ a = 89225 ∨ a = 89226 ∨ a = 89227 ∨ a = 89228 ∨ a = 89229 ∨ a = 89230 ∨ a = 89231 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target89224]
    exact ⟨move89224, price36391⟩
  · unfold CheckedAddress
    rw [target89225]
    exact ⟨move89225, price36390⟩
  · unfold CheckedAddress
    rw [target89226]
    exact ⟨move89226, price36389⟩
  · unfold CheckedAddress
    rw [target89227]
    exact ⟨move89227, price36415⟩
  · unfold CheckedAddress
    rw [target89228]
    exact ⟨move89228, price36402⟩
  · unfold CheckedAddress
    rw [target89229]
    exact ⟨move89229, price36390⟩
  · unfold CheckedAddress
    rw [target89230]
    exact ⟨move89230, price36386⟩
  · unfold CheckedAddress
    rw [target89231]
    exact ⟨move89231, price36408⟩

end Levine.RankThreeLowCharts.Chart648
