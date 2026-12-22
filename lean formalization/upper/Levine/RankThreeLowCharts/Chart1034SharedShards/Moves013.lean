import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105551 : moveTest 105551 = true := by kernel_check_true
private theorem target105551 : target (flat 105551) = 45274 := of_decide_eq_true (by kernel_check_true)

private theorem move105552 : moveTest 105552 = true := by kernel_check_true
private theorem target105552 : target (flat 105552) = 45274 := of_decide_eq_true (by kernel_check_true)

private theorem move105553 : moveTest 105553 = true := by kernel_check_true
private theorem target105553 : target (flat 105553) = 45262 := of_decide_eq_true (by kernel_check_true)

private theorem move105554 : moveTest 105554 = true := by kernel_check_true
private theorem target105554 : target (flat 105554) = 45262 := of_decide_eq_true (by kernel_check_true)

private theorem move105555 : moveTest 105555 = true := by kernel_check_true
private theorem target105555 : target (flat 105555) = 45264 := of_decide_eq_true (by kernel_check_true)

private theorem move105556 : moveTest 105556 = true := by kernel_check_true
private theorem target105556 : target (flat 105556) = 45264 := of_decide_eq_true (by kernel_check_true)

private theorem move105557 : moveTest 105557 = true := by kernel_check_true
private theorem target105557 : target (flat 105557) = 45276 := of_decide_eq_true (by kernel_check_true)

private theorem move105558 : moveTest 105558 = true := by kernel_check_true
private theorem target105558 : target (flat 105558) = 45276 := of_decide_eq_true (by kernel_check_true)


theorem moves13 (a : ℕ) (lo : 105551 ≤ a) (hi : a < 105559) :
    CheckedAddress a := by
  have choice : a = 105551 ∨ a = 105552 ∨ a = 105553 ∨ a = 105554 ∨ a = 105555 ∨ a = 105556 ∨ a = 105557 ∨ a = 105558 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105551]
    exact ⟨move105551, price45274⟩
  · unfold CheckedAddress
    rw [target105552]
    exact ⟨move105552, price45274⟩
  · unfold CheckedAddress
    rw [target105553]
    exact ⟨move105553, price45262⟩
  · unfold CheckedAddress
    rw [target105554]
    exact ⟨move105554, price45262⟩
  · unfold CheckedAddress
    rw [target105555]
    exact ⟨move105555, price45264⟩
  · unfold CheckedAddress
    rw [target105556]
    exact ⟨move105556, price45264⟩
  · unfold CheckedAddress
    rw [target105557]
    exact ⟨move105557, price45276⟩
  · unfold CheckedAddress
    rw [target105558]
    exact ⟨move105558, price45276⟩

end Levine.RankThreeLowCharts.Chart1034
