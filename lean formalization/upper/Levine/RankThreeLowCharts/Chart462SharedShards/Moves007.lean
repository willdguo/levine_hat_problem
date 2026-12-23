import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74227 : moveTest 74227 = true := by kernel_check_true
private theorem target74227 : target (flat 74227) = 27740 := of_decide_eq_true (by kernel_check_true)

private theorem move74228 : moveTest 74228 = true := by kernel_check_true
private theorem target74228 : target (flat 74228) = 27733 := of_decide_eq_true (by kernel_check_true)

private theorem move74229 : moveTest 74229 = true := by kernel_check_true
private theorem target74229 : target (flat 74229) = 27707 := of_decide_eq_true (by kernel_check_true)

private theorem move74230 : moveTest 74230 = true := by kernel_check_true
private theorem target74230 : target (flat 74230) = 27736 := of_decide_eq_true (by kernel_check_true)

private theorem move74231 : moveTest 74231 = true := by kernel_check_true
private theorem target74231 : target (flat 74231) = 27721 := of_decide_eq_true (by kernel_check_true)

private theorem move74232 : moveTest 74232 = true := by kernel_check_true
private theorem target74232 : target (flat 74232) = 27731 := of_decide_eq_true (by kernel_check_true)

private theorem move74233 : moveTest 74233 = true := by kernel_check_true
private theorem target74233 : target (flat 74233) = 27723 := of_decide_eq_true (by kernel_check_true)

private theorem move74234 : moveTest 74234 = true := by kernel_check_true
private theorem target74234 : target (flat 74234) = 27713 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 74227 ≤ a) (hi : a < 74235) :
    CheckedAddress a := by
  have choice : a = 74227 ∨ a = 74228 ∨ a = 74229 ∨ a = 74230 ∨ a = 74231 ∨ a = 74232 ∨ a = 74233 ∨ a = 74234 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74227]
    exact ⟨move74227, price27740⟩
  · unfold CheckedAddress
    rw [target74228]
    exact ⟨move74228, price27733⟩
  · unfold CheckedAddress
    rw [target74229]
    exact ⟨move74229, price27707⟩
  · unfold CheckedAddress
    rw [target74230]
    exact ⟨move74230, price27736⟩
  · unfold CheckedAddress
    rw [target74231]
    exact ⟨move74231, price27721⟩
  · unfold CheckedAddress
    rw [target74232]
    exact ⟨move74232, price27731⟩
  · unfold CheckedAddress
    rw [target74233]
    exact ⟨move74233, price27723⟩
  · unfold CheckedAddress
    rw [target74234]
    exact ⟨move74234, price27713⟩

end Levine.RankThreeLowCharts.Chart462
