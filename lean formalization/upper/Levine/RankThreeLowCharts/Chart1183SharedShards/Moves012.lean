import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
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

private theorem move110400 : moveTest 110400 = true := by kernel_check_true
private theorem target110400 : target (flat 110400) = 46718 := of_decide_eq_true (by kernel_check_true)

private theorem move110401 : moveTest 110401 = true := by kernel_check_true
private theorem target110401 : target (flat 110401) = 46720 := of_decide_eq_true (by kernel_check_true)

private theorem move110402 : moveTest 110402 = true := by kernel_check_true
private theorem target110402 : target (flat 110402) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110403 : moveTest 110403 = true := by kernel_check_true
private theorem target110403 : target (flat 110403) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110404 : moveTest 110404 = true := by kernel_check_true
private theorem target110404 : target (flat 110404) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110405 : moveTest 110405 = true := by kernel_check_true
private theorem target110405 : target (flat 110405) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110406 : moveTest 110406 = true := by kernel_check_true
private theorem target110406 : target (flat 110406) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110407 : moveTest 110407 = true := by kernel_check_true
private theorem target110407 : target (flat 110407) = 46708 := of_decide_eq_true (by kernel_check_true)


theorem moves12 (a : ℕ) (lo : 110400 ≤ a) (hi : a < 110408) :
    CheckedAddress a := by
  have choice : a = 110400 ∨ a = 110401 ∨ a = 110402 ∨ a = 110403 ∨ a = 110404 ∨ a = 110405 ∨ a = 110406 ∨ a = 110407 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110400]
    exact ⟨move110400, price46718⟩
  · unfold CheckedAddress
    rw [target110401]
    exact ⟨move110401, price46720⟩
  · unfold CheckedAddress
    rw [target110402]
    exact ⟨move110402, price46710⟩
  · unfold CheckedAddress
    rw [target110403]
    exact ⟨move110403, price46711⟩
  · unfold CheckedAddress
    rw [target110404]
    exact ⟨move110404, price46710⟩
  · unfold CheckedAddress
    rw [target110405]
    exact ⟨move110405, price46711⟩
  · unfold CheckedAddress
    rw [target110406]
    exact ⟨move110406, price46709⟩
  · unfold CheckedAddress
    rw [target110407]
    exact ⟨move110407, price46708⟩

end Levine.RankThreeLowCharts.Chart1183
