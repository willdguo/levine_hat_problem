import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106663 : moveTest 106663 = true := by kernel_check_true
private theorem target106663 : target (flat 106663) = 45338 := of_decide_eq_true (by kernel_check_true)

private theorem move106664 : moveTest 106664 = true := by kernel_check_true
private theorem target106664 : target (flat 106664) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106665 : moveTest 106665 = true := by kernel_check_true
private theorem target106665 : target (flat 106665) = 45326 := of_decide_eq_true (by kernel_check_true)

private theorem move106666 : moveTest 106666 = true := by kernel_check_true
private theorem target106666 : target (flat 106666) = 45332 := of_decide_eq_true (by kernel_check_true)

private theorem move106667 : moveTest 106667 = true := by kernel_check_true
private theorem target106667 : target (flat 106667) = 45330 := of_decide_eq_true (by kernel_check_true)

private theorem move106668 : moveTest 106668 = true := by kernel_check_true
private theorem target106668 : target (flat 106668) = 45356 := of_decide_eq_true (by kernel_check_true)

private theorem move106669 : moveTest 106669 = true := by kernel_check_true
private theorem target106669 : target (flat 106669) = 45350 := of_decide_eq_true (by kernel_check_true)

private theorem move106670 : moveTest 106670 = true := by kernel_check_true
private theorem target106670 : target (flat 106670) = 45332 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 106663 ≤ a) (hi : a < 106671) :
    CheckedAddress a := by
  have choice : a = 106663 ∨ a = 106664 ∨ a = 106665 ∨ a = 106666 ∨ a = 106667 ∨ a = 106668 ∨ a = 106669 ∨ a = 106670 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106663]
    exact ⟨move106663, price45338⟩
  · unfold CheckedAddress
    rw [target106664]
    exact ⟨move106664, price45326⟩
  · unfold CheckedAddress
    rw [target106665]
    exact ⟨move106665, price45326⟩
  · unfold CheckedAddress
    rw [target106666]
    exact ⟨move106666, price45332⟩
  · unfold CheckedAddress
    rw [target106667]
    exact ⟨move106667, price45330⟩
  · unfold CheckedAddress
    rw [target106668]
    exact ⟨move106668, price45356⟩
  · unfold CheckedAddress
    rw [target106669]
    exact ⟨move106669, price45350⟩
  · unfold CheckedAddress
    rw [target106670]
    exact ⟨move106670, price45332⟩

end Levine.RankThreeLowCharts.Chart1037
