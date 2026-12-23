import Levine.RankThreeLowCharts.Chart170SharedShards.Input
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart170SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart170
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move40617 : moveTest 40617 = true := by kernel_check_true
private theorem target40617 : target (flat 40617) = 13423 := of_decide_eq_true (by kernel_check_true)

private theorem move40618 : moveTest 40618 = true := by kernel_check_true
private theorem target40618 : target (flat 40618) = 13410 := of_decide_eq_true (by kernel_check_true)

private theorem move40619 : moveTest 40619 = true := by kernel_check_true
private theorem target40619 : target (flat 40619) = 13415 := of_decide_eq_true (by kernel_check_true)

private theorem move40620 : moveTest 40620 = true := by kernel_check_true
private theorem target40620 : target (flat 40620) = 13406 := of_decide_eq_true (by kernel_check_true)

private theorem move40621 : moveTest 40621 = true := by kernel_check_true
private theorem target40621 : target (flat 40621) = 13398 := of_decide_eq_true (by kernel_check_true)

private theorem move40622 : moveTest 40622 = true := by kernel_check_true
private theorem target40622 : target (flat 40622) = 13426 := of_decide_eq_true (by kernel_check_true)

private theorem move40623 : moveTest 40623 = true := by kernel_check_true
private theorem target40623 : target (flat 40623) = 13418 := of_decide_eq_true (by kernel_check_true)

private theorem move40624 : moveTest 40624 = true := by kernel_check_true
private theorem target40624 : target (flat 40624) = 13393 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 40617 ≤ a) (hi : a < 40625) :
    CheckedAddress a := by
  have choice : a = 40617 ∨ a = 40618 ∨ a = 40619 ∨ a = 40620 ∨ a = 40621 ∨ a = 40622 ∨ a = 40623 ∨ a = 40624 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target40617]
    exact ⟨move40617, price13423⟩
  · unfold CheckedAddress
    rw [target40618]
    exact ⟨move40618, price13410⟩
  · unfold CheckedAddress
    rw [target40619]
    exact ⟨move40619, price13415⟩
  · unfold CheckedAddress
    rw [target40620]
    exact ⟨move40620, price13406⟩
  · unfold CheckedAddress
    rw [target40621]
    exact ⟨move40621, price13398⟩
  · unfold CheckedAddress
    rw [target40622]
    exact ⟨move40622, price13426⟩
  · unfold CheckedAddress
    rw [target40623]
    exact ⟨move40623, price13418⟩
  · unfold CheckedAddress
    rw [target40624]
    exact ⟨move40624, price13393⟩

end Levine.RankThreeLowCharts.Chart170
