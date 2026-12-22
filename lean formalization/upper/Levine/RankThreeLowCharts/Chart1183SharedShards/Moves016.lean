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

private theorem move110432 : moveTest 110432 = true := by kernel_check_true
private theorem target110432 : target (flat 110432) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110433 : moveTest 110433 = true := by kernel_check_true
private theorem target110433 : target (flat 110433) = 46711 := of_decide_eq_true (by kernel_check_true)

private theorem move110434 : moveTest 110434 = true := by kernel_check_true
private theorem target110434 : target (flat 110434) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110435 : moveTest 110435 = true := by kernel_check_true
private theorem target110435 : target (flat 110435) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110436 : moveTest 110436 = true := by kernel_check_true
private theorem target110436 : target (flat 110436) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110437 : moveTest 110437 = true := by kernel_check_true
private theorem target110437 : target (flat 110437) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110438 : moveTest 110438 = true := by kernel_check_true
private theorem target110438 : target (flat 110438) = 46718 := of_decide_eq_true (by kernel_check_true)

private theorem move110439 : moveTest 110439 = true := by kernel_check_true
private theorem target110439 : target (flat 110439) = 46720 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 110432 ≤ a) (hi : a < 110440) :
    CheckedAddress a := by
  have choice : a = 110432 ∨ a = 110433 ∨ a = 110434 ∨ a = 110435 ∨ a = 110436 ∨ a = 110437 ∨ a = 110438 ∨ a = 110439 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110432]
    exact ⟨move110432, price46711⟩
  · unfold CheckedAddress
    rw [target110433]
    exact ⟨move110433, price46711⟩
  · unfold CheckedAddress
    rw [target110434]
    exact ⟨move110434, price46710⟩
  · unfold CheckedAddress
    rw [target110435]
    exact ⟨move110435, price46710⟩
  · unfold CheckedAddress
    rw [target110436]
    exact ⟨move110436, price46709⟩
  · unfold CheckedAddress
    rw [target110437]
    exact ⟨move110437, price46709⟩
  · unfold CheckedAddress
    rw [target110438]
    exact ⟨move110438, price46718⟩
  · unfold CheckedAddress
    rw [target110439]
    exact ⟨move110439, price46720⟩

end Levine.RankThreeLowCharts.Chart1183
