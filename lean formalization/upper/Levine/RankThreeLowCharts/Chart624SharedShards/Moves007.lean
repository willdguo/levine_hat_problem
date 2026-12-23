import Levine.RankThreeLowCharts.Chart624SharedShards.Input
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart624SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart624
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move87089 : moveTest 87089 = true := by kernel_check_true
private theorem target87089 : target (flat 87089) = 35418 := of_decide_eq_true (by kernel_check_true)

private theorem move87090 : moveTest 87090 = true := by kernel_check_true
private theorem target87090 : target (flat 87090) = 35360 := of_decide_eq_true (by kernel_check_true)

private theorem move87091 : moveTest 87091 = true := by kernel_check_true
private theorem target87091 : target (flat 87091) = 35385 := of_decide_eq_true (by kernel_check_true)

private theorem move87092 : moveTest 87092 = true := by kernel_check_true
private theorem target87092 : target (flat 87092) = 35375 := of_decide_eq_true (by kernel_check_true)

private theorem move87093 : moveTest 87093 = true := by kernel_check_true
private theorem target87093 : target (flat 87093) = 35371 := of_decide_eq_true (by kernel_check_true)

private theorem move87094 : moveTest 87094 = true := by kernel_check_true
private theorem target87094 : target (flat 87094) = 35408 := of_decide_eq_true (by kernel_check_true)

private theorem move87095 : moveTest 87095 = true := by kernel_check_true
private theorem target87095 : target (flat 87095) = 35402 := of_decide_eq_true (by kernel_check_true)

private theorem move87096 : moveTest 87096 = true := by kernel_check_true
private theorem target87096 : target (flat 87096) = 35351 := of_decide_eq_true (by kernel_check_true)

private theorem move87097 : moveTest 87097 = true := by kernel_check_true
private theorem target87097 : target (flat 87097) = 35348 := of_decide_eq_true (by kernel_check_true)

private theorem move87098 : moveTest 87098 = true := by kernel_check_true
private theorem target87098 : target (flat 87098) = 35382 := of_decide_eq_true (by kernel_check_true)

private theorem move87099 : moveTest 87099 = true := by kernel_check_true
private theorem target87099 : target (flat 87099) = 35368 := of_decide_eq_true (by kernel_check_true)

private theorem move87100 : moveTest 87100 = true := by kernel_check_true
private theorem target87100 : target (flat 87100) = 35410 := of_decide_eq_true (by kernel_check_true)

private theorem move87101 : moveTest 87101 = true := by kernel_check_true
private theorem target87101 : target (flat 87101) = 35403 := of_decide_eq_true (by kernel_check_true)

private theorem move87102 : moveTest 87102 = true := by kernel_check_true
private theorem target87102 : target (flat 87102) = 35369 := of_decide_eq_true (by kernel_check_true)

private theorem move87103 : moveTest 87103 = true := by kernel_check_true
private theorem target87103 : target (flat 87103) = 35415 := of_decide_eq_true (by kernel_check_true)

private theorem move87104 : moveTest 87104 = true := by kernel_check_true
private theorem target87104 : target (flat 87104) = 35412 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 87089 ≤ a) (hi : a < 87105) :
    CheckedAddress a := by
  have choice : a = 87089 ∨ a = 87090 ∨ a = 87091 ∨ a = 87092 ∨ a = 87093 ∨ a = 87094 ∨ a = 87095 ∨ a = 87096 ∨ a = 87097 ∨ a = 87098 ∨ a = 87099 ∨ a = 87100 ∨ a = 87101 ∨ a = 87102 ∨ a = 87103 ∨ a = 87104 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target87089]
    exact ⟨move87089, price35418⟩
  · unfold CheckedAddress
    rw [target87090]
    exact ⟨move87090, price35360⟩
  · unfold CheckedAddress
    rw [target87091]
    exact ⟨move87091, price35385⟩
  · unfold CheckedAddress
    rw [target87092]
    exact ⟨move87092, price35375⟩
  · unfold CheckedAddress
    rw [target87093]
    exact ⟨move87093, price35371⟩
  · unfold CheckedAddress
    rw [target87094]
    exact ⟨move87094, price35408⟩
  · unfold CheckedAddress
    rw [target87095]
    exact ⟨move87095, price35402⟩
  · unfold CheckedAddress
    rw [target87096]
    exact ⟨move87096, price35351⟩
  · unfold CheckedAddress
    rw [target87097]
    exact ⟨move87097, price35348⟩
  · unfold CheckedAddress
    rw [target87098]
    exact ⟨move87098, price35382⟩
  · unfold CheckedAddress
    rw [target87099]
    exact ⟨move87099, price35368⟩
  · unfold CheckedAddress
    rw [target87100]
    exact ⟨move87100, price35410⟩
  · unfold CheckedAddress
    rw [target87101]
    exact ⟨move87101, price35403⟩
  · unfold CheckedAddress
    rw [target87102]
    exact ⟨move87102, price35369⟩
  · unfold CheckedAddress
    rw [target87103]
    exact ⟨move87103, price35415⟩
  · unfold CheckedAddress
    rw [target87104]
    exact ⟨move87104, price35412⟩

end Levine.RankThreeLowCharts.Chart624
