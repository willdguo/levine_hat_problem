import Levine.RankThreeLowCharts.Chart481SharedShards.Input
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart481SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart481
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move77249 : moveTest 77249 = true := by kernel_check_true
private theorem target77249 : target (flat 77249) = 29434 := of_decide_eq_true (by kernel_check_true)

private theorem move77250 : moveTest 77250 = true := by kernel_check_true
private theorem target77250 : target (flat 77250) = 29445 := of_decide_eq_true (by kernel_check_true)

private theorem move77251 : moveTest 77251 = true := by kernel_check_true
private theorem target77251 : target (flat 77251) = 29446 := of_decide_eq_true (by kernel_check_true)

private theorem move77252 : moveTest 77252 = true := by kernel_check_true
private theorem target77252 : target (flat 77252) = 29437 := of_decide_eq_true (by kernel_check_true)

private theorem move77253 : moveTest 77253 = true := by kernel_check_true
private theorem target77253 : target (flat 77253) = 29425 := of_decide_eq_true (by kernel_check_true)

private theorem move77254 : moveTest 77254 = true := by kernel_check_true
private theorem target77254 : target (flat 77254) = 29443 := of_decide_eq_true (by kernel_check_true)

private theorem move77255 : moveTest 77255 = true := by kernel_check_true
private theorem target77255 : target (flat 77255) = 29470 := of_decide_eq_true (by kernel_check_true)

private theorem move77256 : moveTest 77256 = true := by kernel_check_true
private theorem target77256 : target (flat 77256) = 29438 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 77249 ≤ a) (hi : a < 77257) :
    CheckedAddress a := by
  have choice : a = 77249 ∨ a = 77250 ∨ a = 77251 ∨ a = 77252 ∨ a = 77253 ∨ a = 77254 ∨ a = 77255 ∨ a = 77256 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target77249]
    exact ⟨move77249, price29434⟩
  · unfold CheckedAddress
    rw [target77250]
    exact ⟨move77250, price29445⟩
  · unfold CheckedAddress
    rw [target77251]
    exact ⟨move77251, price29446⟩
  · unfold CheckedAddress
    rw [target77252]
    exact ⟨move77252, price29437⟩
  · unfold CheckedAddress
    rw [target77253]
    exact ⟨move77253, price29425⟩
  · unfold CheckedAddress
    rw [target77254]
    exact ⟨move77254, price29443⟩
  · unfold CheckedAddress
    rw [target77255]
    exact ⟨move77255, price29470⟩
  · unfold CheckedAddress
    rw [target77256]
    exact ⟨move77256, price29438⟩

end Levine.RankThreeLowCharts.Chart481
