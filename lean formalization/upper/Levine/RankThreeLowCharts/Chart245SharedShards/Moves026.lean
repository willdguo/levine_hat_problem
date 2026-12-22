import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50235 : moveTest 50235 = true := by kernel_check_true
private theorem target50235 : target (flat 50235) = 17112 := of_decide_eq_true (by kernel_check_true)

private theorem move50236 : moveTest 50236 = true := by kernel_check_true
private theorem target50236 : target (flat 50236) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50237 : moveTest 50237 = true := by kernel_check_true
private theorem target50237 : target (flat 50237) = 17124 := of_decide_eq_true (by kernel_check_true)

private theorem move50238 : moveTest 50238 = true := by kernel_check_true
private theorem target50238 : target (flat 50238) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50239 : moveTest 50239 = true := by kernel_check_true
private theorem target50239 : target (flat 50239) = 17119 := of_decide_eq_true (by kernel_check_true)

private theorem move50240 : moveTest 50240 = true := by kernel_check_true
private theorem target50240 : target (flat 50240) = 17128 := of_decide_eq_true (by kernel_check_true)

private theorem move50241 : moveTest 50241 = true := by kernel_check_true
private theorem target50241 : target (flat 50241) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50242 : moveTest 50242 = true := by kernel_check_true
private theorem target50242 : target (flat 50242) = 17125 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 50235 ≤ a) (hi : a < 50243) :
    CheckedAddress a := by
  have choice : a = 50235 ∨ a = 50236 ∨ a = 50237 ∨ a = 50238 ∨ a = 50239 ∨ a = 50240 ∨ a = 50241 ∨ a = 50242 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50235]
    exact ⟨move50235, price17112⟩
  · unfold CheckedAddress
    rw [target50236]
    exact ⟨move50236, price17125⟩
  · unfold CheckedAddress
    rw [target50237]
    exact ⟨move50237, price17124⟩
  · unfold CheckedAddress
    rw [target50238]
    exact ⟨move50238, price17120⟩
  · unfold CheckedAddress
    rw [target50239]
    exact ⟨move50239, price17119⟩
  · unfold CheckedAddress
    rw [target50240]
    exact ⟨move50240, price17128⟩
  · unfold CheckedAddress
    rw [target50241]
    exact ⟨move50241, price17120⟩
  · unfold CheckedAddress
    rw [target50242]
    exact ⟨move50242, price17125⟩

end Levine.RankThreeLowCharts.Chart245
