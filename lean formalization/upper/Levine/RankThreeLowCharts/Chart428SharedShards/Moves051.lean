import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68403 : moveTest 68403 = true := by kernel_check_true
private theorem target68403 : target (flat 68403) = 24083 := of_decide_eq_true (by kernel_check_true)

private theorem move68404 : moveTest 68404 = true := by kernel_check_true
private theorem target68404 : target (flat 68404) = 24085 := of_decide_eq_true (by kernel_check_true)

private theorem move68405 : moveTest 68405 = true := by kernel_check_true
private theorem target68405 : target (flat 68405) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68406 : moveTest 68406 = true := by kernel_check_true
private theorem target68406 : target (flat 68406) = 24094 := of_decide_eq_true (by kernel_check_true)

private theorem move68407 : moveTest 68407 = true := by kernel_check_true
private theorem target68407 : target (flat 68407) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68408 : moveTest 68408 = true := by kernel_check_true
private theorem target68408 : target (flat 68408) = 24106 := of_decide_eq_true (by kernel_check_true)

private theorem move68409 : moveTest 68409 = true := by kernel_check_true
private theorem target68409 : target (flat 68409) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68410 : moveTest 68410 = true := by kernel_check_true
private theorem target68410 : target (flat 68410) = 24087 := of_decide_eq_true (by kernel_check_true)

theorem moves51 (a : ℕ) (lo : 68403 ≤ a) (hi : a < 68411) :
    CheckedAddress a := by
  have choice : a = 68403 ∨ a = 68404 ∨ a = 68405 ∨ a = 68406 ∨ a = 68407 ∨ a = 68408 ∨ a = 68409 ∨ a = 68410 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68403]
    exact ⟨move68403, price24083⟩
  · unfold CheckedAddress
    rw [target68404]
    exact ⟨move68404, price24085⟩
  · unfold CheckedAddress
    rw [target68405]
    exact ⟨move68405, price24094⟩
  · unfold CheckedAddress
    rw [target68406]
    exact ⟨move68406, price24094⟩
  · unfold CheckedAddress
    rw [target68407]
    exact ⟨move68407, price24106⟩
  · unfold CheckedAddress
    rw [target68408]
    exact ⟨move68408, price24106⟩
  · unfold CheckedAddress
    rw [target68409]
    exact ⟨move68409, price24087⟩
  · unfold CheckedAddress
    rw [target68410]
    exact ⟨move68410, price24087⟩

end Levine.RankThreeLowCharts.Chart428
