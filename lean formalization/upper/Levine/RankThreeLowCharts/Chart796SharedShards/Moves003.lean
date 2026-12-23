import Levine.RankThreeLowCharts.Chart796SharedShards.Input
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart796SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart796
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move97374 : moveTest 97374 = true := by kernel_check_true
private theorem target97374 : target (flat 97374) = 41327 := of_decide_eq_true (by kernel_check_true)

private theorem move97375 : moveTest 97375 = true := by kernel_check_true
private theorem target97375 : target (flat 97375) = 41324 := of_decide_eq_true (by kernel_check_true)

private theorem move97376 : moveTest 97376 = true := by kernel_check_true
private theorem target97376 : target (flat 97376) = 41338 := of_decide_eq_true (by kernel_check_true)

private theorem move97377 : moveTest 97377 = true := by kernel_check_true
private theorem target97377 : target (flat 97377) = 41283 := of_decide_eq_true (by kernel_check_true)

private theorem move97378 : moveTest 97378 = true := by kernel_check_true
private theorem target97378 : target (flat 97378) = 41264 := of_decide_eq_true (by kernel_check_true)

private theorem move97379 : moveTest 97379 = true := by kernel_check_true
private theorem target97379 : target (flat 97379) = 41266 := of_decide_eq_true (by kernel_check_true)

private theorem move97380 : moveTest 97380 = true := by kernel_check_true
private theorem target97380 : target (flat 97380) = 41280 := of_decide_eq_true (by kernel_check_true)

private theorem move97381 : moveTest 97381 = true := by kernel_check_true
private theorem target97381 : target (flat 97381) = 41294 := of_decide_eq_true (by kernel_check_true)

private theorem move97382 : moveTest 97382 = true := by kernel_check_true
private theorem target97382 : target (flat 97382) = 41268 := of_decide_eq_true (by kernel_check_true)

private theorem move97383 : moveTest 97383 = true := by kernel_check_true
private theorem target97383 : target (flat 97383) = 41296 := of_decide_eq_true (by kernel_check_true)

private theorem move97384 : moveTest 97384 = true := by kernel_check_true
private theorem target97384 : target (flat 97384) = 41272 := of_decide_eq_true (by kernel_check_true)

private theorem move97385 : moveTest 97385 = true := by kernel_check_true
private theorem target97385 : target (flat 97385) = 41292 := of_decide_eq_true (by kernel_check_true)

private theorem move97386 : moveTest 97386 = true := by kernel_check_true
private theorem target97386 : target (flat 97386) = 41298 := of_decide_eq_true (by kernel_check_true)

private theorem move97387 : moveTest 97387 = true := by kernel_check_true
private theorem target97387 : target (flat 97387) = 41302 := of_decide_eq_true (by kernel_check_true)

private theorem move97388 : moveTest 97388 = true := by kernel_check_true
private theorem target97388 : target (flat 97388) = 41310 := of_decide_eq_true (by kernel_check_true)

private theorem move97389 : moveTest 97389 = true := by kernel_check_true
private theorem target97389 : target (flat 97389) = 41320 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 97374 ≤ a) (hi : a < 97390) :
    CheckedAddress a := by
  have choice : a = 97374 ∨ a = 97375 ∨ a = 97376 ∨ a = 97377 ∨ a = 97378 ∨ a = 97379 ∨ a = 97380 ∨ a = 97381 ∨ a = 97382 ∨ a = 97383 ∨ a = 97384 ∨ a = 97385 ∨ a = 97386 ∨ a = 97387 ∨ a = 97388 ∨ a = 97389 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target97374]
    exact ⟨move97374, price41327⟩
  · unfold CheckedAddress
    rw [target97375]
    exact ⟨move97375, price41324⟩
  · unfold CheckedAddress
    rw [target97376]
    exact ⟨move97376, price41338⟩
  · unfold CheckedAddress
    rw [target97377]
    exact ⟨move97377, price41283⟩
  · unfold CheckedAddress
    rw [target97378]
    exact ⟨move97378, price41264⟩
  · unfold CheckedAddress
    rw [target97379]
    exact ⟨move97379, price41266⟩
  · unfold CheckedAddress
    rw [target97380]
    exact ⟨move97380, price41280⟩
  · unfold CheckedAddress
    rw [target97381]
    exact ⟨move97381, price41294⟩
  · unfold CheckedAddress
    rw [target97382]
    exact ⟨move97382, price41268⟩
  · unfold CheckedAddress
    rw [target97383]
    exact ⟨move97383, price41296⟩
  · unfold CheckedAddress
    rw [target97384]
    exact ⟨move97384, price41272⟩
  · unfold CheckedAddress
    rw [target97385]
    exact ⟨move97385, price41292⟩
  · unfold CheckedAddress
    rw [target97386]
    exact ⟨move97386, price41298⟩
  · unfold CheckedAddress
    rw [target97387]
    exact ⟨move97387, price41302⟩
  · unfold CheckedAddress
    rw [target97388]
    exact ⟨move97388, price41310⟩
  · unfold CheckedAddress
    rw [target97389]
    exact ⟨move97389, price41320⟩

end Levine.RankThreeLowCharts.Chart796
