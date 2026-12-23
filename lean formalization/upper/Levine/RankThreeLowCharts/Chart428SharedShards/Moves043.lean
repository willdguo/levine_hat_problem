import Levine.RankThreeLowCharts.Chart428SharedShards.Input
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart428SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart428
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68339 : moveTest 68339 = true := by kernel_check_true
private theorem target68339 : target (flat 68339) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68340 : moveTest 68340 = true := by kernel_check_true
private theorem target68340 : target (flat 68340) = 24079 := of_decide_eq_true (by kernel_check_true)

private theorem move68341 : moveTest 68341 = true := by kernel_check_true
private theorem target68341 : target (flat 68341) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68342 : moveTest 68342 = true := by kernel_check_true
private theorem target68342 : target (flat 68342) = 24090 := of_decide_eq_true (by kernel_check_true)

private theorem move68343 : moveTest 68343 = true := by kernel_check_true
private theorem target68343 : target (flat 68343) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68344 : moveTest 68344 = true := by kernel_check_true
private theorem target68344 : target (flat 68344) = 24087 := of_decide_eq_true (by kernel_check_true)

private theorem move68345 : moveTest 68345 = true := by kernel_check_true
private theorem target68345 : target (flat 68345) = 24093 := of_decide_eq_true (by kernel_check_true)

private theorem move68346 : moveTest 68346 = true := by kernel_check_true
private theorem target68346 : target (flat 68346) = 24079 := of_decide_eq_true (by kernel_check_true)

theorem moves43 (a : ℕ) (lo : 68339 ≤ a) (hi : a < 68347) :
    CheckedAddress a := by
  have choice : a = 68339 ∨ a = 68340 ∨ a = 68341 ∨ a = 68342 ∨ a = 68343 ∨ a = 68344 ∨ a = 68345 ∨ a = 68346 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68339]
    exact ⟨move68339, price24079⟩
  · unfold CheckedAddress
    rw [target68340]
    exact ⟨move68340, price24079⟩
  · unfold CheckedAddress
    rw [target68341]
    exact ⟨move68341, price24090⟩
  · unfold CheckedAddress
    rw [target68342]
    exact ⟨move68342, price24090⟩
  · unfold CheckedAddress
    rw [target68343]
    exact ⟨move68343, price24087⟩
  · unfold CheckedAddress
    rw [target68344]
    exact ⟨move68344, price24087⟩
  · unfold CheckedAddress
    rw [target68345]
    exact ⟨move68345, price24093⟩
  · unfold CheckedAddress
    rw [target68346]
    exact ⟨move68346, price24079⟩

end Levine.RankThreeLowCharts.Chart428
