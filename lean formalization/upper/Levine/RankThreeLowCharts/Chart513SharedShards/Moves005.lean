import Levine.RankThreeLowCharts.Chart513SharedShards.Input
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart513SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80520 : moveTest 80520 = true := by kernel_check_true
private theorem target80520 : target (flat 80520) = 30833 := of_decide_eq_true (by kernel_check_true)

private theorem move80521 : moveTest 80521 = true := by kernel_check_true
private theorem target80521 : target (flat 80521) = 30827 := of_decide_eq_true (by kernel_check_true)

private theorem move80522 : moveTest 80522 = true := by kernel_check_true
private theorem target80522 : target (flat 80522) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80523 : moveTest 80523 = true := by kernel_check_true
private theorem target80523 : target (flat 80523) = 30829 := of_decide_eq_true (by kernel_check_true)

private theorem move80524 : moveTest 80524 = true := by kernel_check_true
private theorem target80524 : target (flat 80524) = 30819 := of_decide_eq_true (by kernel_check_true)

private theorem move80525 : moveTest 80525 = true := by kernel_check_true
private theorem target80525 : target (flat 80525) = 30822 := of_decide_eq_true (by kernel_check_true)

private theorem move80526 : moveTest 80526 = true := by kernel_check_true
private theorem target80526 : target (flat 80526) = 30823 := of_decide_eq_true (by kernel_check_true)

private theorem move80527 : moveTest 80527 = true := by kernel_check_true
private theorem target80527 : target (flat 80527) = 30829 := of_decide_eq_true (by kernel_check_true)


theorem moves5 (a : ℕ) (lo : 80520 ≤ a) (hi : a < 80528) :
    CheckedAddress a := by
  have choice : a = 80520 ∨ a = 80521 ∨ a = 80522 ∨ a = 80523 ∨ a = 80524 ∨ a = 80525 ∨ a = 80526 ∨ a = 80527 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80520]
    exact ⟨move80520, price30833⟩
  · unfold CheckedAddress
    rw [target80521]
    exact ⟨move80521, price30827⟩
  · unfold CheckedAddress
    rw [target80522]
    exact ⟨move80522, price30823⟩
  · unfold CheckedAddress
    rw [target80523]
    exact ⟨move80523, price30829⟩
  · unfold CheckedAddress
    rw [target80524]
    exact ⟨move80524, price30819⟩
  · unfold CheckedAddress
    rw [target80525]
    exact ⟨move80525, price30822⟩
  · unfold CheckedAddress
    rw [target80526]
    exact ⟨move80526, price30823⟩
  · unfold CheckedAddress
    rw [target80527]
    exact ⟨move80527, price30829⟩

end Levine.RankThreeLowCharts.Chart513
