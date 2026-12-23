import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices015

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51156 : moveTest 51156 = true := by kernel_check_true
private theorem target51156 : target (flat 51156) = 17552 := of_decide_eq_true (by kernel_check_true)

private theorem move51157 : moveTest 51157 = true := by kernel_check_true
private theorem target51157 : target (flat 51157) = 17462 := of_decide_eq_true (by kernel_check_true)

private theorem move51158 : moveTest 51158 = true := by kernel_check_true
private theorem target51158 : target (flat 51158) = 17461 := of_decide_eq_true (by kernel_check_true)

private theorem move51159 : moveTest 51159 = true := by kernel_check_true
private theorem target51159 : target (flat 51159) = 17506 := of_decide_eq_true (by kernel_check_true)

private theorem move51160 : moveTest 51160 = true := by kernel_check_true
private theorem target51160 : target (flat 51160) = 17493 := of_decide_eq_true (by kernel_check_true)

private theorem move51161 : moveTest 51161 = true := by kernel_check_true
private theorem target51161 : target (flat 51161) = 17522 := of_decide_eq_true (by kernel_check_true)

private theorem move51162 : moveTest 51162 = true := by kernel_check_true
private theorem target51162 : target (flat 51162) = 17464 := of_decide_eq_true (by kernel_check_true)

private theorem move51163 : moveTest 51163 = true := by kernel_check_true
private theorem target51163 : target (flat 51163) = 17464 := of_decide_eq_true (by kernel_check_true)

private theorem move51164 : moveTest 51164 = true := by kernel_check_true
private theorem target51164 : target (flat 51164) = 17463 := of_decide_eq_true (by kernel_check_true)

private theorem move51165 : moveTest 51165 = true := by kernel_check_true
private theorem target51165 : target (flat 51165) = 17463 := of_decide_eq_true (by kernel_check_true)

private theorem move51166 : moveTest 51166 = true := by kernel_check_true
private theorem target51166 : target (flat 51166) = 17486 := of_decide_eq_true (by kernel_check_true)

private theorem move51167 : moveTest 51167 = true := by kernel_check_true
private theorem target51167 : target (flat 51167) = 17501 := of_decide_eq_true (by kernel_check_true)

private theorem move51168 : moveTest 51168 = true := by kernel_check_true
private theorem target51168 : target (flat 51168) = 17521 := of_decide_eq_true (by kernel_check_true)

private theorem move51169 : moveTest 51169 = true := by kernel_check_true
private theorem target51169 : target (flat 51169) = 17481 := of_decide_eq_true (by kernel_check_true)

private theorem move51170 : moveTest 51170 = true := by kernel_check_true
private theorem target51170 : target (flat 51170) = 17466 := of_decide_eq_true (by kernel_check_true)

private theorem move51171 : moveTest 51171 = true := by kernel_check_true
private theorem target51171 : target (flat 51171) = 17465 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 51156 ≤ a) (hi : a < 51172) :
    CheckedAddress a := by
  have choice : a = 51156 ∨ a = 51157 ∨ a = 51158 ∨ a = 51159 ∨ a = 51160 ∨ a = 51161 ∨ a = 51162 ∨ a = 51163 ∨ a = 51164 ∨ a = 51165 ∨ a = 51166 ∨ a = 51167 ∨ a = 51168 ∨ a = 51169 ∨ a = 51170 ∨ a = 51171 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51156]
    exact ⟨move51156, price17552⟩
  · unfold CheckedAddress
    rw [target51157]
    exact ⟨move51157, price17462⟩
  · unfold CheckedAddress
    rw [target51158]
    exact ⟨move51158, price17461⟩
  · unfold CheckedAddress
    rw [target51159]
    exact ⟨move51159, price17506⟩
  · unfold CheckedAddress
    rw [target51160]
    exact ⟨move51160, price17493⟩
  · unfold CheckedAddress
    rw [target51161]
    exact ⟨move51161, price17522⟩
  · unfold CheckedAddress
    rw [target51162]
    exact ⟨move51162, price17464⟩
  · unfold CheckedAddress
    rw [target51163]
    exact ⟨move51163, price17464⟩
  · unfold CheckedAddress
    rw [target51164]
    exact ⟨move51164, price17463⟩
  · unfold CheckedAddress
    rw [target51165]
    exact ⟨move51165, price17463⟩
  · unfold CheckedAddress
    rw [target51166]
    exact ⟨move51166, price17486⟩
  · unfold CheckedAddress
    rw [target51167]
    exact ⟨move51167, price17501⟩
  · unfold CheckedAddress
    rw [target51168]
    exact ⟨move51168, price17521⟩
  · unfold CheckedAddress
    rw [target51169]
    exact ⟨move51169, price17481⟩
  · unfold CheckedAddress
    rw [target51170]
    exact ⟨move51170, price17466⟩
  · unfold CheckedAddress
    rw [target51171]
    exact ⟨move51171, price17465⟩

end Levine.RankThreeLowCharts.Chart255
