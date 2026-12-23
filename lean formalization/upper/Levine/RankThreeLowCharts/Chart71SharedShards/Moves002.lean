import Levine.RankThreeLowCharts.Chart71SharedShards.Input
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart71SharedShards.Prices018

namespace Levine.RankThreeLowCharts.Chart71
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27467 : moveTest 27467 = true := by kernel_check_true
private theorem target27467 : target (flat 27467) = 6661 := of_decide_eq_true (by kernel_check_true)

private theorem move27468 : moveTest 27468 = true := by kernel_check_true
private theorem target27468 : target (flat 27468) = 6671 := of_decide_eq_true (by kernel_check_true)

private theorem move27469 : moveTest 27469 = true := by kernel_check_true
private theorem target27469 : target (flat 27469) = 6693 := of_decide_eq_true (by kernel_check_true)

private theorem move27470 : moveTest 27470 = true := by kernel_check_true
private theorem target27470 : target (flat 27470) = 6687 := of_decide_eq_true (by kernel_check_true)

private theorem move27471 : moveTest 27471 = true := by kernel_check_true
private theorem target27471 : target (flat 27471) = 6685 := of_decide_eq_true (by kernel_check_true)

private theorem move27472 : moveTest 27472 = true := by kernel_check_true
private theorem target27472 : target (flat 27472) = 6682 := of_decide_eq_true (by kernel_check_true)

private theorem move27473 : moveTest 27473 = true := by kernel_check_true
private theorem target27473 : target (flat 27473) = 6664 := of_decide_eq_true (by kernel_check_true)

private theorem move27474 : moveTest 27474 = true := by kernel_check_true
private theorem target27474 : target (flat 27474) = 6674 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 27467 ≤ a) (hi : a < 27475) :
    CheckedAddress a := by
  have choice : a = 27467 ∨ a = 27468 ∨ a = 27469 ∨ a = 27470 ∨ a = 27471 ∨ a = 27472 ∨ a = 27473 ∨ a = 27474 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27467]
    exact ⟨move27467, price6661⟩
  · unfold CheckedAddress
    rw [target27468]
    exact ⟨move27468, price6671⟩
  · unfold CheckedAddress
    rw [target27469]
    exact ⟨move27469, price6693⟩
  · unfold CheckedAddress
    rw [target27470]
    exact ⟨move27470, price6687⟩
  · unfold CheckedAddress
    rw [target27471]
    exact ⟨move27471, price6685⟩
  · unfold CheckedAddress
    rw [target27472]
    exact ⟨move27472, price6682⟩
  · unfold CheckedAddress
    rw [target27473]
    exact ⟨move27473, price6664⟩
  · unfold CheckedAddress
    rw [target27474]
    exact ⟨move27474, price6674⟩

end Levine.RankThreeLowCharts.Chart71
