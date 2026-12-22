import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110368 : moveTest 110368 = true := by kernel_check_true
private theorem target110368 : target (flat 110368) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110369 : moveTest 110369 = true := by kernel_check_true
private theorem target110369 : target (flat 110369) = 46719 := of_decide_eq_true (by kernel_check_true)

private theorem move110370 : moveTest 110370 = true := by kernel_check_true
private theorem target110370 : target (flat 110370) = 46707 := of_decide_eq_true (by kernel_check_true)

private theorem move110371 : moveTest 110371 = true := by kernel_check_true
private theorem target110371 : target (flat 110371) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110372 : moveTest 110372 = true := by kernel_check_true
private theorem target110372 : target (flat 110372) = 46720 := of_decide_eq_true (by kernel_check_true)

private theorem move110373 : moveTest 110373 = true := by kernel_check_true
private theorem target110373 : target (flat 110373) = 46718 := of_decide_eq_true (by kernel_check_true)

private theorem move110374 : moveTest 110374 = true := by kernel_check_true
private theorem target110374 : target (flat 110374) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110375 : moveTest 110375 = true := by kernel_check_true
private theorem target110375 : target (flat 110375) = 46708 := of_decide_eq_true (by kernel_check_true)


theorem moves8 (a : ℕ) (lo : 110368 ≤ a) (hi : a < 110376) :
    CheckedAddress a := by
  have choice : a = 110368 ∨ a = 110369 ∨ a = 110370 ∨ a = 110371 ∨ a = 110372 ∨ a = 110373 ∨ a = 110374 ∨ a = 110375 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110368]
    exact ⟨move110368, price46711⟩
  · unfold CheckedAddress
    rw [target110369]
    exact ⟨move110369, price46719⟩
  · unfold CheckedAddress
    rw [target110370]
    exact ⟨move110370, price46707⟩
  · unfold CheckedAddress
    rw [target110371]
    exact ⟨move110371, price46706⟩
  · unfold CheckedAddress
    rw [target110372]
    exact ⟨move110372, price46720⟩
  · unfold CheckedAddress
    rw [target110373]
    exact ⟨move110373, price46718⟩
  · unfold CheckedAddress
    rw [target110374]
    exact ⟨move110374, price46709⟩
  · unfold CheckedAddress
    rw [target110375]
    exact ⟨move110375, price46708⟩

end Levine.RankThreeLowCharts.Chart1183
