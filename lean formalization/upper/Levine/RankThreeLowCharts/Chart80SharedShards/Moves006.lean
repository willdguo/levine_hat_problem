import Levine.RankThreeLowCharts.Chart80SharedShards.Input
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart80SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart80
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move29442 : moveTest 29442 = true := by kernel_check_true
private theorem target29442 : target (flat 29442) = 8411 := of_decide_eq_true (by kernel_check_true)

private theorem move29443 : moveTest 29443 = true := by kernel_check_true
private theorem target29443 : target (flat 29443) = 8411 := of_decide_eq_true (by kernel_check_true)

private theorem move29444 : moveTest 29444 = true := by kernel_check_true
private theorem target29444 : target (flat 29444) = 8390 := of_decide_eq_true (by kernel_check_true)

private theorem move29445 : moveTest 29445 = true := by kernel_check_true
private theorem target29445 : target (flat 29445) = 8429 := of_decide_eq_true (by kernel_check_true)

private theorem move29446 : moveTest 29446 = true := by kernel_check_true
private theorem target29446 : target (flat 29446) = 8417 := of_decide_eq_true (by kernel_check_true)

private theorem move29447 : moveTest 29447 = true := by kernel_check_true
private theorem target29447 : target (flat 29447) = 8390 := of_decide_eq_true (by kernel_check_true)

private theorem move29448 : moveTest 29448 = true := by kernel_check_true
private theorem target29448 : target (flat 29448) = 8429 := of_decide_eq_true (by kernel_check_true)

private theorem move29449 : moveTest 29449 = true := by kernel_check_true
private theorem target29449 : target (flat 29449) = 8417 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 29442 ≤ a) (hi : a < 29450) :
    CheckedAddress a := by
  have choice : a = 29442 ∨ a = 29443 ∨ a = 29444 ∨ a = 29445 ∨ a = 29446 ∨ a = 29447 ∨ a = 29448 ∨ a = 29449 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target29442]
    exact ⟨move29442, price8411⟩
  · unfold CheckedAddress
    rw [target29443]
    exact ⟨move29443, price8411⟩
  · unfold CheckedAddress
    rw [target29444]
    exact ⟨move29444, price8390⟩
  · unfold CheckedAddress
    rw [target29445]
    exact ⟨move29445, price8429⟩
  · unfold CheckedAddress
    rw [target29446]
    exact ⟨move29446, price8417⟩
  · unfold CheckedAddress
    rw [target29447]
    exact ⟨move29447, price8390⟩
  · unfold CheckedAddress
    rw [target29448]
    exact ⟨move29448, price8429⟩
  · unfold CheckedAddress
    rw [target29449]
    exact ⟨move29449, price8417⟩

end Levine.RankThreeLowCharts.Chart80
