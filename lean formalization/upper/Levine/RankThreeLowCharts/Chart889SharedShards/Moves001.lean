import Levine.RankThreeLowCharts.Chart889SharedShards.Input
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices022
import Levine.RankThreeLowCharts.Chart889SharedShards.Prices025

namespace Levine.RankThreeLowCharts.Chart889
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100086 : moveTest 100086 = true := by kernel_check_true
private theorem target100086 : target (flat 100086) = 42707 := of_decide_eq_true (by kernel_check_true)

private theorem move100087 : moveTest 100087 = true := by kernel_check_true
private theorem target100087 : target (flat 100087) = 42692 := of_decide_eq_true (by kernel_check_true)

private theorem move100088 : moveTest 100088 = true := by kernel_check_true
private theorem target100088 : target (flat 100088) = 42697 := of_decide_eq_true (by kernel_check_true)

private theorem move100089 : moveTest 100089 = true := by kernel_check_true
private theorem target100089 : target (flat 100089) = 42689 := of_decide_eq_true (by kernel_check_true)

private theorem move100090 : moveTest 100090 = true := by kernel_check_true
private theorem target100090 : target (flat 100090) = 42674 := of_decide_eq_true (by kernel_check_true)

private theorem move100091 : moveTest 100091 = true := by kernel_check_true
private theorem target100091 : target (flat 100091) = 42717 := of_decide_eq_true (by kernel_check_true)

private theorem move100092 : moveTest 100092 = true := by kernel_check_true
private theorem target100092 : target (flat 100092) = 42712 := of_decide_eq_true (by kernel_check_true)

private theorem move100093 : moveTest 100093 = true := by kernel_check_true
private theorem target100093 : target (flat 100093) = 42695 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 100086 ≤ a) (hi : a < 100094) :
    CheckedAddress a := by
  have choice : a = 100086 ∨ a = 100087 ∨ a = 100088 ∨ a = 100089 ∨ a = 100090 ∨ a = 100091 ∨ a = 100092 ∨ a = 100093 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100086]
    exact ⟨move100086, price42707⟩
  · unfold CheckedAddress
    rw [target100087]
    exact ⟨move100087, price42692⟩
  · unfold CheckedAddress
    rw [target100088]
    exact ⟨move100088, price42697⟩
  · unfold CheckedAddress
    rw [target100089]
    exact ⟨move100089, price42689⟩
  · unfold CheckedAddress
    rw [target100090]
    exact ⟨move100090, price42674⟩
  · unfold CheckedAddress
    rw [target100091]
    exact ⟨move100091, price42717⟩
  · unfold CheckedAddress
    rw [target100092]
    exact ⟨move100092, price42712⟩
  · unfold CheckedAddress
    rw [target100093]
    exact ⟨move100093, price42695⟩

end Levine.RankThreeLowCharts.Chart889
