import Levine.RankThreeLowCharts.Chart405SharedShards.Input
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart405SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart405
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move67178 : moveTest 67178 = true := by kernel_check_true
private theorem target67178 : target (flat 67178) = 23763 := of_decide_eq_true (by kernel_check_true)

private theorem move67179 : moveTest 67179 = true := by kernel_check_true
private theorem target67179 : target (flat 67179) = 23769 := of_decide_eq_true (by kernel_check_true)

private theorem move67180 : moveTest 67180 = true := by kernel_check_true
private theorem target67180 : target (flat 67180) = 23780 := of_decide_eq_true (by kernel_check_true)

private theorem move67181 : moveTest 67181 = true := by kernel_check_true
private theorem target67181 : target (flat 67181) = 23768 := of_decide_eq_true (by kernel_check_true)

private theorem move67182 : moveTest 67182 = true := by kernel_check_true
private theorem target67182 : target (flat 67182) = 23783 := of_decide_eq_true (by kernel_check_true)

private theorem move67183 : moveTest 67183 = true := by kernel_check_true
private theorem target67183 : target (flat 67183) = 23790 := of_decide_eq_true (by kernel_check_true)

private theorem move67184 : moveTest 67184 = true := by kernel_check_true
private theorem target67184 : target (flat 67184) = 23762 := of_decide_eq_true (by kernel_check_true)

private theorem move67185 : moveTest 67185 = true := by kernel_check_true
private theorem target67185 : target (flat 67185) = 23757 := of_decide_eq_true (by kernel_check_true)

private theorem move67186 : moveTest 67186 = true := by kernel_check_true
private theorem target67186 : target (flat 67186) = 23752 := of_decide_eq_true (by kernel_check_true)

private theorem move67187 : moveTest 67187 = true := by kernel_check_true
private theorem target67187 : target (flat 67187) = 23747 := of_decide_eq_true (by kernel_check_true)

private theorem move67188 : moveTest 67188 = true := by kernel_check_true
private theorem target67188 : target (flat 67188) = 23753 := of_decide_eq_true (by kernel_check_true)

private theorem move67189 : moveTest 67189 = true := by kernel_check_true
private theorem target67189 : target (flat 67189) = 23741 := of_decide_eq_true (by kernel_check_true)

private theorem move67190 : moveTest 67190 = true := by kernel_check_true
private theorem target67190 : target (flat 67190) = 23767 := of_decide_eq_true (by kernel_check_true)

private theorem move67191 : moveTest 67191 = true := by kernel_check_true
private theorem target67191 : target (flat 67191) = 23776 := of_decide_eq_true (by kernel_check_true)

private theorem move67192 : moveTest 67192 = true := by kernel_check_true
private theorem target67192 : target (flat 67192) = 23754 := of_decide_eq_true (by kernel_check_true)

private theorem move67193 : moveTest 67193 = true := by kernel_check_true
private theorem target67193 : target (flat 67193) = 23748 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 67178 ≤ a) (hi : a < 67194) :
    CheckedAddress a := by
  have choice : a = 67178 ∨ a = 67179 ∨ a = 67180 ∨ a = 67181 ∨ a = 67182 ∨ a = 67183 ∨ a = 67184 ∨ a = 67185 ∨ a = 67186 ∨ a = 67187 ∨ a = 67188 ∨ a = 67189 ∨ a = 67190 ∨ a = 67191 ∨ a = 67192 ∨ a = 67193 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target67178]
    exact ⟨move67178, price23763⟩
  · unfold CheckedAddress
    rw [target67179]
    exact ⟨move67179, price23769⟩
  · unfold CheckedAddress
    rw [target67180]
    exact ⟨move67180, price23780⟩
  · unfold CheckedAddress
    rw [target67181]
    exact ⟨move67181, price23768⟩
  · unfold CheckedAddress
    rw [target67182]
    exact ⟨move67182, price23783⟩
  · unfold CheckedAddress
    rw [target67183]
    exact ⟨move67183, price23790⟩
  · unfold CheckedAddress
    rw [target67184]
    exact ⟨move67184, price23762⟩
  · unfold CheckedAddress
    rw [target67185]
    exact ⟨move67185, price23757⟩
  · unfold CheckedAddress
    rw [target67186]
    exact ⟨move67186, price23752⟩
  · unfold CheckedAddress
    rw [target67187]
    exact ⟨move67187, price23747⟩
  · unfold CheckedAddress
    rw [target67188]
    exact ⟨move67188, price23753⟩
  · unfold CheckedAddress
    rw [target67189]
    exact ⟨move67189, price23741⟩
  · unfold CheckedAddress
    rw [target67190]
    exact ⟨move67190, price23767⟩
  · unfold CheckedAddress
    rw [target67191]
    exact ⟨move67191, price23776⟩
  · unfold CheckedAddress
    rw [target67192]
    exact ⟨move67192, price23754⟩
  · unfold CheckedAddress
    rw [target67193]
    exact ⟨move67193, price23748⟩

end Levine.RankThreeLowCharts.Chart405
