import Levine.RankThreeLowCharts.Chart1150SharedShards.Input
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109918 : moveTest 109918 = true := by kernel_check_true
private theorem target109918 : target (flat 109918) = 46349 := of_decide_eq_true (by kernel_check_true)

private theorem move109919 : moveTest 109919 = true := by kernel_check_true
private theorem target109919 : target (flat 109919) = 46364 := of_decide_eq_true (by kernel_check_true)

private theorem move109920 : moveTest 109920 = true := by kernel_check_true
private theorem target109920 : target (flat 109920) = 46369 := of_decide_eq_true (by kernel_check_true)

private theorem move109921 : moveTest 109921 = true := by kernel_check_true
private theorem target109921 : target (flat 109921) = 46358 := of_decide_eq_true (by kernel_check_true)

private theorem move109922 : moveTest 109922 = true := by kernel_check_true
private theorem target109922 : target (flat 109922) = 46361 := of_decide_eq_true (by kernel_check_true)

private theorem move109923 : moveTest 109923 = true := by kernel_check_true
private theorem target109923 : target (flat 109923) = 46380 := of_decide_eq_true (by kernel_check_true)

private theorem move109924 : moveTest 109924 = true := by kernel_check_true
private theorem target109924 : target (flat 109924) = 46383 := of_decide_eq_true (by kernel_check_true)

private theorem move109925 : moveTest 109925 = true := by kernel_check_true
private theorem target109925 : target (flat 109925) = 46367 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 109918 ≤ a) (hi : a < 109926) :
    CheckedAddress a := by
  have choice : a = 109918 ∨ a = 109919 ∨ a = 109920 ∨ a = 109921 ∨ a = 109922 ∨ a = 109923 ∨ a = 109924 ∨ a = 109925 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109918]
    exact ⟨move109918, price46349⟩
  · unfold CheckedAddress
    rw [target109919]
    exact ⟨move109919, price46364⟩
  · unfold CheckedAddress
    rw [target109920]
    exact ⟨move109920, price46369⟩
  · unfold CheckedAddress
    rw [target109921]
    exact ⟨move109921, price46358⟩
  · unfold CheckedAddress
    rw [target109922]
    exact ⟨move109922, price46361⟩
  · unfold CheckedAddress
    rw [target109923]
    exact ⟨move109923, price46380⟩
  · unfold CheckedAddress
    rw [target109924]
    exact ⟨move109924, price46383⟩
  · unfold CheckedAddress
    rw [target109925]
    exact ⟨move109925, price46367⟩

end Levine.RankThreeLowCharts.Chart1150
