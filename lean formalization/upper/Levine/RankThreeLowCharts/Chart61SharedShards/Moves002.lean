import Levine.RankThreeLowCharts.Chart61SharedShards.Input
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart61SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart61
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27225 : moveTest 27225 = true := by kernel_check_true
private theorem target27225 : target (flat 27225) = 6523 := of_decide_eq_true (by kernel_check_true)

private theorem move27226 : moveTest 27226 = true := by kernel_check_true
private theorem target27226 : target (flat 27226) = 6505 := of_decide_eq_true (by kernel_check_true)

private theorem move27227 : moveTest 27227 = true := by kernel_check_true
private theorem target27227 : target (flat 27227) = 6501 := of_decide_eq_true (by kernel_check_true)

private theorem move27228 : moveTest 27228 = true := by kernel_check_true
private theorem target27228 : target (flat 27228) = 6540 := of_decide_eq_true (by kernel_check_true)

private theorem move27229 : moveTest 27229 = true := by kernel_check_true
private theorem target27229 : target (flat 27229) = 6508 := of_decide_eq_true (by kernel_check_true)

private theorem move27230 : moveTest 27230 = true := by kernel_check_true
private theorem target27230 : target (flat 27230) = 6543 := of_decide_eq_true (by kernel_check_true)

private theorem move27231 : moveTest 27231 = true := by kernel_check_true
private theorem target27231 : target (flat 27231) = 6511 := of_decide_eq_true (by kernel_check_true)

private theorem move27232 : moveTest 27232 = true := by kernel_check_true
private theorem target27232 : target (flat 27232) = 6545 := of_decide_eq_true (by kernel_check_true)

private theorem move27233 : moveTest 27233 = true := by kernel_check_true
private theorem target27233 : target (flat 27233) = 6502 := of_decide_eq_true (by kernel_check_true)

private theorem move27234 : moveTest 27234 = true := by kernel_check_true
private theorem target27234 : target (flat 27234) = 6541 := of_decide_eq_true (by kernel_check_true)

private theorem move27235 : moveTest 27235 = true := by kernel_check_true
private theorem target27235 : target (flat 27235) = 6479 := of_decide_eq_true (by kernel_check_true)

private theorem move27236 : moveTest 27236 = true := by kernel_check_true
private theorem target27236 : target (flat 27236) = 6524 := of_decide_eq_true (by kernel_check_true)

private theorem move27237 : moveTest 27237 = true := by kernel_check_true
private theorem target27237 : target (flat 27237) = 6506 := of_decide_eq_true (by kernel_check_true)

private theorem move27238 : moveTest 27238 = true := by kernel_check_true
private theorem target27238 : target (flat 27238) = 6542 := of_decide_eq_true (by kernel_check_true)

private theorem move27239 : moveTest 27239 = true := by kernel_check_true
private theorem target27239 : target (flat 27239) = 6513 := of_decide_eq_true (by kernel_check_true)

private theorem move27240 : moveTest 27240 = true := by kernel_check_true
private theorem target27240 : target (flat 27240) = 6507 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 27225 ≤ a) (hi : a < 27241) :
    CheckedAddress a := by
  have choice : a = 27225 ∨ a = 27226 ∨ a = 27227 ∨ a = 27228 ∨ a = 27229 ∨ a = 27230 ∨ a = 27231 ∨ a = 27232 ∨ a = 27233 ∨ a = 27234 ∨ a = 27235 ∨ a = 27236 ∨ a = 27237 ∨ a = 27238 ∨ a = 27239 ∨ a = 27240 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27225]
    exact ⟨move27225, price6523⟩
  · unfold CheckedAddress
    rw [target27226]
    exact ⟨move27226, price6505⟩
  · unfold CheckedAddress
    rw [target27227]
    exact ⟨move27227, price6501⟩
  · unfold CheckedAddress
    rw [target27228]
    exact ⟨move27228, price6540⟩
  · unfold CheckedAddress
    rw [target27229]
    exact ⟨move27229, price6508⟩
  · unfold CheckedAddress
    rw [target27230]
    exact ⟨move27230, price6543⟩
  · unfold CheckedAddress
    rw [target27231]
    exact ⟨move27231, price6511⟩
  · unfold CheckedAddress
    rw [target27232]
    exact ⟨move27232, price6545⟩
  · unfold CheckedAddress
    rw [target27233]
    exact ⟨move27233, price6502⟩
  · unfold CheckedAddress
    rw [target27234]
    exact ⟨move27234, price6541⟩
  · unfold CheckedAddress
    rw [target27235]
    exact ⟨move27235, price6479⟩
  · unfold CheckedAddress
    rw [target27236]
    exact ⟨move27236, price6524⟩
  · unfold CheckedAddress
    rw [target27237]
    exact ⟨move27237, price6506⟩
  · unfold CheckedAddress
    rw [target27238]
    exact ⟨move27238, price6542⟩
  · unfold CheckedAddress
    rw [target27239]
    exact ⟨move27239, price6513⟩
  · unfold CheckedAddress
    rw [target27240]
    exact ⟨move27240, price6507⟩

end Levine.RankThreeLowCharts.Chart61
