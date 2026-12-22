import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices004

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58225 : moveTest 58225 = true := by kernel_check_true
private theorem target58225 : target (flat 58225) = 19147 := of_decide_eq_true (by kernel_check_true)

private theorem move58226 : moveTest 58226 = true := by kernel_check_true
private theorem target58226 : target (flat 58226) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58227 : moveTest 58227 = true := by kernel_check_true
private theorem target58227 : target (flat 58227) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58228 : moveTest 58228 = true := by kernel_check_true
private theorem target58228 : target (flat 58228) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58229 : moveTest 58229 = true := by kernel_check_true
private theorem target58229 : target (flat 58229) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58230 : moveTest 58230 = true := by kernel_check_true
private theorem target58230 : target (flat 58230) = 19147 := of_decide_eq_true (by kernel_check_true)

private theorem move58231 : moveTest 58231 = true := by kernel_check_true
private theorem target58231 : target (flat 58231) = 19151 := of_decide_eq_true (by kernel_check_true)

private theorem move58232 : moveTest 58232 = true := by kernel_check_true
private theorem target58232 : target (flat 58232) = 19151 := of_decide_eq_true (by kernel_check_true)


theorem moves2 (a : ℕ) (lo : 58225 ≤ a) (hi : a < 58233) :
    CheckedAddress a := by
  have choice : a = 58225 ∨ a = 58226 ∨ a = 58227 ∨ a = 58228 ∨ a = 58229 ∨ a = 58230 ∨ a = 58231 ∨ a = 58232 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58225]
    exact ⟨move58225, price19147⟩
  · unfold CheckedAddress
    rw [target58226]
    exact ⟨move58226, price19151⟩
  · unfold CheckedAddress
    rw [target58227]
    exact ⟨move58227, price19151⟩
  · unfold CheckedAddress
    rw [target58228]
    exact ⟨move58228, price19151⟩
  · unfold CheckedAddress
    rw [target58229]
    exact ⟨move58229, price19151⟩
  · unfold CheckedAddress
    rw [target58230]
    exact ⟨move58230, price19147⟩
  · unfold CheckedAddress
    rw [target58231]
    exact ⟨move58231, price19151⟩
  · unfold CheckedAddress
    rw [target58232]
    exact ⟨move58232, price19151⟩

end Levine.RankThreeLowCharts.Chart290
