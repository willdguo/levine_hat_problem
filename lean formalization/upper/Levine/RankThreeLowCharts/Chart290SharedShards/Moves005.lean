import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58249 : moveTest 58249 = true := by kernel_check_true
private theorem target58249 : target (flat 58249) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58250 : moveTest 58250 = true := by kernel_check_true
private theorem target58250 : target (flat 58250) = 19149 := of_decide_eq_true (by kernel_check_true)

private theorem move58251 : moveTest 58251 = true := by kernel_check_true
private theorem target58251 : target (flat 58251) = 19149 := of_decide_eq_true (by kernel_check_true)

private theorem move58252 : moveTest 58252 = true := by kernel_check_true
private theorem target58252 : target (flat 58252) = 19146 := of_decide_eq_true (by kernel_check_true)

private theorem move58253 : moveTest 58253 = true := by kernel_check_true
private theorem target58253 : target (flat 58253) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58254 : moveTest 58254 = true := by kernel_check_true
private theorem target58254 : target (flat 58254) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58255 : moveTest 58255 = true := by kernel_check_true
private theorem target58255 : target (flat 58255) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58256 : moveTest 58256 = true := by kernel_check_true
private theorem target58256 : target (flat 58256) = 19154 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 58249 ≤ a) (hi : a < 58257) :
    CheckedAddress a := by
  have choice : a = 58249 ∨ a = 58250 ∨ a = 58251 ∨ a = 58252 ∨ a = 58253 ∨ a = 58254 ∨ a = 58255 ∨ a = 58256 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58249]
    exact ⟨move58249, price19154⟩
  · unfold CheckedAddress
    rw [target58250]
    exact ⟨move58250, price19149⟩
  · unfold CheckedAddress
    rw [target58251]
    exact ⟨move58251, price19149⟩
  · unfold CheckedAddress
    rw [target58252]
    exact ⟨move58252, price19146⟩
  · unfold CheckedAddress
    rw [target58253]
    exact ⟨move58253, price19150⟩
  · unfold CheckedAddress
    rw [target58254]
    exact ⟨move58254, price19150⟩
  · unfold CheckedAddress
    rw [target58255]
    exact ⟨move58255, price19154⟩
  · unfold CheckedAddress
    rw [target58256]
    exact ⟨move58256, price19154⟩

end Levine.RankThreeLowCharts.Chart290
