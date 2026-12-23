import Levine.RankThreeLowCharts.Chart1194SharedShards.Input
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices023
import Levine.RankThreeLowCharts.Chart1194SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart1194
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move110484 : moveTest 110484 = true := by kernel_check_true
private theorem target110484 : target (flat 110484) = 46733 := of_decide_eq_true (by kernel_check_true)

private theorem move110485 : moveTest 110485 = true := by kernel_check_true
private theorem target110485 : target (flat 110485) = 46737 := of_decide_eq_true (by kernel_check_true)

private theorem move110486 : moveTest 110486 = true := by kernel_check_true
private theorem target110486 : target (flat 110486) = 46726 := of_decide_eq_true (by kernel_check_true)

private theorem move110487 : moveTest 110487 = true := by kernel_check_true
private theorem target110487 : target (flat 110487) = 46773 := of_decide_eq_true (by kernel_check_true)

private theorem move110488 : moveTest 110488 = true := by kernel_check_true
private theorem target110488 : target (flat 110488) = 46768 := of_decide_eq_true (by kernel_check_true)

private theorem move110489 : moveTest 110489 = true := by kernel_check_true
private theorem target110489 : target (flat 110489) = 46746 := of_decide_eq_true (by kernel_check_true)

private theorem move110490 : moveTest 110490 = true := by kernel_check_true
private theorem target110490 : target (flat 110490) = 46767 := of_decide_eq_true (by kernel_check_true)

private theorem move110491 : moveTest 110491 = true := by kernel_check_true
private theorem target110491 : target (flat 110491) = 46745 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 110484 ≤ a) (hi : a < 110492) :
    CheckedAddress a := by
  have choice : a = 110484 ∨ a = 110485 ∨ a = 110486 ∨ a = 110487 ∨ a = 110488 ∨ a = 110489 ∨ a = 110490 ∨ a = 110491 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target110484]
    exact ⟨move110484, price46733⟩
  · unfold CheckedAddress
    rw [target110485]
    exact ⟨move110485, price46737⟩
  · unfold CheckedAddress
    rw [target110486]
    exact ⟨move110486, price46726⟩
  · unfold CheckedAddress
    rw [target110487]
    exact ⟨move110487, price46773⟩
  · unfold CheckedAddress
    rw [target110488]
    exact ⟨move110488, price46768⟩
  · unfold CheckedAddress
    rw [target110489]
    exact ⟨move110489, price46746⟩
  · unfold CheckedAddress
    rw [target110490]
    exact ⟨move110490, price46767⟩
  · unfold CheckedAddress
    rw [target110491]
    exact ⟨move110491, price46745⟩

end Levine.RankThreeLowCharts.Chart1194
