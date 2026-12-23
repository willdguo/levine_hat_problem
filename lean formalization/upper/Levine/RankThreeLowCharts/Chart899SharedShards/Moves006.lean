import Levine.RankThreeLowCharts.Chart899SharedShards.Input
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart899SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart899
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101263 : moveTest 101263 = true := by kernel_check_true
private theorem target101263 : target (flat 101263) = 43616 := of_decide_eq_true (by kernel_check_true)

private theorem move101264 : moveTest 101264 = true := by kernel_check_true
private theorem target101264 : target (flat 101264) = 43610 := of_decide_eq_true (by kernel_check_true)

private theorem move101265 : moveTest 101265 = true := by kernel_check_true
private theorem target101265 : target (flat 101265) = 43610 := of_decide_eq_true (by kernel_check_true)

private theorem move101266 : moveTest 101266 = true := by kernel_check_true
private theorem target101266 : target (flat 101266) = 43595 := of_decide_eq_true (by kernel_check_true)

private theorem move101267 : moveTest 101267 = true := by kernel_check_true
private theorem target101267 : target (flat 101267) = 43595 := of_decide_eq_true (by kernel_check_true)

private theorem move101268 : moveTest 101268 = true := by kernel_check_true
private theorem target101268 : target (flat 101268) = 43597 := of_decide_eq_true (by kernel_check_true)

private theorem move101269 : moveTest 101269 = true := by kernel_check_true
private theorem target101269 : target (flat 101269) = 43597 := of_decide_eq_true (by kernel_check_true)

private theorem move101270 : moveTest 101270 = true := by kernel_check_true
private theorem target101270 : target (flat 101270) = 43594 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 101263 ≤ a) (hi : a < 101271) :
    CheckedAddress a := by
  have choice : a = 101263 ∨ a = 101264 ∨ a = 101265 ∨ a = 101266 ∨ a = 101267 ∨ a = 101268 ∨ a = 101269 ∨ a = 101270 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101263]
    exact ⟨move101263, price43616⟩
  · unfold CheckedAddress
    rw [target101264]
    exact ⟨move101264, price43610⟩
  · unfold CheckedAddress
    rw [target101265]
    exact ⟨move101265, price43610⟩
  · unfold CheckedAddress
    rw [target101266]
    exact ⟨move101266, price43595⟩
  · unfold CheckedAddress
    rw [target101267]
    exact ⟨move101267, price43595⟩
  · unfold CheckedAddress
    rw [target101268]
    exact ⟨move101268, price43597⟩
  · unfold CheckedAddress
    rw [target101269]
    exact ⟨move101269, price43597⟩
  · unfold CheckedAddress
    rw [target101270]
    exact ⟨move101270, price43594⟩

end Levine.RankThreeLowCharts.Chart899
