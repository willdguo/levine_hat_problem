import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51220 : moveTest 51220 = true := by kernel_check_true
private theorem target51220 : target (flat 51220) = 17528 := of_decide_eq_true (by kernel_check_true)

private theorem move51221 : moveTest 51221 = true := by kernel_check_true
private theorem target51221 : target (flat 51221) = 17548 := of_decide_eq_true (by kernel_check_true)

private theorem move51222 : moveTest 51222 = true := by kernel_check_true
private theorem target51222 : target (flat 51222) = 17527 := of_decide_eq_true (by kernel_check_true)

private theorem move51223 : moveTest 51223 = true := by kernel_check_true
private theorem target51223 : target (flat 51223) = 17530 := of_decide_eq_true (by kernel_check_true)

private theorem move51224 : moveTest 51224 = true := by kernel_check_true
private theorem target51224 : target (flat 51224) = 17530 := of_decide_eq_true (by kernel_check_true)

private theorem move51225 : moveTest 51225 = true := by kernel_check_true
private theorem target51225 : target (flat 51225) = 17542 := of_decide_eq_true (by kernel_check_true)

private theorem move51226 : moveTest 51226 = true := by kernel_check_true
private theorem target51226 : target (flat 51226) = 17560 := of_decide_eq_true (by kernel_check_true)

private theorem move51227 : moveTest 51227 = true := by kernel_check_true
private theorem target51227 : target (flat 51227) = 17560 := of_decide_eq_true (by kernel_check_true)

private theorem move51228 : moveTest 51228 = true := by kernel_check_true
private theorem target51228 : target (flat 51228) = 17561 := of_decide_eq_true (by kernel_check_true)

private theorem move51229 : moveTest 51229 = true := by kernel_check_true
private theorem target51229 : target (flat 51229) = 17561 := of_decide_eq_true (by kernel_check_true)

private theorem move51230 : moveTest 51230 = true := by kernel_check_true
private theorem target51230 : target (flat 51230) = 17543 := of_decide_eq_true (by kernel_check_true)

private theorem move51231 : moveTest 51231 = true := by kernel_check_true
private theorem target51231 : target (flat 51231) = 17555 := of_decide_eq_true (by kernel_check_true)

private theorem move51232 : moveTest 51232 = true := by kernel_check_true
private theorem target51232 : target (flat 51232) = 17555 := of_decide_eq_true (by kernel_check_true)

private theorem move51233 : moveTest 51233 = true := by kernel_check_true
private theorem target51233 : target (flat 51233) = 17526 := of_decide_eq_true (by kernel_check_true)

private theorem move51234 : moveTest 51234 = true := by kernel_check_true
private theorem target51234 : target (flat 51234) = 17531 := of_decide_eq_true (by kernel_check_true)

private theorem move51235 : moveTest 51235 = true := by kernel_check_true
private theorem target51235 : target (flat 51235) = 17529 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 51220 ≤ a) (hi : a < 51236) :
    CheckedAddress a := by
  have choice : a = 51220 ∨ a = 51221 ∨ a = 51222 ∨ a = 51223 ∨ a = 51224 ∨ a = 51225 ∨ a = 51226 ∨ a = 51227 ∨ a = 51228 ∨ a = 51229 ∨ a = 51230 ∨ a = 51231 ∨ a = 51232 ∨ a = 51233 ∨ a = 51234 ∨ a = 51235 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51220]
    exact ⟨move51220, price17528⟩
  · unfold CheckedAddress
    rw [target51221]
    exact ⟨move51221, price17548⟩
  · unfold CheckedAddress
    rw [target51222]
    exact ⟨move51222, price17527⟩
  · unfold CheckedAddress
    rw [target51223]
    exact ⟨move51223, price17530⟩
  · unfold CheckedAddress
    rw [target51224]
    exact ⟨move51224, price17530⟩
  · unfold CheckedAddress
    rw [target51225]
    exact ⟨move51225, price17542⟩
  · unfold CheckedAddress
    rw [target51226]
    exact ⟨move51226, price17560⟩
  · unfold CheckedAddress
    rw [target51227]
    exact ⟨move51227, price17560⟩
  · unfold CheckedAddress
    rw [target51228]
    exact ⟨move51228, price17561⟩
  · unfold CheckedAddress
    rw [target51229]
    exact ⟨move51229, price17561⟩
  · unfold CheckedAddress
    rw [target51230]
    exact ⟨move51230, price17543⟩
  · unfold CheckedAddress
    rw [target51231]
    exact ⟨move51231, price17555⟩
  · unfold CheckedAddress
    rw [target51232]
    exact ⟨move51232, price17555⟩
  · unfold CheckedAddress
    rw [target51233]
    exact ⟨move51233, price17526⟩
  · unfold CheckedAddress
    rw [target51234]
    exact ⟨move51234, price17531⟩
  · unfold CheckedAddress
    rw [target51235]
    exact ⟨move51235, price17529⟩

end Levine.RankThreeLowCharts.Chart255
