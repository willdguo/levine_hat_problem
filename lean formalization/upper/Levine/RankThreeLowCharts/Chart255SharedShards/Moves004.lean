import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51140 : moveTest 51140 = true := by kernel_check_true
private theorem target51140 : target (flat 51140) = 17518 := of_decide_eq_true (by kernel_check_true)

private theorem move51141 : moveTest 51141 = true := by kernel_check_true
private theorem target51141 : target (flat 51141) = 17510 := of_decide_eq_true (by kernel_check_true)

private theorem move51142 : moveTest 51142 = true := by kernel_check_true
private theorem target51142 : target (flat 51142) = 17545 := of_decide_eq_true (by kernel_check_true)

private theorem move51143 : moveTest 51143 = true := by kernel_check_true
private theorem target51143 : target (flat 51143) = 17536 := of_decide_eq_true (by kernel_check_true)

private theorem move51144 : moveTest 51144 = true := by kernel_check_true
private theorem target51144 : target (flat 51144) = 17553 := of_decide_eq_true (by kernel_check_true)

private theorem move51145 : moveTest 51145 = true := by kernel_check_true
private theorem target51145 : target (flat 51145) = 17557 := of_decide_eq_true (by kernel_check_true)

private theorem move51146 : moveTest 51146 = true := by kernel_check_true
private theorem target51146 : target (flat 51146) = 17479 := of_decide_eq_true (by kernel_check_true)

private theorem move51147 : moveTest 51147 = true := by kernel_check_true
private theorem target51147 : target (flat 51147) = 17517 := of_decide_eq_true (by kernel_check_true)

private theorem move51148 : moveTest 51148 = true := by kernel_check_true
private theorem target51148 : target (flat 51148) = 17497 := of_decide_eq_true (by kernel_check_true)

private theorem move51149 : moveTest 51149 = true := by kernel_check_true
private theorem target51149 : target (flat 51149) = 17480 := of_decide_eq_true (by kernel_check_true)

private theorem move51150 : moveTest 51150 = true := by kernel_check_true
private theorem target51150 : target (flat 51150) = 17476 := of_decide_eq_true (by kernel_check_true)

private theorem move51151 : moveTest 51151 = true := by kernel_check_true
private theorem target51151 : target (flat 51151) = 17520 := of_decide_eq_true (by kernel_check_true)

private theorem move51152 : moveTest 51152 = true := by kernel_check_true
private theorem target51152 : target (flat 51152) = 17546 := of_decide_eq_true (by kernel_check_true)

private theorem move51153 : moveTest 51153 = true := by kernel_check_true
private theorem target51153 : target (flat 51153) = 17559 := of_decide_eq_true (by kernel_check_true)

private theorem move51154 : moveTest 51154 = true := by kernel_check_true
private theorem target51154 : target (flat 51154) = 17532 := of_decide_eq_true (by kernel_check_true)

private theorem move51155 : moveTest 51155 = true := by kernel_check_true
private theorem target51155 : target (flat 51155) = 17551 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 51140 ≤ a) (hi : a < 51156) :
    CheckedAddress a := by
  have choice : a = 51140 ∨ a = 51141 ∨ a = 51142 ∨ a = 51143 ∨ a = 51144 ∨ a = 51145 ∨ a = 51146 ∨ a = 51147 ∨ a = 51148 ∨ a = 51149 ∨ a = 51150 ∨ a = 51151 ∨ a = 51152 ∨ a = 51153 ∨ a = 51154 ∨ a = 51155 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51140]
    exact ⟨move51140, price17518⟩
  · unfold CheckedAddress
    rw [target51141]
    exact ⟨move51141, price17510⟩
  · unfold CheckedAddress
    rw [target51142]
    exact ⟨move51142, price17545⟩
  · unfold CheckedAddress
    rw [target51143]
    exact ⟨move51143, price17536⟩
  · unfold CheckedAddress
    rw [target51144]
    exact ⟨move51144, price17553⟩
  · unfold CheckedAddress
    rw [target51145]
    exact ⟨move51145, price17557⟩
  · unfold CheckedAddress
    rw [target51146]
    exact ⟨move51146, price17479⟩
  · unfold CheckedAddress
    rw [target51147]
    exact ⟨move51147, price17517⟩
  · unfold CheckedAddress
    rw [target51148]
    exact ⟨move51148, price17497⟩
  · unfold CheckedAddress
    rw [target51149]
    exact ⟨move51149, price17480⟩
  · unfold CheckedAddress
    rw [target51150]
    exact ⟨move51150, price17476⟩
  · unfold CheckedAddress
    rw [target51151]
    exact ⟨move51151, price17520⟩
  · unfold CheckedAddress
    rw [target51152]
    exact ⟨move51152, price17546⟩
  · unfold CheckedAddress
    rw [target51153]
    exact ⟨move51153, price17559⟩
  · unfold CheckedAddress
    rw [target51154]
    exact ⟨move51154, price17532⟩
  · unfold CheckedAddress
    rw [target51155]
    exact ⟨move51155, price17551⟩

end Levine.RankThreeLowCharts.Chart255
