import Levine.RankThreeLowCharts.Chart349SharedShards.Input
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart349SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62214 : moveTest 62214 = true := by kernel_check_true
private theorem target62214 : target (flat 62214) = 21098 := of_decide_eq_true (by kernel_check_true)

private theorem move62215 : moveTest 62215 = true := by kernel_check_true
private theorem target62215 : target (flat 62215) = 21098 := of_decide_eq_true (by kernel_check_true)

private theorem move62216 : moveTest 62216 = true := by kernel_check_true
private theorem target62216 : target (flat 62216) = 21097 := of_decide_eq_true (by kernel_check_true)

private theorem move62217 : moveTest 62217 = true := by kernel_check_true
private theorem target62217 : target (flat 62217) = 21097 := of_decide_eq_true (by kernel_check_true)

private theorem move62218 : moveTest 62218 = true := by kernel_check_true
private theorem target62218 : target (flat 62218) = 21086 := of_decide_eq_true (by kernel_check_true)

private theorem move62219 : moveTest 62219 = true := by kernel_check_true
private theorem target62219 : target (flat 62219) = 21090 := of_decide_eq_true (by kernel_check_true)

private theorem move62220 : moveTest 62220 = true := by kernel_check_true
private theorem target62220 : target (flat 62220) = 21090 := of_decide_eq_true (by kernel_check_true)

private theorem move62221 : moveTest 62221 = true := by kernel_check_true
private theorem target62221 : target (flat 62221) = 21087 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 62214 ≤ a) (hi : a < 62222) :
    CheckedAddress a := by
  have choice : a = 62214 ∨ a = 62215 ∨ a = 62216 ∨ a = 62217 ∨ a = 62218 ∨ a = 62219 ∨ a = 62220 ∨ a = 62221 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62214]
    exact ⟨move62214, price21098⟩
  · unfold CheckedAddress
    rw [target62215]
    exact ⟨move62215, price21098⟩
  · unfold CheckedAddress
    rw [target62216]
    exact ⟨move62216, price21097⟩
  · unfold CheckedAddress
    rw [target62217]
    exact ⟨move62217, price21097⟩
  · unfold CheckedAddress
    rw [target62218]
    exact ⟨move62218, price21086⟩
  · unfold CheckedAddress
    rw [target62219]
    exact ⟨move62219, price21090⟩
  · unfold CheckedAddress
    rw [target62220]
    exact ⟨move62220, price21090⟩
  · unfold CheckedAddress
    rw [target62221]
    exact ⟨move62221, price21087⟩

end Levine.RankThreeLowCharts.Chart349
