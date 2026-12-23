import Levine.RankThreeLowCharts.Chart1323SharedShards.Input
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1323SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart1323
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113394 : moveTest 113394 = true := by kernel_check_true
private theorem target113394 : target (flat 113394) = 49204 := of_decide_eq_true (by kernel_check_true)

private theorem move113395 : moveTest 113395 = true := by kernel_check_true
private theorem target113395 : target (flat 113395) = 49203 := of_decide_eq_true (by kernel_check_true)

private theorem move113396 : moveTest 113396 = true := by kernel_check_true
private theorem target113396 : target (flat 113396) = 49218 := of_decide_eq_true (by kernel_check_true)

private theorem move113397 : moveTest 113397 = true := by kernel_check_true
private theorem target113397 : target (flat 113397) = 49214 := of_decide_eq_true (by kernel_check_true)

private theorem move113398 : moveTest 113398 = true := by kernel_check_true
private theorem target113398 : target (flat 113398) = 49199 := of_decide_eq_true (by kernel_check_true)

private theorem move113399 : moveTest 113399 = true := by kernel_check_true
private theorem target113399 : target (flat 113399) = 49187 := of_decide_eq_true (by kernel_check_true)

private theorem move113400 : moveTest 113400 = true := by kernel_check_true
private theorem target113400 : target (flat 113400) = 49200 := of_decide_eq_true (by kernel_check_true)

private theorem move113401 : moveTest 113401 = true := by kernel_check_true
private theorem target113401 : target (flat 113401) = 49199 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 113394 ≤ a) (hi : a < 113402) :
    CheckedAddress a := by
  have choice : a = 113394 ∨ a = 113395 ∨ a = 113396 ∨ a = 113397 ∨ a = 113398 ∨ a = 113399 ∨ a = 113400 ∨ a = 113401 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113394]
    exact ⟨move113394, price49204⟩
  · unfold CheckedAddress
    rw [target113395]
    exact ⟨move113395, price49203⟩
  · unfold CheckedAddress
    rw [target113396]
    exact ⟨move113396, price49218⟩
  · unfold CheckedAddress
    rw [target113397]
    exact ⟨move113397, price49214⟩
  · unfold CheckedAddress
    rw [target113398]
    exact ⟨move113398, price49199⟩
  · unfold CheckedAddress
    rw [target113399]
    exact ⟨move113399, price49187⟩
  · unfold CheckedAddress
    rw [target113400]
    exact ⟨move113400, price49200⟩
  · unfold CheckedAddress
    rw [target113401]
    exact ⟨move113401, price49199⟩

end Levine.RankThreeLowCharts.Chart1323
