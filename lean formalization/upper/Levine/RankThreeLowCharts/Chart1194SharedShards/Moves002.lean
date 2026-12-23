import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices024
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110476 : moveTest 110476 = true := by kernel_check_true
private theorem target110476 : target (flat 110476) = 46738 := of_decide_eq_true (by kernel_check_true)

private theorem move110477 : moveTest 110477 = true := by kernel_check_true
private theorem target110477 : target (flat 110477) = 46728 := of_decide_eq_true (by kernel_check_true)

private theorem move110478 : moveTest 110478 = true := by kernel_check_true
private theorem target110478 : target (flat 110478) = 46773 := of_decide_eq_true (by kernel_check_true)

private theorem move110479 : moveTest 110479 = true := by kernel_check_true
private theorem target110479 : target (flat 110479) = 46768 := of_decide_eq_true (by kernel_check_true)

private theorem move110480 : moveTest 110480 = true := by kernel_check_true
private theorem target110480 : target (flat 110480) = 46746 := of_decide_eq_true (by kernel_check_true)

private theorem move110481 : moveTest 110481 = true := by kernel_check_true
private theorem target110481 : target (flat 110481) = 46756 := of_decide_eq_true (by kernel_check_true)

private theorem move110482 : moveTest 110482 = true := by kernel_check_true
private theorem target110482 : target (flat 110482) = 46727 := of_decide_eq_true (by kernel_check_true)

private theorem move110483 : moveTest 110483 = true := by kernel_check_true
private theorem target110483 : target (flat 110483) = 46771 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 110476 ≤ a) (hi : a < 110484) :
    CheckedAddress a := by
  have choice : a = 110476 ∨ a = 110477 ∨ a = 110478 ∨ a = 110479 ∨ a = 110480 ∨ a = 110481 ∨ a = 110482 ∨ a = 110483 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110476]
    exact ⟨move110476, price46738⟩
  · unfold CheckedAddress
    rw [target110477]
    exact ⟨move110477, price46728⟩
  · unfold CheckedAddress
    rw [target110478]
    exact ⟨move110478, price46773⟩
  · unfold CheckedAddress
    rw [target110479]
    exact ⟨move110479, price46768⟩
  · unfold CheckedAddress
    rw [target110480]
    exact ⟨move110480, price46746⟩
  · unfold CheckedAddress
    rw [target110481]
    exact ⟨move110481, price46756⟩
  · unfold CheckedAddress
    rw [target110482]
    exact ⟨move110482, price46727⟩
  · unfold CheckedAddress
    rw [target110483]
    exact ⟨move110483, price46771⟩

end Levine.RankThreeLowCharts.Chart1194
