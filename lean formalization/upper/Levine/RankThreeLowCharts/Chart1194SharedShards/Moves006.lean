import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110508 : moveTest 110508 = true := by kernel_check_true
private theorem target110508 : target (flat 110508) = 46757 := of_decide_eq_true (by kernel_check_true)

private theorem move110509 : moveTest 110509 = true := by kernel_check_true
private theorem target110509 : target (flat 110509) = 46734 := of_decide_eq_true (by kernel_check_true)

private theorem move110510 : moveTest 110510 = true := by kernel_check_true
private theorem target110510 : target (flat 110510) = 46726 := of_decide_eq_true (by kernel_check_true)

private theorem move110511 : moveTest 110511 = true := by kernel_check_true
private theorem target110511 : target (flat 110511) = 46722 := of_decide_eq_true (by kernel_check_true)

private theorem move110512 : moveTest 110512 = true := by kernel_check_true
private theorem target110512 : target (flat 110512) = 46729 := of_decide_eq_true (by kernel_check_true)

private theorem move110513 : moveTest 110513 = true := by kernel_check_true
private theorem target110513 : target (flat 110513) = 46756 := of_decide_eq_true (by kernel_check_true)

private theorem move110514 : moveTest 110514 = true := by kernel_check_true
private theorem target110514 : target (flat 110514) = 46759 := of_decide_eq_true (by kernel_check_true)

private theorem move110515 : moveTest 110515 = true := by kernel_check_true
private theorem target110515 : target (flat 110515) = 46744 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 110508 ≤ a) (hi : a < 110516) :
    CheckedAddress a := by
  have choice : a = 110508 ∨ a = 110509 ∨ a = 110510 ∨ a = 110511 ∨ a = 110512 ∨ a = 110513 ∨ a = 110514 ∨ a = 110515 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110508]
    exact ⟨move110508, price46757⟩
  · unfold CheckedAddress
    rw [target110509]
    exact ⟨move110509, price46734⟩
  · unfold CheckedAddress
    rw [target110510]
    exact ⟨move110510, price46726⟩
  · unfold CheckedAddress
    rw [target110511]
    exact ⟨move110511, price46722⟩
  · unfold CheckedAddress
    rw [target110512]
    exact ⟨move110512, price46729⟩
  · unfold CheckedAddress
    rw [target110513]
    exact ⟨move110513, price46756⟩
  · unfold CheckedAddress
    rw [target110514]
    exact ⟨move110514, price46759⟩
  · unfold CheckedAddress
    rw [target110515]
    exact ⟨move110515, price46744⟩

end Levine.RankThreeLowCharts.Chart1194
