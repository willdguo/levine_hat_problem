import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51108 : moveTest 51108 = true := by kernel_check_true
private theorem target51108 : target (flat 51108) = 17536 := of_decide_eq_true (by kernel_check_true)

private theorem move51109 : moveTest 51109 = true := by kernel_check_true
private theorem target51109 : target (flat 51109) = 17557 := of_decide_eq_true (by kernel_check_true)

private theorem move51110 : moveTest 51110 = true := by kernel_check_true
private theorem target51110 : target (flat 51110) = 17553 := of_decide_eq_true (by kernel_check_true)

private theorem move51111 : moveTest 51111 = true := by kernel_check_true
private theorem target51111 : target (flat 51111) = 17472 := of_decide_eq_true (by kernel_check_true)

private theorem move51112 : moveTest 51112 = true := by kernel_check_true
private theorem target51112 : target (flat 51112) = 17504 := of_decide_eq_true (by kernel_check_true)

private theorem move51113 : moveTest 51113 = true := by kernel_check_true
private theorem target51113 : target (flat 51113) = 17484 := of_decide_eq_true (by kernel_check_true)

private theorem move51114 : moveTest 51114 = true := by kernel_check_true
private theorem target51114 : target (flat 51114) = 17499 := of_decide_eq_true (by kernel_check_true)

private theorem move51115 : moveTest 51115 = true := by kernel_check_true
private theorem target51115 : target (flat 51115) = 17477 := of_decide_eq_true (by kernel_check_true)

private theorem move51116 : moveTest 51116 = true := by kernel_check_true
private theorem target51116 : target (flat 51116) = 17512 := of_decide_eq_true (by kernel_check_true)

private theorem move51117 : moveTest 51117 = true := by kernel_check_true
private theorem target51117 : target (flat 51117) = 17538 := of_decide_eq_true (by kernel_check_true)

private theorem move51118 : moveTest 51118 = true := by kernel_check_true
private theorem target51118 : target (flat 51118) = 17534 := of_decide_eq_true (by kernel_check_true)

private theorem move51119 : moveTest 51119 = true := by kernel_check_true
private theorem target51119 : target (flat 51119) = 17487 := of_decide_eq_true (by kernel_check_true)

private theorem move51120 : moveTest 51120 = true := by kernel_check_true
private theorem target51120 : target (flat 51120) = 17508 := of_decide_eq_true (by kernel_check_true)

private theorem move51121 : moveTest 51121 = true := by kernel_check_true
private theorem target51121 : target (flat 51121) = 17503 := of_decide_eq_true (by kernel_check_true)

private theorem move51122 : moveTest 51122 = true := by kernel_check_true
private theorem target51122 : target (flat 51122) = 17511 := of_decide_eq_true (by kernel_check_true)

private theorem move51123 : moveTest 51123 = true := by kernel_check_true
private theorem target51123 : target (flat 51123) = 17489 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 51108 ≤ a) (hi : a < 51124) :
    CheckedAddress a := by
  have choice : a = 51108 ∨ a = 51109 ∨ a = 51110 ∨ a = 51111 ∨ a = 51112 ∨ a = 51113 ∨ a = 51114 ∨ a = 51115 ∨ a = 51116 ∨ a = 51117 ∨ a = 51118 ∨ a = 51119 ∨ a = 51120 ∨ a = 51121 ∨ a = 51122 ∨ a = 51123 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51108]
    exact ⟨move51108, price17536⟩
  · unfold CheckedAddress
    rw [target51109]
    exact ⟨move51109, price17557⟩
  · unfold CheckedAddress
    rw [target51110]
    exact ⟨move51110, price17553⟩
  · unfold CheckedAddress
    rw [target51111]
    exact ⟨move51111, price17472⟩
  · unfold CheckedAddress
    rw [target51112]
    exact ⟨move51112, price17504⟩
  · unfold CheckedAddress
    rw [target51113]
    exact ⟨move51113, price17484⟩
  · unfold CheckedAddress
    rw [target51114]
    exact ⟨move51114, price17499⟩
  · unfold CheckedAddress
    rw [target51115]
    exact ⟨move51115, price17477⟩
  · unfold CheckedAddress
    rw [target51116]
    exact ⟨move51116, price17512⟩
  · unfold CheckedAddress
    rw [target51117]
    exact ⟨move51117, price17538⟩
  · unfold CheckedAddress
    rw [target51118]
    exact ⟨move51118, price17534⟩
  · unfold CheckedAddress
    rw [target51119]
    exact ⟨move51119, price17487⟩
  · unfold CheckedAddress
    rw [target51120]
    exact ⟨move51120, price17508⟩
  · unfold CheckedAddress
    rw [target51121]
    exact ⟨move51121, price17503⟩
  · unfold CheckedAddress
    rw [target51122]
    exact ⟨move51122, price17511⟩
  · unfold CheckedAddress
    rw [target51123]
    exact ⟨move51123, price17489⟩

end Levine.RankThreeLowCharts.Chart255
