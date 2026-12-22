import Levine.RankThreeLowCharts.Chart290SharedShards.Input
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart290SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart290
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move58273 : moveTest 58273 = true := by kernel_check_true
private theorem target58273 : target (flat 58273) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58274 : moveTest 58274 = true := by kernel_check_true
private theorem target58274 : target (flat 58274) = 19153 := of_decide_eq_true (by kernel_check_true)

private theorem move58275 : moveTest 58275 = true := by kernel_check_true
private theorem target58275 : target (flat 58275) = 19144 := of_decide_eq_true (by kernel_check_true)

private theorem move58276 : moveTest 58276 = true := by kernel_check_true
private theorem target58276 : target (flat 58276) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58277 : moveTest 58277 = true := by kernel_check_true
private theorem target58277 : target (flat 58277) = 19159 := of_decide_eq_true (by kernel_check_true)

private theorem move58278 : moveTest 58278 = true := by kernel_check_true
private theorem target58278 : target (flat 58278) = 19162 := of_decide_eq_true (by kernel_check_true)

private theorem move58279 : moveTest 58279 = true := by kernel_check_true
private theorem target58279 : target (flat 58279) = 19146 := of_decide_eq_true (by kernel_check_true)

private theorem move58280 : moveTest 58280 = true := by kernel_check_true
private theorem target58280 : target (flat 58280) = 19154 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 58273 ≤ a) (hi : a < 58281) :
    CheckedAddress a := by
  have choice : a = 58273 ∨ a = 58274 ∨ a = 58275 ∨ a = 58276 ∨ a = 58277 ∨ a = 58278 ∨ a = 58279 ∨ a = 58280 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target58273]
    exact ⟨move58273, price19153⟩
  · unfold CheckedAddress
    rw [target58274]
    exact ⟨move58274, price19153⟩
  · unfold CheckedAddress
    rw [target58275]
    exact ⟨move58275, price19144⟩
  · unfold CheckedAddress
    rw [target58276]
    exact ⟨move58276, price19159⟩
  · unfold CheckedAddress
    rw [target58277]
    exact ⟨move58277, price19159⟩
  · unfold CheckedAddress
    rw [target58278]
    exact ⟨move58278, price19162⟩
  · unfold CheckedAddress
    rw [target58279]
    exact ⟨move58279, price19146⟩
  · unfold CheckedAddress
    rw [target58280]
    exact ⟨move58280, price19154⟩

end Levine.RankThreeLowCharts.Chart290
