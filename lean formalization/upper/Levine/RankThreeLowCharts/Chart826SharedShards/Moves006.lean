import Levine.RankThreeLowCharts.Chart826SharedShards.Input
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart826SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart826
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move98514 : moveTest 98514 = true := by kernel_check_true
private theorem target98514 : target (flat 98514) = 41954 := of_decide_eq_true (by kernel_check_true)

private theorem move98515 : moveTest 98515 = true := by kernel_check_true
private theorem target98515 : target (flat 98515) = 41955 := of_decide_eq_true (by kernel_check_true)

private theorem move98516 : moveTest 98516 = true := by kernel_check_true
private theorem target98516 : target (flat 98516) = 41922 := of_decide_eq_true (by kernel_check_true)

private theorem move98517 : moveTest 98517 = true := by kernel_check_true
private theorem target98517 : target (flat 98517) = 41923 := of_decide_eq_true (by kernel_check_true)

private theorem move98518 : moveTest 98518 = true := by kernel_check_true
private theorem target98518 : target (flat 98518) = 41930 := of_decide_eq_true (by kernel_check_true)

private theorem move98519 : moveTest 98519 = true := by kernel_check_true
private theorem target98519 : target (flat 98519) = 41931 := of_decide_eq_true (by kernel_check_true)

private theorem move98520 : moveTest 98520 = true := by kernel_check_true
private theorem target98520 : target (flat 98520) = 41949 := of_decide_eq_true (by kernel_check_true)

private theorem move98521 : moveTest 98521 = true := by kernel_check_true
private theorem target98521 : target (flat 98521) = 41950 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 98514 ≤ a) (hi : a < 98522) :
    CheckedAddress a := by
  have choice : a = 98514 ∨ a = 98515 ∨ a = 98516 ∨ a = 98517 ∨ a = 98518 ∨ a = 98519 ∨ a = 98520 ∨ a = 98521 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target98514]
    exact ⟨move98514, price41954⟩
  · unfold CheckedAddress
    rw [target98515]
    exact ⟨move98515, price41955⟩
  · unfold CheckedAddress
    rw [target98516]
    exact ⟨move98516, price41922⟩
  · unfold CheckedAddress
    rw [target98517]
    exact ⟨move98517, price41923⟩
  · unfold CheckedAddress
    rw [target98518]
    exact ⟨move98518, price41930⟩
  · unfold CheckedAddress
    rw [target98519]
    exact ⟨move98519, price41931⟩
  · unfold CheckedAddress
    rw [target98520]
    exact ⟨move98520, price41949⟩
  · unfold CheckedAddress
    rw [target98521]
    exact ⟨move98521, price41950⟩

end Levine.RankThreeLowCharts.Chart826
