import Levine.RankThreeLowCharts.Chart1183SharedShards.Input
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1183SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart1183
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110424 : moveTest 110424 = true := by kernel_check_true
private theorem target110424 : target (flat 110424) = 46718 := of_decide_eq_true (by kernel_check_true)

private theorem move110425 : moveTest 110425 = true := by kernel_check_true
private theorem target110425 : target (flat 110425) = 46707 := of_decide_eq_true (by kernel_check_true)

private theorem move110426 : moveTest 110426 = true := by kernel_check_true
private theorem target110426 : target (flat 110426) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110427 : moveTest 110427 = true := by kernel_check_true
private theorem target110427 : target (flat 110427) = 46720 := of_decide_eq_true (by kernel_check_true)

private theorem move110428 : moveTest 110428 = true := by kernel_check_true
private theorem target110428 : target (flat 110428) = 46718 := of_decide_eq_true (by kernel_check_true)

private theorem move110429 : moveTest 110429 = true := by kernel_check_true
private theorem target110429 : target (flat 110429) = 46719 := of_decide_eq_true (by kernel_check_true)

private theorem move110430 : moveTest 110430 = true := by kernel_check_true
private theorem target110430 : target (flat 110430) = 46708 := of_decide_eq_true (by kernel_check_true)

private theorem move110431 : moveTest 110431 = true := by kernel_check_true
private theorem target110431 : target (flat 110431) = 46708 := of_decide_eq_true (by kernel_check_true)


theorem moves15 (a : ℕ) (lo : 110424 ≤ a) (hi : a < 110432) :
    CheckedAddress a := by
  have choice : a = 110424 ∨ a = 110425 ∨ a = 110426 ∨ a = 110427 ∨ a = 110428 ∨ a = 110429 ∨ a = 110430 ∨ a = 110431 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110424]
    exact ⟨move110424, price46718⟩
  · unfold CheckedAddress
    rw [target110425]
    exact ⟨move110425, price46707⟩
  · unfold CheckedAddress
    rw [target110426]
    exact ⟨move110426, price46706⟩
  · unfold CheckedAddress
    rw [target110427]
    exact ⟨move110427, price46720⟩
  · unfold CheckedAddress
    rw [target110428]
    exact ⟨move110428, price46718⟩
  · unfold CheckedAddress
    rw [target110429]
    exact ⟨move110429, price46719⟩
  · unfold CheckedAddress
    rw [target110430]
    exact ⟨move110430, price46708⟩
  · unfold CheckedAddress
    rw [target110431]
    exact ⟨move110431, price46708⟩

end Levine.RankThreeLowCharts.Chart1183
