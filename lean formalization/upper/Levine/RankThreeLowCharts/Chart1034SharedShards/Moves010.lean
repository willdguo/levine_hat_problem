import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105527 : moveTest 105527 = true := by kernel_check_true
private theorem target105527 : target (flat 105527) = 45261 := of_decide_eq_true (by kernel_check_true)

private theorem move105528 : moveTest 105528 = true := by kernel_check_true
private theorem target105528 : target (flat 105528) = 45261 := of_decide_eq_true (by kernel_check_true)

private theorem move105529 : moveTest 105529 = true := by kernel_check_true
private theorem target105529 : target (flat 105529) = 45265 := of_decide_eq_true (by kernel_check_true)

private theorem move105530 : moveTest 105530 = true := by kernel_check_true
private theorem target105530 : target (flat 105530) = 45265 := of_decide_eq_true (by kernel_check_true)

private theorem move105531 : moveTest 105531 = true := by kernel_check_true
private theorem target105531 : target (flat 105531) = 45273 := of_decide_eq_true (by kernel_check_true)

private theorem move105532 : moveTest 105532 = true := by kernel_check_true
private theorem target105532 : target (flat 105532) = 45273 := of_decide_eq_true (by kernel_check_true)

private theorem move105533 : moveTest 105533 = true := by kernel_check_true
private theorem target105533 : target (flat 105533) = 45277 := of_decide_eq_true (by kernel_check_true)

private theorem move105534 : moveTest 105534 = true := by kernel_check_true
private theorem target105534 : target (flat 105534) = 45277 := of_decide_eq_true (by kernel_check_true)


theorem moves10 (a : ℕ) (lo : 105527 ≤ a) (hi : a < 105535) :
    CheckedAddress a := by
  have choice : a = 105527 ∨ a = 105528 ∨ a = 105529 ∨ a = 105530 ∨ a = 105531 ∨ a = 105532 ∨ a = 105533 ∨ a = 105534 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105527]
    exact ⟨move105527, price45261⟩
  · unfold CheckedAddress
    rw [target105528]
    exact ⟨move105528, price45261⟩
  · unfold CheckedAddress
    rw [target105529]
    exact ⟨move105529, price45265⟩
  · unfold CheckedAddress
    rw [target105530]
    exact ⟨move105530, price45265⟩
  · unfold CheckedAddress
    rw [target105531]
    exact ⟨move105531, price45273⟩
  · unfold CheckedAddress
    rw [target105532]
    exact ⟨move105532, price45273⟩
  · unfold CheckedAddress
    rw [target105533]
    exact ⟨move105533, price45277⟩
  · unfold CheckedAddress
    rw [target105534]
    exact ⟨move105534, price45277⟩

end Levine.RankThreeLowCharts.Chart1034
