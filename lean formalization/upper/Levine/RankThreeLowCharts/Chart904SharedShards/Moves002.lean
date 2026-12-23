import Levine.RankThreeLowCharts.Chart904SharedShards.Input
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart904SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart904
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move101304 : moveTest 101304 = true := by kernel_check_true
private theorem target101304 : target (flat 101304) = 43628 := of_decide_eq_true (by kernel_check_true)

private theorem move101305 : moveTest 101305 = true := by kernel_check_true
private theorem target101305 : target (flat 101305) = 43660 := of_decide_eq_true (by kernel_check_true)

private theorem move101306 : moveTest 101306 = true := by kernel_check_true
private theorem target101306 : target (flat 101306) = 43646 := of_decide_eq_true (by kernel_check_true)

private theorem move101307 : moveTest 101307 = true := by kernel_check_true
private theorem target101307 : target (flat 101307) = 43645 := of_decide_eq_true (by kernel_check_true)

private theorem move101308 : moveTest 101308 = true := by kernel_check_true
private theorem target101308 : target (flat 101308) = 43618 := of_decide_eq_true (by kernel_check_true)

private theorem move101309 : moveTest 101309 = true := by kernel_check_true
private theorem target101309 : target (flat 101309) = 43651 := of_decide_eq_true (by kernel_check_true)

private theorem move101310 : moveTest 101310 = true := by kernel_check_true
private theorem target101310 : target (flat 101310) = 43617 := of_decide_eq_true (by kernel_check_true)

private theorem move101311 : moveTest 101311 = true := by kernel_check_true
private theorem target101311 : target (flat 101311) = 43650 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 101304 ≤ a) (hi : a < 101312) :
    CheckedAddress a := by
  have choice : a = 101304 ∨ a = 101305 ∨ a = 101306 ∨ a = 101307 ∨ a = 101308 ∨ a = 101309 ∨ a = 101310 ∨ a = 101311 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target101304]
    exact ⟨move101304, price43628⟩
  · unfold CheckedAddress
    rw [target101305]
    exact ⟨move101305, price43660⟩
  · unfold CheckedAddress
    rw [target101306]
    exact ⟨move101306, price43646⟩
  · unfold CheckedAddress
    rw [target101307]
    exact ⟨move101307, price43645⟩
  · unfold CheckedAddress
    rw [target101308]
    exact ⟨move101308, price43618⟩
  · unfold CheckedAddress
    rw [target101309]
    exact ⟨move101309, price43651⟩
  · unfold CheckedAddress
    rw [target101310]
    exact ⟨move101310, price43617⟩
  · unfold CheckedAddress
    rw [target101311]
    exact ⟨move101311, price43650⟩

end Levine.RankThreeLowCharts.Chart904
