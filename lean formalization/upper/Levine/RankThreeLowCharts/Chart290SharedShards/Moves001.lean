import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58217 : moveTest 58217 = true := by kernel_check_true
private theorem target58217 : target (flat 58217) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58218 : moveTest 58218 = true := by kernel_check_true
private theorem target58218 : target (flat 58218) = 19154 := of_decide_eq_true (by kernel_check_true)

private theorem move58219 : moveTest 58219 = true := by kernel_check_true
private theorem target58219 : target (flat 58219) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58220 : moveTest 58220 = true := by kernel_check_true
private theorem target58220 : target (flat 58220) = 19150 := of_decide_eq_true (by kernel_check_true)

private theorem move58221 : moveTest 58221 = true := by kernel_check_true
private theorem target58221 : target (flat 58221) = 19162 := of_decide_eq_true (by kernel_check_true)

private theorem move58222 : moveTest 58222 = true := by kernel_check_true
private theorem target58222 : target (flat 58222) = 19144 := of_decide_eq_true (by kernel_check_true)

private theorem move58223 : moveTest 58223 = true := by kernel_check_true
private theorem target58223 : target (flat 58223) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58224 : moveTest 58224 = true := by kernel_check_true
private theorem target58224 : target (flat 58224) = 19159 := of_decide_eq_true (by kernel_check_true)


theorem moves1 (a : ℕ) (lo : 58217 ≤ a) (hi : a < 58225) :
    CheckedAddress a := by
  have choice : a = 58217 ∨ a = 58218 ∨ a = 58219 ∨ a = 58220 ∨ a = 58221 ∨ a = 58222 ∨ a = 58223 ∨ a = 58224 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58217]
    exact ⟨move58217, price19154⟩
  · unfold CheckedAddress
    rw [target58218]
    exact ⟨move58218, price19154⟩
  · unfold CheckedAddress
    rw [target58219]
    exact ⟨move58219, price19150⟩
  · unfold CheckedAddress
    rw [target58220]
    exact ⟨move58220, price19150⟩
  · unfold CheckedAddress
    rw [target58221]
    exact ⟨move58221, price19162⟩
  · unfold CheckedAddress
    rw [target58222]
    exact ⟨move58222, price19144⟩
  · unfold CheckedAddress
    rw [target58223]
    exact ⟨move58223, price19159⟩
  · unfold CheckedAddress
    rw [target58224]
    exact ⟨move58224, price19159⟩

end Levine.RankThreeLowCharts.Chart290
