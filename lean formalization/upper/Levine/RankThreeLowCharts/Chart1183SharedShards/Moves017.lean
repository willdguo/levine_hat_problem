import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110440 : moveTest 110440 = true := by kernel_check_true
private theorem target110440 : target (flat 110440) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110441 : moveTest 110441 = true := by kernel_check_true
private theorem target110441 : target (flat 110441) = 46707 := of_decide_eq_true (by kernel_check_true)

private theorem move110442 : moveTest 110442 = true := by kernel_check_true
private theorem target110442 : target (flat 110442) = 46719 := of_decide_eq_true (by kernel_check_true)

private theorem move110443 : moveTest 110443 = true := by kernel_check_true
private theorem target110443 : target (flat 110443) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110444 : moveTest 110444 = true := by kernel_check_true
private theorem target110444 : target (flat 110444) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110445 : moveTest 110445 = true := by kernel_check_true
private theorem target110445 : target (flat 110445) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110446 : moveTest 110446 = true := by kernel_check_true
private theorem target110446 : target (flat 110446) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110447 : moveTest 110447 = true := by kernel_check_true
private theorem target110447 : target (flat 110447) = 46709 := of_decide_eq_true (by kernel_check_true)


theorem moves17 (a : ℕ) (lo : 110440 ≤ a) (hi : a < 110448) :
    CheckedAddress a := by
  have choice : a = 110440 ∨ a = 110441 ∨ a = 110442 ∨ a = 110443 ∨ a = 110444 ∨ a = 110445 ∨ a = 110446 ∨ a = 110447 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110440]
    exact ⟨move110440, price46706⟩
  · unfold CheckedAddress
    rw [target110441]
    exact ⟨move110441, price46707⟩
  · unfold CheckedAddress
    rw [target110442]
    exact ⟨move110442, price46719⟩
  · unfold CheckedAddress
    rw [target110443]
    exact ⟨move110443, price46711⟩
  · unfold CheckedAddress
    rw [target110444]
    exact ⟨move110444, price46711⟩
  · unfold CheckedAddress
    rw [target110445]
    exact ⟨move110445, price46708⟩
  · unfold CheckedAddress
    rw [target110446]
    exact ⟨move110446, price46708⟩
  · unfold CheckedAddress
    rw [target110447]
    exact ⟨move110447, price46709⟩

end Levine.RankThreeLowCharts.Chart1183
