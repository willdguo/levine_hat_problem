import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74267 : moveTest 74267 = true := by kernel_check_true
private theorem target74267 : target (flat 74267) = 27709 := of_decide_eq_true (by kernel_check_true)

private theorem move74268 : moveTest 74268 = true := by kernel_check_true
private theorem target74268 : target (flat 74268) = 27738 := of_decide_eq_true (by kernel_check_true)

private theorem move74269 : moveTest 74269 = true := by kernel_check_true
private theorem target74269 : target (flat 74269) = 27732 := of_decide_eq_true (by kernel_check_true)

private theorem move74270 : moveTest 74270 = true := by kernel_check_true
private theorem target74270 : target (flat 74270) = 27706 := of_decide_eq_true (by kernel_check_true)

private theorem move74271 : moveTest 74271 = true := by kernel_check_true
private theorem target74271 : target (flat 74271) = 27735 := of_decide_eq_true (by kernel_check_true)

private theorem move74272 : moveTest 74272 = true := by kernel_check_true
private theorem target74272 : target (flat 74272) = 27720 := of_decide_eq_true (by kernel_check_true)

private theorem move74273 : moveTest 74273 = true := by kernel_check_true
private theorem target74273 : target (flat 74273) = 27729 := of_decide_eq_true (by kernel_check_true)

private theorem move74274 : moveTest 74274 = true := by kernel_check_true
private theorem target74274 : target (flat 74274) = 27722 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 74267 ≤ a) (hi : a < 74275) :
    CheckedAddress a := by
  have choice : a = 74267 ∨ a = 74268 ∨ a = 74269 ∨ a = 74270 ∨ a = 74271 ∨ a = 74272 ∨ a = 74273 ∨ a = 74274 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74267]
    exact ⟨move74267, price27709⟩
  · unfold CheckedAddress
    rw [target74268]
    exact ⟨move74268, price27738⟩
  · unfold CheckedAddress
    rw [target74269]
    exact ⟨move74269, price27732⟩
  · unfold CheckedAddress
    rw [target74270]
    exact ⟨move74270, price27706⟩
  · unfold CheckedAddress
    rw [target74271]
    exact ⟨move74271, price27735⟩
  · unfold CheckedAddress
    rw [target74272]
    exact ⟨move74272, price27720⟩
  · unfold CheckedAddress
    rw [target74273]
    exact ⟨move74273, price27729⟩
  · unfold CheckedAddress
    rw [target74274]
    exact ⟨move74274, price27722⟩

end Levine.RankThreeLowCharts.Chart462
