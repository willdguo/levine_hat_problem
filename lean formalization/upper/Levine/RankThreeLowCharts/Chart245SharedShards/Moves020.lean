import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50187 : moveTest 50187 = true := by kernel_check_true
private theorem target50187 : target (flat 50187) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50188 : moveTest 50188 = true := by kernel_check_true
private theorem target50188 : target (flat 50188) = 17109 := of_decide_eq_true (by kernel_check_true)

private theorem move50189 : moveTest 50189 = true := by kernel_check_true
private theorem target50189 : target (flat 50189) = 17123 := of_decide_eq_true (by kernel_check_true)

private theorem move50190 : moveTest 50190 = true := by kernel_check_true
private theorem target50190 : target (flat 50190) = 17106 := of_decide_eq_true (by kernel_check_true)

private theorem move50191 : moveTest 50191 = true := by kernel_check_true
private theorem target50191 : target (flat 50191) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50192 : moveTest 50192 = true := by kernel_check_true
private theorem target50192 : target (flat 50192) = 17105 := of_decide_eq_true (by kernel_check_true)

private theorem move50193 : moveTest 50193 = true := by kernel_check_true
private theorem target50193 : target (flat 50193) = 17113 := of_decide_eq_true (by kernel_check_true)

private theorem move50194 : moveTest 50194 = true := by kernel_check_true
private theorem target50194 : target (flat 50194) = 17114 := of_decide_eq_true (by kernel_check_true)


theorem moves20 (a : ℕ) (lo : 50187 ≤ a) (hi : a < 50195) :
    CheckedAddress a := by
  have choice : a = 50187 ∨ a = 50188 ∨ a = 50189 ∨ a = 50190 ∨ a = 50191 ∨ a = 50192 ∨ a = 50193 ∨ a = 50194 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50187]
    exact ⟨move50187, price17123⟩
  · unfold CheckedAddress
    rw [target50188]
    exact ⟨move50188, price17109⟩
  · unfold CheckedAddress
    rw [target50189]
    exact ⟨move50189, price17123⟩
  · unfold CheckedAddress
    rw [target50190]
    exact ⟨move50190, price17106⟩
  · unfold CheckedAddress
    rw [target50191]
    exact ⟨move50191, price17114⟩
  · unfold CheckedAddress
    rw [target50192]
    exact ⟨move50192, price17105⟩
  · unfold CheckedAddress
    rw [target50193]
    exact ⟨move50193, price17113⟩
  · unfold CheckedAddress
    rw [target50194]
    exact ⟨move50194, price17114⟩

end Levine.RankThreeLowCharts.Chart245
