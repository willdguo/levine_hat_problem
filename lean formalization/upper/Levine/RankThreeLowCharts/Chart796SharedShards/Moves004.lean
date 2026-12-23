import Levine.RankThreeLowCharts.Chart796SharedShards.Input
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart796
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move97390 : moveTest 97390 = true := by kernel_check_true
private theorem target97390 : target (flat 97390) = 41290 := of_decide_eq_true (by kernel_check_true)

private theorem move97391 : moveTest 97391 = true := by kernel_check_true
private theorem target97391 : target (flat 97391) = 41322 := of_decide_eq_true (by kernel_check_true)

private theorem move97392 : moveTest 97392 = true := by kernel_check_true
private theorem target97392 : target (flat 97392) = 41314 := of_decide_eq_true (by kernel_check_true)

private theorem move97393 : moveTest 97393 = true := by kernel_check_true
private theorem target97393 : target (flat 97393) = 41306 := of_decide_eq_true (by kernel_check_true)

private theorem move97394 : moveTest 97394 = true := by kernel_check_true
private theorem target97394 : target (flat 97394) = 41336 := of_decide_eq_true (by kernel_check_true)

private theorem move97395 : moveTest 97395 = true := by kernel_check_true
private theorem target97395 : target (flat 97395) = 41334 := of_decide_eq_true (by kernel_check_true)

private theorem move97396 : moveTest 97396 = true := by kernel_check_true
private theorem target97396 : target (flat 97396) = 41346 := of_decide_eq_true (by kernel_check_true)

private theorem move97397 : moveTest 97397 = true := by kernel_check_true
private theorem target97397 : target (flat 97397) = 41344 := of_decide_eq_true (by kernel_check_true)

private theorem move97398 : moveTest 97398 = true := by kernel_check_true
private theorem target97398 : target (flat 97398) = 41282 := of_decide_eq_true (by kernel_check_true)

private theorem move97399 : moveTest 97399 = true := by kernel_check_true
private theorem target97399 : target (flat 97399) = 41265 := of_decide_eq_true (by kernel_check_true)

private theorem move97400 : moveTest 97400 = true := by kernel_check_true
private theorem target97400 : target (flat 97400) = 41293 := of_decide_eq_true (by kernel_check_true)

private theorem move97401 : moveTest 97401 = true := by kernel_check_true
private theorem target97401 : target (flat 97401) = 41291 := of_decide_eq_true (by kernel_check_true)

private theorem move97402 : moveTest 97402 = true := by kernel_check_true
private theorem target97402 : target (flat 97402) = 41277 := of_decide_eq_true (by kernel_check_true)

private theorem move97403 : moveTest 97403 = true := by kernel_check_true
private theorem target97403 : target (flat 97403) = 41279 := of_decide_eq_true (by kernel_check_true)

private theorem move97404 : moveTest 97404 = true := by kernel_check_true
private theorem target97404 : target (flat 97404) = 41281 := of_decide_eq_true (by kernel_check_true)

private theorem move97405 : moveTest 97405 = true := by kernel_check_true
private theorem target97405 : target (flat 97405) = 41315 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 97390 ≤ a) (hi : a < 97406) :
    CheckedAddress a := by
  have choice : a = 97390 ∨ a = 97391 ∨ a = 97392 ∨ a = 97393 ∨ a = 97394 ∨ a = 97395 ∨ a = 97396 ∨ a = 97397 ∨ a = 97398 ∨ a = 97399 ∨ a = 97400 ∨ a = 97401 ∨ a = 97402 ∨ a = 97403 ∨ a = 97404 ∨ a = 97405 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target97390]
    exact ⟨move97390, price41290⟩
  · unfold CheckedAddress
    rw [target97391]
    exact ⟨move97391, price41322⟩
  · unfold CheckedAddress
    rw [target97392]
    exact ⟨move97392, price41314⟩
  · unfold CheckedAddress
    rw [target97393]
    exact ⟨move97393, price41306⟩
  · unfold CheckedAddress
    rw [target97394]
    exact ⟨move97394, price41336⟩
  · unfold CheckedAddress
    rw [target97395]
    exact ⟨move97395, price41334⟩
  · unfold CheckedAddress
    rw [target97396]
    exact ⟨move97396, price41346⟩
  · unfold CheckedAddress
    rw [target97397]
    exact ⟨move97397, price41344⟩
  · unfold CheckedAddress
    rw [target97398]
    exact ⟨move97398, price41282⟩
  · unfold CheckedAddress
    rw [target97399]
    exact ⟨move97399, price41265⟩
  · unfold CheckedAddress
    rw [target97400]
    exact ⟨move97400, price41293⟩
  · unfold CheckedAddress
    rw [target97401]
    exact ⟨move97401, price41291⟩
  · unfold CheckedAddress
    rw [target97402]
    exact ⟨move97402, price41277⟩
  · unfold CheckedAddress
    rw [target97403]
    exact ⟨move97403, price41279⟩
  · unfold CheckedAddress
    rw [target97404]
    exact ⟨move97404, price41281⟩
  · unfold CheckedAddress
    rw [target97405]
    exact ⟨move97405, price41315⟩

end Levine.RankThreeLowCharts.Chart796
