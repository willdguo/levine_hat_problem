import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51188 : moveTest 51188 = true := by kernel_check_true
private theorem target51188 : target (flat 51188) = 17501 := of_decide_eq_true (by kernel_check_true)

private theorem move51189 : moveTest 51189 = true := by kernel_check_true
private theorem target51189 : target (flat 51189) = 17486 := of_decide_eq_true (by kernel_check_true)

private theorem move51190 : moveTest 51190 = true := by kernel_check_true
private theorem target51190 : target (flat 51190) = 17521 := of_decide_eq_true (by kernel_check_true)

private theorem move51191 : moveTest 51191 = true := by kernel_check_true
private theorem target51191 : target (flat 51191) = 17462 := of_decide_eq_true (by kernel_check_true)

private theorem move51192 : moveTest 51192 = true := by kernel_check_true
private theorem target51192 : target (flat 51192) = 17461 := of_decide_eq_true (by kernel_check_true)

private theorem move51193 : moveTest 51193 = true := by kernel_check_true
private theorem target51193 : target (flat 51193) = 17506 := of_decide_eq_true (by kernel_check_true)

private theorem move51194 : moveTest 51194 = true := by kernel_check_true
private theorem target51194 : target (flat 51194) = 17522 := of_decide_eq_true (by kernel_check_true)

private theorem move51195 : moveTest 51195 = true := by kernel_check_true
private theorem target51195 : target (flat 51195) = 17493 := of_decide_eq_true (by kernel_check_true)

private theorem move51196 : moveTest 51196 = true := by kernel_check_true
private theorem target51196 : target (flat 51196) = 17481 := of_decide_eq_true (by kernel_check_true)

private theorem move51197 : moveTest 51197 = true := by kernel_check_true
private theorem target51197 : target (flat 51197) = 17466 := of_decide_eq_true (by kernel_check_true)

private theorem move51198 : moveTest 51198 = true := by kernel_check_true
private theorem target51198 : target (flat 51198) = 17470 := of_decide_eq_true (by kernel_check_true)

private theorem move51199 : moveTest 51199 = true := by kernel_check_true
private theorem target51199 : target (flat 51199) = 17465 := of_decide_eq_true (by kernel_check_true)

private theorem move51200 : moveTest 51200 = true := by kernel_check_true
private theorem target51200 : target (flat 51200) = 17474 := of_decide_eq_true (by kernel_check_true)

private theorem move51201 : moveTest 51201 = true := by kernel_check_true
private theorem target51201 : target (flat 51201) = 17471 := of_decide_eq_true (by kernel_check_true)

private theorem move51202 : moveTest 51202 = true := by kernel_check_true
private theorem target51202 : target (flat 51202) = 17469 := of_decide_eq_true (by kernel_check_true)

private theorem move51203 : moveTest 51203 = true := by kernel_check_true
private theorem target51203 : target (flat 51203) = 17523 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 51188 ≤ a) (hi : a < 51204) :
    CheckedAddress a := by
  have choice : a = 51188 ∨ a = 51189 ∨ a = 51190 ∨ a = 51191 ∨ a = 51192 ∨ a = 51193 ∨ a = 51194 ∨ a = 51195 ∨ a = 51196 ∨ a = 51197 ∨ a = 51198 ∨ a = 51199 ∨ a = 51200 ∨ a = 51201 ∨ a = 51202 ∨ a = 51203 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51188]
    exact ⟨move51188, price17501⟩
  · unfold CheckedAddress
    rw [target51189]
    exact ⟨move51189, price17486⟩
  · unfold CheckedAddress
    rw [target51190]
    exact ⟨move51190, price17521⟩
  · unfold CheckedAddress
    rw [target51191]
    exact ⟨move51191, price17462⟩
  · unfold CheckedAddress
    rw [target51192]
    exact ⟨move51192, price17461⟩
  · unfold CheckedAddress
    rw [target51193]
    exact ⟨move51193, price17506⟩
  · unfold CheckedAddress
    rw [target51194]
    exact ⟨move51194, price17522⟩
  · unfold CheckedAddress
    rw [target51195]
    exact ⟨move51195, price17493⟩
  · unfold CheckedAddress
    rw [target51196]
    exact ⟨move51196, price17481⟩
  · unfold CheckedAddress
    rw [target51197]
    exact ⟨move51197, price17466⟩
  · unfold CheckedAddress
    rw [target51198]
    exact ⟨move51198, price17470⟩
  · unfold CheckedAddress
    rw [target51199]
    exact ⟨move51199, price17465⟩
  · unfold CheckedAddress
    rw [target51200]
    exact ⟨move51200, price17474⟩
  · unfold CheckedAddress
    rw [target51201]
    exact ⟨move51201, price17471⟩
  · unfold CheckedAddress
    rw [target51202]
    exact ⟨move51202, price17469⟩
  · unfold CheckedAddress
    rw [target51203]
    exact ⟨move51203, price17523⟩

end Levine.RankThreeLowCharts.Chart255
