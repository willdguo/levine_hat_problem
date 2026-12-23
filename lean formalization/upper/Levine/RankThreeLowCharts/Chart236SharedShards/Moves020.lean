import Levine.RankThreeLowCharts.Chart236SharedShards.Input
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart236SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart236
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48318 : moveTest 48318 = true := by kernel_check_true
private theorem target48318 : target (flat 48318) = 16918 := of_decide_eq_true (by kernel_check_true)

private theorem move48319 : moveTest 48319 = true := by kernel_check_true
private theorem target48319 : target (flat 48319) = 16921 := of_decide_eq_true (by kernel_check_true)

private theorem move48320 : moveTest 48320 = true := by kernel_check_true
private theorem target48320 : target (flat 48320) = 16911 := of_decide_eq_true (by kernel_check_true)

private theorem move48321 : moveTest 48321 = true := by kernel_check_true
private theorem target48321 : target (flat 48321) = 16927 := of_decide_eq_true (by kernel_check_true)

private theorem move48322 : moveTest 48322 = true := by kernel_check_true
private theorem target48322 : target (flat 48322) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48323 : moveTest 48323 = true := by kernel_check_true
private theorem target48323 : target (flat 48323) = 16915 := of_decide_eq_true (by kernel_check_true)

private theorem move48324 : moveTest 48324 = true := by kernel_check_true
private theorem target48324 : target (flat 48324) = 16908 := of_decide_eq_true (by kernel_check_true)

private theorem move48325 : moveTest 48325 = true := by kernel_check_true
private theorem target48325 : target (flat 48325) = 16907 := of_decide_eq_true (by kernel_check_true)

theorem moves20 (a : ℕ) (lo : 48318 ≤ a) (hi : a < 48326) :
    CheckedAddress a := by
  have choice : a = 48318 ∨ a = 48319 ∨ a = 48320 ∨ a = 48321 ∨ a = 48322 ∨ a = 48323 ∨ a = 48324 ∨ a = 48325 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48318]
    exact ⟨move48318, price16918⟩
  · unfold CheckedAddress
    rw [target48319]
    exact ⟨move48319, price16921⟩
  · unfold CheckedAddress
    rw [target48320]
    exact ⟨move48320, price16911⟩
  · unfold CheckedAddress
    rw [target48321]
    exact ⟨move48321, price16927⟩
  · unfold CheckedAddress
    rw [target48322]
    exact ⟨move48322, price16915⟩
  · unfold CheckedAddress
    rw [target48323]
    exact ⟨move48323, price16915⟩
  · unfold CheckedAddress
    rw [target48324]
    exact ⟨move48324, price16908⟩
  · unfold CheckedAddress
    rw [target48325]
    exact ⟨move48325, price16907⟩

end Levine.RankThreeLowCharts.Chart236
