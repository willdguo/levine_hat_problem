import Levine.RankThreeLowCharts.Chart67SharedShards.Input
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart67SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart67
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move27425 : moveTest 27425 = true := by kernel_check_true
private theorem target27425 : target (flat 27425) = 6567 := of_decide_eq_true (by kernel_check_true)

private theorem move27426 : moveTest 27426 = true := by kernel_check_true
private theorem target27426 : target (flat 27426) = 6591 := of_decide_eq_true (by kernel_check_true)

private theorem move27427 : moveTest 27427 = true := by kernel_check_true
private theorem target27427 : target (flat 27427) = 6646 := of_decide_eq_true (by kernel_check_true)

private theorem move27428 : moveTest 27428 = true := by kernel_check_true
private theorem target27428 : target (flat 27428) = 6631 := of_decide_eq_true (by kernel_check_true)

private theorem move27429 : moveTest 27429 = true := by kernel_check_true
private theorem target27429 : target (flat 27429) = 6612 := of_decide_eq_true (by kernel_check_true)

private theorem move27430 : moveTest 27430 = true := by kernel_check_true
private theorem target27430 : target (flat 27430) = 6573 := of_decide_eq_true (by kernel_check_true)

private theorem move27431 : moveTest 27431 = true := by kernel_check_true
private theorem target27431 : target (flat 27431) = 6597 := of_decide_eq_true (by kernel_check_true)

private theorem move27432 : moveTest 27432 = true := by kernel_check_true
private theorem target27432 : target (flat 27432) = 6651 := of_decide_eq_true (by kernel_check_true)

private theorem move27433 : moveTest 27433 = true := by kernel_check_true
private theorem target27433 : target (flat 27433) = 6637 := of_decide_eq_true (by kernel_check_true)

private theorem move27434 : moveTest 27434 = true := by kernel_check_true
private theorem target27434 : target (flat 27434) = 6620 := of_decide_eq_true (by kernel_check_true)

private theorem move27435 : moveTest 27435 = true := by kernel_check_true
private theorem target27435 : target (flat 27435) = 6553 := of_decide_eq_true (by kernel_check_true)

private theorem move27436 : moveTest 27436 = true := by kernel_check_true
private theorem target27436 : target (flat 27436) = 6557 := of_decide_eq_true (by kernel_check_true)

private theorem move27437 : moveTest 27437 = true := by kernel_check_true
private theorem target27437 : target (flat 27437) = 6581 := of_decide_eq_true (by kernel_check_true)

private theorem move27438 : moveTest 27438 = true := by kernel_check_true
private theorem target27438 : target (flat 27438) = 6577 := of_decide_eq_true (by kernel_check_true)

private theorem move27439 : moveTest 27439 = true := by kernel_check_true
private theorem target27439 : target (flat 27439) = 6570 := of_decide_eq_true (by kernel_check_true)

private theorem move27440 : moveTest 27440 = true := by kernel_check_true
private theorem target27440 : target (flat 27440) = 6594 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 27425 ≤ a) (hi : a < 27441) :
    CheckedAddress a := by
  have choice : a = 27425 ∨ a = 27426 ∨ a = 27427 ∨ a = 27428 ∨ a = 27429 ∨ a = 27430 ∨ a = 27431 ∨ a = 27432 ∨ a = 27433 ∨ a = 27434 ∨ a = 27435 ∨ a = 27436 ∨ a = 27437 ∨ a = 27438 ∨ a = 27439 ∨ a = 27440 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target27425]
    exact ⟨move27425, price6567⟩
  · unfold CheckedAddress
    rw [target27426]
    exact ⟨move27426, price6591⟩
  · unfold CheckedAddress
    rw [target27427]
    exact ⟨move27427, price6646⟩
  · unfold CheckedAddress
    rw [target27428]
    exact ⟨move27428, price6631⟩
  · unfold CheckedAddress
    rw [target27429]
    exact ⟨move27429, price6612⟩
  · unfold CheckedAddress
    rw [target27430]
    exact ⟨move27430, price6573⟩
  · unfold CheckedAddress
    rw [target27431]
    exact ⟨move27431, price6597⟩
  · unfold CheckedAddress
    rw [target27432]
    exact ⟨move27432, price6651⟩
  · unfold CheckedAddress
    rw [target27433]
    exact ⟨move27433, price6637⟩
  · unfold CheckedAddress
    rw [target27434]
    exact ⟨move27434, price6620⟩
  · unfold CheckedAddress
    rw [target27435]
    exact ⟨move27435, price6553⟩
  · unfold CheckedAddress
    rw [target27436]
    exact ⟨move27436, price6557⟩
  · unfold CheckedAddress
    rw [target27437]
    exact ⟨move27437, price6581⟩
  · unfold CheckedAddress
    rw [target27438]
    exact ⟨move27438, price6577⟩
  · unfold CheckedAddress
    rw [target27439]
    exact ⟨move27439, price6570⟩
  · unfold CheckedAddress
    rw [target27440]
    exact ⟨move27440, price6594⟩

end Levine.RankThreeLowCharts.Chart67
