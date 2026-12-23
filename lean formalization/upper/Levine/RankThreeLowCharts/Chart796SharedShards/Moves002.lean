import Levine.RankThreeLowCharts.Chart796SharedShards.Input
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart796
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move97358 : moveTest 97358 = true := by kernel_check_true
private theorem target97358 : target (flat 97358) = 41325 := of_decide_eq_true (by kernel_check_true)

private theorem move97359 : moveTest 97359 = true := by kernel_check_true
private theorem target97359 : target (flat 97359) = 41329 := of_decide_eq_true (by kernel_check_true)

private theorem move97360 : moveTest 97360 = true := by kernel_check_true
private theorem target97360 : target (flat 97360) = 41278 := of_decide_eq_true (by kernel_check_true)

private theorem move97361 : moveTest 97361 = true := by kernel_check_true
private theorem target97361 : target (flat 97361) = 41303 := of_decide_eq_true (by kernel_check_true)

private theorem move97362 : moveTest 97362 = true := by kernel_check_true
private theorem target97362 : target (flat 97362) = 41311 := of_decide_eq_true (by kernel_check_true)

private theorem move97363 : moveTest 97363 = true := by kernel_check_true
private theorem target97363 : target (flat 97363) = 41326 := of_decide_eq_true (by kernel_check_true)

private theorem move97364 : moveTest 97364 = true := by kernel_check_true
private theorem target97364 : target (flat 97364) = 41340 := of_decide_eq_true (by kernel_check_true)

private theorem move97365 : moveTest 97365 = true := by kernel_check_true
private theorem target97365 : target (flat 97365) = 41297 := of_decide_eq_true (by kernel_check_true)

private theorem move97366 : moveTest 97366 = true := by kernel_check_true
private theorem target97366 : target (flat 97366) = 41273 := of_decide_eq_true (by kernel_check_true)

private theorem move97367 : moveTest 97367 = true := by kernel_check_true
private theorem target97367 : target (flat 97367) = 41347 := of_decide_eq_true (by kernel_check_true)

private theorem move97368 : moveTest 97368 = true := by kernel_check_true
private theorem target97368 : target (flat 97368) = 41345 := of_decide_eq_true (by kernel_check_true)

private theorem move97369 : moveTest 97369 = true := by kernel_check_true
private theorem target97369 : target (flat 97369) = 41328 := of_decide_eq_true (by kernel_check_true)

private theorem move97370 : moveTest 97370 = true := by kernel_check_true
private theorem target97370 : target (flat 97370) = 41339 := of_decide_eq_true (by kernel_check_true)

private theorem move97371 : moveTest 97371 = true := by kernel_check_true
private theorem target97371 : target (flat 97371) = 41276 := of_decide_eq_true (by kernel_check_true)

private theorem move97372 : moveTest 97372 = true := by kernel_check_true
private theorem target97372 : target (flat 97372) = 41299 := of_decide_eq_true (by kernel_check_true)

private theorem move97373 : moveTest 97373 = true := by kernel_check_true
private theorem target97373 : target (flat 97373) = 41307 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 97358 ≤ a) (hi : a < 97374) :
    CheckedAddress a := by
  have choice : a = 97358 ∨ a = 97359 ∨ a = 97360 ∨ a = 97361 ∨ a = 97362 ∨ a = 97363 ∨ a = 97364 ∨ a = 97365 ∨ a = 97366 ∨ a = 97367 ∨ a = 97368 ∨ a = 97369 ∨ a = 97370 ∨ a = 97371 ∨ a = 97372 ∨ a = 97373 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target97358]
    exact ⟨move97358, price41325⟩
  · unfold CheckedAddress
    rw [target97359]
    exact ⟨move97359, price41329⟩
  · unfold CheckedAddress
    rw [target97360]
    exact ⟨move97360, price41278⟩
  · unfold CheckedAddress
    rw [target97361]
    exact ⟨move97361, price41303⟩
  · unfold CheckedAddress
    rw [target97362]
    exact ⟨move97362, price41311⟩
  · unfold CheckedAddress
    rw [target97363]
    exact ⟨move97363, price41326⟩
  · unfold CheckedAddress
    rw [target97364]
    exact ⟨move97364, price41340⟩
  · unfold CheckedAddress
    rw [target97365]
    exact ⟨move97365, price41297⟩
  · unfold CheckedAddress
    rw [target97366]
    exact ⟨move97366, price41273⟩
  · unfold CheckedAddress
    rw [target97367]
    exact ⟨move97367, price41347⟩
  · unfold CheckedAddress
    rw [target97368]
    exact ⟨move97368, price41345⟩
  · unfold CheckedAddress
    rw [target97369]
    exact ⟨move97369, price41328⟩
  · unfold CheckedAddress
    rw [target97370]
    exact ⟨move97370, price41339⟩
  · unfold CheckedAddress
    rw [target97371]
    exact ⟨move97371, price41276⟩
  · unfold CheckedAddress
    rw [target97372]
    exact ⟨move97372, price41299⟩
  · unfold CheckedAddress
    rw [target97373]
    exact ⟨move97373, price41307⟩

end Levine.RankThreeLowCharts.Chart796
