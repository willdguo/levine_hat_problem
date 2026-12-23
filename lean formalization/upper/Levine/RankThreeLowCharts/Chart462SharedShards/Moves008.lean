import Levine.RankThreeLowCharts.Chart462SharedShards.Input
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart462SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart462
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move74235 : moveTest 74235 = true := by kernel_check_true
private theorem target74235 : target (flat 74235) = 27715 := of_decide_eq_true (by kernel_check_true)

private theorem move74236 : moveTest 74236 = true := by kernel_check_true
private theorem target74236 : target (flat 74236) = 27712 := of_decide_eq_true (by kernel_check_true)

private theorem move74237 : moveTest 74237 = true := by kernel_check_true
private theorem target74237 : target (flat 74237) = 27714 := of_decide_eq_true (by kernel_check_true)

private theorem move74238 : moveTest 74238 = true := by kernel_check_true
private theorem target74238 : target (flat 74238) = 27707 := of_decide_eq_true (by kernel_check_true)

private theorem move74239 : moveTest 74239 = true := by kernel_check_true
private theorem target74239 : target (flat 74239) = 27736 := of_decide_eq_true (by kernel_check_true)

private theorem move74240 : moveTest 74240 = true := by kernel_check_true
private theorem target74240 : target (flat 74240) = 27721 := of_decide_eq_true (by kernel_check_true)

private theorem move74241 : moveTest 74241 = true := by kernel_check_true
private theorem target74241 : target (flat 74241) = 27723 := of_decide_eq_true (by kernel_check_true)

private theorem move74242 : moveTest 74242 = true := by kernel_check_true
private theorem target74242 : target (flat 74242) = 27711 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 74235 ≤ a) (hi : a < 74243) :
    CheckedAddress a := by
  have choice : a = 74235 ∨ a = 74236 ∨ a = 74237 ∨ a = 74238 ∨ a = 74239 ∨ a = 74240 ∨ a = 74241 ∨ a = 74242 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target74235]
    exact ⟨move74235, price27715⟩
  · unfold CheckedAddress
    rw [target74236]
    exact ⟨move74236, price27712⟩
  · unfold CheckedAddress
    rw [target74237]
    exact ⟨move74237, price27714⟩
  · unfold CheckedAddress
    rw [target74238]
    exact ⟨move74238, price27707⟩
  · unfold CheckedAddress
    rw [target74239]
    exact ⟨move74239, price27736⟩
  · unfold CheckedAddress
    rw [target74240]
    exact ⟨move74240, price27721⟩
  · unfold CheckedAddress
    rw [target74241]
    exact ⟨move74241, price27723⟩
  · unfold CheckedAddress
    rw [target74242]
    exact ⟨move74242, price27711⟩

end Levine.RankThreeLowCharts.Chart462
