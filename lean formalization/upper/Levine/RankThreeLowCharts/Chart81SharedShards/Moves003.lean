import Levine.RankThreeLowCharts.Chart81SharedShards.Input
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart81SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart81
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29520 : moveTest 29520 = true := by kernel_check_true
private theorem target29520 : target (flat 29520) = 8484 := of_decide_eq_true (by kernel_check_true)

private theorem move29521 : moveTest 29521 = true := by kernel_check_true
private theorem target29521 : target (flat 29521) = 8477 := of_decide_eq_true (by kernel_check_true)

private theorem move29522 : moveTest 29522 = true := by kernel_check_true
private theorem target29522 : target (flat 29522) = 8463 := of_decide_eq_true (by kernel_check_true)

private theorem move29523 : moveTest 29523 = true := by kernel_check_true
private theorem target29523 : target (flat 29523) = 8453 := of_decide_eq_true (by kernel_check_true)

private theorem move29524 : moveTest 29524 = true := by kernel_check_true
private theorem target29524 : target (flat 29524) = 8441 := of_decide_eq_true (by kernel_check_true)

private theorem move29525 : moveTest 29525 = true := by kernel_check_true
private theorem target29525 : target (flat 29525) = 8482 := of_decide_eq_true (by kernel_check_true)

private theorem move29526 : moveTest 29526 = true := by kernel_check_true
private theorem target29526 : target (flat 29526) = 8475 := of_decide_eq_true (by kernel_check_true)

private theorem move29527 : moveTest 29527 = true := by kernel_check_true
private theorem target29527 : target (flat 29527) = 8450 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 29520 ≤ a) (hi : a < 29528) :
    CheckedAddress a := by
  have choice : a = 29520 ∨ a = 29521 ∨ a = 29522 ∨ a = 29523 ∨ a = 29524 ∨ a = 29525 ∨ a = 29526 ∨ a = 29527 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29520]
    exact ⟨move29520, price8484⟩
  · unfold CheckedAddress
    rw [target29521]
    exact ⟨move29521, price8477⟩
  · unfold CheckedAddress
    rw [target29522]
    exact ⟨move29522, price8463⟩
  · unfold CheckedAddress
    rw [target29523]
    exact ⟨move29523, price8453⟩
  · unfold CheckedAddress
    rw [target29524]
    exact ⟨move29524, price8441⟩
  · unfold CheckedAddress
    rw [target29525]
    exact ⟨move29525, price8482⟩
  · unfold CheckedAddress
    rw [target29526]
    exact ⟨move29526, price8475⟩
  · unfold CheckedAddress
    rw [target29527]
    exact ⟨move29527, price8450⟩

end Levine.RankThreeLowCharts.Chart81
