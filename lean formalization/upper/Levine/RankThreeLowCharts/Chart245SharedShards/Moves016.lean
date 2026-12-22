import Levine.RankThreeLowCharts.Chart245SharedShards.Input
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart245SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart245
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move50155 : moveTest 50155 = true := by kernel_check_true
private theorem target50155 : target (flat 50155) = 17125 := of_decide_eq_true (by kernel_check_true)

private theorem move50156 : moveTest 50156 = true := by kernel_check_true
private theorem target50156 : target (flat 50156) = 17106 := of_decide_eq_true (by kernel_check_true)

private theorem move50157 : moveTest 50157 = true := by kernel_check_true
private theorem target50157 : target (flat 50157) = 17120 := of_decide_eq_true (by kernel_check_true)

private theorem move50158 : moveTest 50158 = true := by kernel_check_true
private theorem target50158 : target (flat 50158) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50159 : moveTest 50159 = true := by kernel_check_true
private theorem target50159 : target (flat 50159) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50160 : moveTest 50160 = true := by kernel_check_true
private theorem target50160 : target (flat 50160) = 17129 := of_decide_eq_true (by kernel_check_true)

private theorem move50161 : moveTest 50161 = true := by kernel_check_true
private theorem target50161 : target (flat 50161) = 17114 := of_decide_eq_true (by kernel_check_true)

private theorem move50162 : moveTest 50162 = true := by kernel_check_true
private theorem target50162 : target (flat 50162) = 17120 := of_decide_eq_true (by kernel_check_true)


theorem moves16 (a : ℕ) (lo : 50155 ≤ a) (hi : a < 50163) :
    CheckedAddress a := by
  have choice : a = 50155 ∨ a = 50156 ∨ a = 50157 ∨ a = 50158 ∨ a = 50159 ∨ a = 50160 ∨ a = 50161 ∨ a = 50162 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target50155]
    exact ⟨move50155, price17125⟩
  · unfold CheckedAddress
    rw [target50156]
    exact ⟨move50156, price17106⟩
  · unfold CheckedAddress
    rw [target50157]
    exact ⟨move50157, price17120⟩
  · unfold CheckedAddress
    rw [target50158]
    exact ⟨move50158, price17129⟩
  · unfold CheckedAddress
    rw [target50159]
    exact ⟨move50159, price17114⟩
  · unfold CheckedAddress
    rw [target50160]
    exact ⟨move50160, price17129⟩
  · unfold CheckedAddress
    rw [target50161]
    exact ⟨move50161, price17114⟩
  · unfold CheckedAddress
    rw [target50162]
    exact ⟨move50162, price17120⟩

end Levine.RankThreeLowCharts.Chart245
