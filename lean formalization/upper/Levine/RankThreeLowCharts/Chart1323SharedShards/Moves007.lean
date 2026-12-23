import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113442 : moveTest 113442 = true := by kernel_check_true
private theorem target113442 : target (flat 113442) = 49223 := of_decide_eq_true (by kernel_check_true)

private theorem move113443 : moveTest 113443 = true := by kernel_check_true
private theorem target113443 : target (flat 113443) = 49198 := of_decide_eq_true (by kernel_check_true)

private theorem move113444 : moveTest 113444 = true := by kernel_check_true
private theorem target113444 : target (flat 113444) = 49225 := of_decide_eq_true (by kernel_check_true)

private theorem move113445 : moveTest 113445 = true := by kernel_check_true
private theorem target113445 : target (flat 113445) = 49224 := of_decide_eq_true (by kernel_check_true)

private theorem move113446 : moveTest 113446 = true := by kernel_check_true
private theorem target113446 : target (flat 113446) = 49188 := of_decide_eq_true (by kernel_check_true)

private theorem move113447 : moveTest 113447 = true := by kernel_check_true
private theorem target113447 : target (flat 113447) = 49219 := of_decide_eq_true (by kernel_check_true)

private theorem move113448 : moveTest 113448 = true := by kernel_check_true
private theorem target113448 : target (flat 113448) = 49209 := of_decide_eq_true (by kernel_check_true)

private theorem move113449 : moveTest 113449 = true := by kernel_check_true
private theorem target113449 : target (flat 113449) = 49192 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 113442 ≤ a) (hi : a < 113450) :
    CheckedAddress a := by
  have choice : a = 113442 ∨ a = 113443 ∨ a = 113444 ∨ a = 113445 ∨ a = 113446 ∨ a = 113447 ∨ a = 113448 ∨ a = 113449 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113442]
    exact ⟨move113442, price49223⟩
  · unfold CheckedAddress
    rw [target113443]
    exact ⟨move113443, price49198⟩
  · unfold CheckedAddress
    rw [target113444]
    exact ⟨move113444, price49225⟩
  · unfold CheckedAddress
    rw [target113445]
    exact ⟨move113445, price49224⟩
  · unfold CheckedAddress
    rw [target113446]
    exact ⟨move113446, price49188⟩
  · unfold CheckedAddress
    rw [target113447]
    exact ⟨move113447, price49219⟩
  · unfold CheckedAddress
    rw [target113448]
    exact ⟨move113448, price49209⟩
  · unfold CheckedAddress
    rw [target113449]
    exact ⟨move113449, price49192⟩

end Levine.RankThreeLowCharts.Chart1323
