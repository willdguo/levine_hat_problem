import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62621 : moveTest 62621 = true := by kernel_check_true
private theorem target62621 : target (flat 62621) = 21241 := of_decide_eq_true (by kernel_check_true)

private theorem move62622 : moveTest 62622 = true := by kernel_check_true
private theorem target62622 : target (flat 62622) = 21202 := of_decide_eq_true (by kernel_check_true)

private theorem move62623 : moveTest 62623 = true := by kernel_check_true
private theorem target62623 : target (flat 62623) = 21212 := of_decide_eq_true (by kernel_check_true)

private theorem move62624 : moveTest 62624 = true := by kernel_check_true
private theorem target62624 : target (flat 62624) = 21199 := of_decide_eq_true (by kernel_check_true)

private theorem move62625 : moveTest 62625 = true := by kernel_check_true
private theorem target62625 : target (flat 62625) = 21209 := of_decide_eq_true (by kernel_check_true)

private theorem move62626 : moveTest 62626 = true := by kernel_check_true
private theorem target62626 : target (flat 62626) = 21186 := of_decide_eq_true (by kernel_check_true)

private theorem move62627 : moveTest 62627 = true := by kernel_check_true
private theorem target62627 : target (flat 62627) = 21229 := of_decide_eq_true (by kernel_check_true)

private theorem move62628 : moveTest 62628 = true := by kernel_check_true
private theorem target62628 : target (flat 62628) = 21232 := of_decide_eq_true (by kernel_check_true)

private theorem move62629 : moveTest 62629 = true := by kernel_check_true
private theorem target62629 : target (flat 62629) = 21188 := of_decide_eq_true (by kernel_check_true)

private theorem move62630 : moveTest 62630 = true := by kernel_check_true
private theorem target62630 : target (flat 62630) = 21187 := of_decide_eq_true (by kernel_check_true)

private theorem move62631 : moveTest 62631 = true := by kernel_check_true
private theorem target62631 : target (flat 62631) = 21238 := of_decide_eq_true (by kernel_check_true)

private theorem move62632 : moveTest 62632 = true := by kernel_check_true
private theorem target62632 : target (flat 62632) = 21195 := of_decide_eq_true (by kernel_check_true)

private theorem move62633 : moveTest 62633 = true := by kernel_check_true
private theorem target62633 : target (flat 62633) = 21205 := of_decide_eq_true (by kernel_check_true)

private theorem move62634 : moveTest 62634 = true := by kernel_check_true
private theorem target62634 : target (flat 62634) = 21239 := of_decide_eq_true (by kernel_check_true)

private theorem move62635 : moveTest 62635 = true := by kernel_check_true
private theorem target62635 : target (flat 62635) = 21235 := of_decide_eq_true (by kernel_check_true)

private theorem move62636 : moveTest 62636 = true := by kernel_check_true
private theorem target62636 : target (flat 62636) = 21221 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 62621 ≤ a) (hi : a < 62637) :
    CheckedAddress a := by
  have choice : a = 62621 ∨ a = 62622 ∨ a = 62623 ∨ a = 62624 ∨ a = 62625 ∨ a = 62626 ∨ a = 62627 ∨ a = 62628 ∨ a = 62629 ∨ a = 62630 ∨ a = 62631 ∨ a = 62632 ∨ a = 62633 ∨ a = 62634 ∨ a = 62635 ∨ a = 62636 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62621]
    exact ⟨move62621, price21241⟩
  · unfold CheckedAddress
    rw [target62622]
    exact ⟨move62622, price21202⟩
  · unfold CheckedAddress
    rw [target62623]
    exact ⟨move62623, price21212⟩
  · unfold CheckedAddress
    rw [target62624]
    exact ⟨move62624, price21199⟩
  · unfold CheckedAddress
    rw [target62625]
    exact ⟨move62625, price21209⟩
  · unfold CheckedAddress
    rw [target62626]
    exact ⟨move62626, price21186⟩
  · unfold CheckedAddress
    rw [target62627]
    exact ⟨move62627, price21229⟩
  · unfold CheckedAddress
    rw [target62628]
    exact ⟨move62628, price21232⟩
  · unfold CheckedAddress
    rw [target62629]
    exact ⟨move62629, price21188⟩
  · unfold CheckedAddress
    rw [target62630]
    exact ⟨move62630, price21187⟩
  · unfold CheckedAddress
    rw [target62631]
    exact ⟨move62631, price21238⟩
  · unfold CheckedAddress
    rw [target62632]
    exact ⟨move62632, price21195⟩
  · unfold CheckedAddress
    rw [target62633]
    exact ⟨move62633, price21205⟩
  · unfold CheckedAddress
    rw [target62634]
    exact ⟨move62634, price21239⟩
  · unfold CheckedAddress
    rw [target62635]
    exact ⟨move62635, price21235⟩
  · unfold CheckedAddress
    rw [target62636]
    exact ⟨move62636, price21221⟩

end Levine.RankThreeLowCharts.Chart364
