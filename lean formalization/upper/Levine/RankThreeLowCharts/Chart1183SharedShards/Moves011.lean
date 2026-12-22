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

private theorem move110392 : moveTest 110392 = true := by kernel_check_true
private theorem target110392 : target (flat 110392) = 46710 := of_decide_eq_true (by kernel_check_true)

private theorem move110393 : moveTest 110393 = true := by kernel_check_true
private theorem target110393 : target (flat 110393) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110394 : moveTest 110394 = true := by kernel_check_true
private theorem target110394 : target (flat 110394) = 46709 := of_decide_eq_true (by kernel_check_true)

private theorem move110395 : moveTest 110395 = true := by kernel_check_true
private theorem target110395 : target (flat 110395) = 46718 := of_decide_eq_true (by kernel_check_true)

private theorem move110396 : moveTest 110396 = true := by kernel_check_true
private theorem target110396 : target (flat 110396) = 46720 := of_decide_eq_true (by kernel_check_true)

private theorem move110397 : moveTest 110397 = true := by kernel_check_true
private theorem target110397 : target (flat 110397) = 46706 := of_decide_eq_true (by kernel_check_true)

private theorem move110398 : moveTest 110398 = true := by kernel_check_true
private theorem target110398 : target (flat 110398) = 46707 := of_decide_eq_true (by kernel_check_true)

private theorem move110399 : moveTest 110399 = true := by kernel_check_true
private theorem target110399 : target (flat 110399) = 46719 := of_decide_eq_true (by kernel_check_true)


theorem moves11 (a : ℕ) (lo : 110392 ≤ a) (hi : a < 110400) :
    CheckedAddress a := by
  have choice : a = 110392 ∨ a = 110393 ∨ a = 110394 ∨ a = 110395 ∨ a = 110396 ∨ a = 110397 ∨ a = 110398 ∨ a = 110399 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110392]
    exact ⟨move110392, price46710⟩
  · unfold CheckedAddress
    rw [target110393]
    exact ⟨move110393, price46709⟩
  · unfold CheckedAddress
    rw [target110394]
    exact ⟨move110394, price46709⟩
  · unfold CheckedAddress
    rw [target110395]
    exact ⟨move110395, price46718⟩
  · unfold CheckedAddress
    rw [target110396]
    exact ⟨move110396, price46720⟩
  · unfold CheckedAddress
    rw [target110397]
    exact ⟨move110397, price46706⟩
  · unfold CheckedAddress
    rw [target110398]
    exact ⟨move110398, price46707⟩
  · unfold CheckedAddress
    rw [target110399]
    exact ⟨move110399, price46719⟩

end Levine.RankThreeLowCharts.Chart1183
