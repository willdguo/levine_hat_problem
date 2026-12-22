import Levine.RankThreeLowCharts.Chart1034SharedShards.Input
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1034SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart1034
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move105479 : moveTest 105479 = true := by kernel_check_true
private theorem target105479 : target (flat 105479) = 45255 := of_decide_eq_true (by kernel_check_true)

private theorem move105480 : moveTest 105480 = true := by kernel_check_true
private theorem target105480 : target (flat 105480) = 45280 := of_decide_eq_true (by kernel_check_true)

private theorem move105481 : moveTest 105481 = true := by kernel_check_true
private theorem target105481 : target (flat 105481) = 45278 := of_decide_eq_true (by kernel_check_true)

private theorem move105482 : moveTest 105482 = true := by kernel_check_true
private theorem target105482 : target (flat 105482) = 45256 := of_decide_eq_true (by kernel_check_true)

private theorem move105483 : moveTest 105483 = true := by kernel_check_true
private theorem target105483 : target (flat 105483) = 45279 := of_decide_eq_true (by kernel_check_true)

private theorem move105484 : moveTest 105484 = true := by kernel_check_true
private theorem target105484 : target (flat 105484) = 45252 := of_decide_eq_true (by kernel_check_true)

private theorem move105485 : moveTest 105485 = true := by kernel_check_true
private theorem target105485 : target (flat 105485) = 45266 := of_decide_eq_true (by kernel_check_true)

private theorem move105486 : moveTest 105486 = true := by kernel_check_true
private theorem target105486 : target (flat 105486) = 45268 := of_decide_eq_true (by kernel_check_true)


theorem moves4 (a : ℕ) (lo : 105479 ≤ a) (hi : a < 105487) :
    CheckedAddress a := by
  have choice : a = 105479 ∨ a = 105480 ∨ a = 105481 ∨ a = 105482 ∨ a = 105483 ∨ a = 105484 ∨ a = 105485 ∨ a = 105486 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target105479]
    exact ⟨move105479, price45255⟩
  · unfold CheckedAddress
    rw [target105480]
    exact ⟨move105480, price45280⟩
  · unfold CheckedAddress
    rw [target105481]
    exact ⟨move105481, price45278⟩
  · unfold CheckedAddress
    rw [target105482]
    exact ⟨move105482, price45256⟩
  · unfold CheckedAddress
    rw [target105483]
    exact ⟨move105483, price45279⟩
  · unfold CheckedAddress
    rw [target105484]
    exact ⟨move105484, price45252⟩
  · unfold CheckedAddress
    rw [target105485]
    exact ⟨move105485, price45266⟩
  · unfold CheckedAddress
    rw [target105486]
    exact ⟨move105486, price45268⟩

end Levine.RankThreeLowCharts.Chart1034
