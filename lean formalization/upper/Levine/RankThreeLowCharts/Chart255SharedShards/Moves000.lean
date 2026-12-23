import Levine.RankThreeLowCharts.Chart255SharedShards.Input
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart255SharedShards.Prices013

namespace Levine.RankThreeLowCharts.Chart255
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move51076 : moveTest 51076 = true := by kernel_check_true
private theorem target51076 : target (flat 51076) = 17477 := of_decide_eq_true (by kernel_check_true)

private theorem move51077 : moveTest 51077 = true := by kernel_check_true
private theorem target51077 : target (flat 51077) = 17512 := of_decide_eq_true (by kernel_check_true)

private theorem move51078 : moveTest 51078 = true := by kernel_check_true
private theorem target51078 : target (flat 51078) = 17472 := of_decide_eq_true (by kernel_check_true)

private theorem move51079 : moveTest 51079 = true := by kernel_check_true
private theorem target51079 : target (flat 51079) = 17504 := of_decide_eq_true (by kernel_check_true)

private theorem move51080 : moveTest 51080 = true := by kernel_check_true
private theorem target51080 : target (flat 51080) = 17499 := of_decide_eq_true (by kernel_check_true)

private theorem move51081 : moveTest 51081 = true := by kernel_check_true
private theorem target51081 : target (flat 51081) = 17484 := of_decide_eq_true (by kernel_check_true)

private theorem move51082 : moveTest 51082 = true := by kernel_check_true
private theorem target51082 : target (flat 51082) = 17538 := of_decide_eq_true (by kernel_check_true)

private theorem move51083 : moveTest 51083 = true := by kernel_check_true
private theorem target51083 : target (flat 51083) = 17534 := of_decide_eq_true (by kernel_check_true)

private theorem move51084 : moveTest 51084 = true := by kernel_check_true
private theorem target51084 : target (flat 51084) = 17489 := of_decide_eq_true (by kernel_check_true)

private theorem move51085 : moveTest 51085 = true := by kernel_check_true
private theorem target51085 : target (flat 51085) = 17511 := of_decide_eq_true (by kernel_check_true)

private theorem move51086 : moveTest 51086 = true := by kernel_check_true
private theorem target51086 : target (flat 51086) = 17503 := of_decide_eq_true (by kernel_check_true)

private theorem move51087 : moveTest 51087 = true := by kernel_check_true
private theorem target51087 : target (flat 51087) = 17508 := of_decide_eq_true (by kernel_check_true)

private theorem move51088 : moveTest 51088 = true := by kernel_check_true
private theorem target51088 : target (flat 51088) = 17487 := of_decide_eq_true (by kernel_check_true)

private theorem move51089 : moveTest 51089 = true := by kernel_check_true
private theorem target51089 : target (flat 51089) = 17537 := of_decide_eq_true (by kernel_check_true)

private theorem move51090 : moveTest 51090 = true := by kernel_check_true
private theorem target51090 : target (flat 51090) = 17540 := of_decide_eq_true (by kernel_check_true)

private theorem move51091 : moveTest 51091 = true := by kernel_check_true
private theorem target51091 : target (flat 51091) = 17478 := of_decide_eq_true (by kernel_check_true)

theorem moves0 (a : ℕ) (lo : 51076 ≤ a) (hi : a < 51092) :
    CheckedAddress a := by
  have choice : a = 51076 ∨ a = 51077 ∨ a = 51078 ∨ a = 51079 ∨ a = 51080 ∨ a = 51081 ∨ a = 51082 ∨ a = 51083 ∨ a = 51084 ∨ a = 51085 ∨ a = 51086 ∨ a = 51087 ∨ a = 51088 ∨ a = 51089 ∨ a = 51090 ∨ a = 51091 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target51076]
    exact ⟨move51076, price17477⟩
  · unfold CheckedAddress
    rw [target51077]
    exact ⟨move51077, price17512⟩
  · unfold CheckedAddress
    rw [target51078]
    exact ⟨move51078, price17472⟩
  · unfold CheckedAddress
    rw [target51079]
    exact ⟨move51079, price17504⟩
  · unfold CheckedAddress
    rw [target51080]
    exact ⟨move51080, price17499⟩
  · unfold CheckedAddress
    rw [target51081]
    exact ⟨move51081, price17484⟩
  · unfold CheckedAddress
    rw [target51082]
    exact ⟨move51082, price17538⟩
  · unfold CheckedAddress
    rw [target51083]
    exact ⟨move51083, price17534⟩
  · unfold CheckedAddress
    rw [target51084]
    exact ⟨move51084, price17489⟩
  · unfold CheckedAddress
    rw [target51085]
    exact ⟨move51085, price17511⟩
  · unfold CheckedAddress
    rw [target51086]
    exact ⟨move51086, price17503⟩
  · unfold CheckedAddress
    rw [target51087]
    exact ⟨move51087, price17508⟩
  · unfold CheckedAddress
    rw [target51088]
    exact ⟨move51088, price17487⟩
  · unfold CheckedAddress
    rw [target51089]
    exact ⟨move51089, price17537⟩
  · unfold CheckedAddress
    rw [target51090]
    exact ⟨move51090, price17540⟩
  · unfold CheckedAddress
    rw [target51091]
    exact ⟨move51091, price17478⟩

end Levine.RankThreeLowCharts.Chart255
