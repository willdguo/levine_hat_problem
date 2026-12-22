import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105487 : moveTest 105487 = true := by kernel_check_true
private theorem target105487 : target (flat 105487) = 45272 := of_decide_eq_true (by kernel_check_true)

private theorem move105488 : moveTest 105488 = true := by kernel_check_true
private theorem target105488 : target (flat 105488) = 45256 := of_decide_eq_true (by kernel_check_true)

private theorem move105489 : moveTest 105489 = true := by kernel_check_true
private theorem target105489 : target (flat 105489) = 45279 := of_decide_eq_true (by kernel_check_true)

private theorem move105490 : moveTest 105490 = true := by kernel_check_true
private theorem target105490 : target (flat 105490) = 45254 := of_decide_eq_true (by kernel_check_true)

private theorem move105491 : moveTest 105491 = true := by kernel_check_true
private theorem target105491 : target (flat 105491) = 45260 := of_decide_eq_true (by kernel_check_true)

private theorem move105492 : moveTest 105492 = true := by kernel_check_true
private theorem target105492 : target (flat 105492) = 45252 := of_decide_eq_true (by kernel_check_true)

private theorem move105493 : moveTest 105493 = true := by kernel_check_true
private theorem target105493 : target (flat 105493) = 45266 := of_decide_eq_true (by kernel_check_true)

private theorem move105494 : moveTest 105494 = true := by kernel_check_true
private theorem target105494 : target (flat 105494) = 45268 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 105487 ≤ a) (hi : a < 105495) :
    CheckedAddress a := by
  have choice : a = 105487 ∨ a = 105488 ∨ a = 105489 ∨ a = 105490 ∨ a = 105491 ∨ a = 105492 ∨ a = 105493 ∨ a = 105494 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105487]
    exact ⟨move105487, price45272⟩
  · unfold CheckedAddress
    rw [target105488]
    exact ⟨move105488, price45256⟩
  · unfold CheckedAddress
    rw [target105489]
    exact ⟨move105489, price45279⟩
  · unfold CheckedAddress
    rw [target105490]
    exact ⟨move105490, price45254⟩
  · unfold CheckedAddress
    rw [target105491]
    exact ⟨move105491, price45260⟩
  · unfold CheckedAddress
    rw [target105492]
    exact ⟨move105492, price45252⟩
  · unfold CheckedAddress
    rw [target105493]
    exact ⟨move105493, price45266⟩
  · unfold CheckedAddress
    rw [target105494]
    exact ⟨move105494, price45268⟩

end Levine.RankThreeLowCharts.Chart1034
