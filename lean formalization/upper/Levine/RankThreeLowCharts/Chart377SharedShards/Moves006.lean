import Levine.RankThreeLowCharts.Chart377SharedShards.Input
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart377SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart377
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move66270 : moveTest 66270 = true := by kernel_check_true
private theorem target66270 : target (flat 66270) = 23196 := of_decide_eq_true (by kernel_check_true)

private theorem move66271 : moveTest 66271 = true := by kernel_check_true
private theorem target66271 : target (flat 66271) = 23218 := of_decide_eq_true (by kernel_check_true)

private theorem move66272 : moveTest 66272 = true := by kernel_check_true
private theorem target66272 : target (flat 66272) = 23180 := of_decide_eq_true (by kernel_check_true)

private theorem move66273 : moveTest 66273 = true := by kernel_check_true
private theorem target66273 : target (flat 66273) = 23140 := of_decide_eq_true (by kernel_check_true)

private theorem move66274 : moveTest 66274 = true := by kernel_check_true
private theorem target66274 : target (flat 66274) = 23230 := of_decide_eq_true (by kernel_check_true)

private theorem move66275 : moveTest 66275 = true := by kernel_check_true
private theorem target66275 : target (flat 66275) = 23167 := of_decide_eq_true (by kernel_check_true)

private theorem move66276 : moveTest 66276 = true := by kernel_check_true
private theorem target66276 : target (flat 66276) = 23195 := of_decide_eq_true (by kernel_check_true)

private theorem move66277 : moveTest 66277 = true := by kernel_check_true
private theorem target66277 : target (flat 66277) = 23217 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 66270 ≤ a) (hi : a < 66278) :
    CheckedAddress a := by
  have choice : a = 66270 ∨ a = 66271 ∨ a = 66272 ∨ a = 66273 ∨ a = 66274 ∨ a = 66275 ∨ a = 66276 ∨ a = 66277 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target66270]
    exact ⟨move66270, price23196⟩
  · unfold CheckedAddress
    rw [target66271]
    exact ⟨move66271, price23218⟩
  · unfold CheckedAddress
    rw [target66272]
    exact ⟨move66272, price23180⟩
  · unfold CheckedAddress
    rw [target66273]
    exact ⟨move66273, price23140⟩
  · unfold CheckedAddress
    rw [target66274]
    exact ⟨move66274, price23230⟩
  · unfold CheckedAddress
    rw [target66275]
    exact ⟨move66275, price23167⟩
  · unfold CheckedAddress
    rw [target66276]
    exact ⟨move66276, price23195⟩
  · unfold CheckedAddress
    rw [target66277]
    exact ⟨move66277, price23217⟩

end Levine.RankThreeLowCharts.Chart377
