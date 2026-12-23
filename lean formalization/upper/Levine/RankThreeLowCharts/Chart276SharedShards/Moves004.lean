import Levine.RankThreeLowCharts.Chart276SharedShards.Input
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart276SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart276
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move56603 : moveTest 56603 = true := by kernel_check_true
private theorem target56603 : target (flat 56603) = 18794 := of_decide_eq_true (by kernel_check_true)

private theorem move56604 : moveTest 56604 = true := by kernel_check_true
private theorem target56604 : target (flat 56604) = 18743 := of_decide_eq_true (by kernel_check_true)

private theorem move56605 : moveTest 56605 = true := by kernel_check_true
private theorem target56605 : target (flat 56605) = 18793 := of_decide_eq_true (by kernel_check_true)

private theorem move56606 : moveTest 56606 = true := by kernel_check_true
private theorem target56606 : target (flat 56606) = 18796 := of_decide_eq_true (by kernel_check_true)

private theorem move56607 : moveTest 56607 = true := by kernel_check_true
private theorem target56607 : target (flat 56607) = 18716 := of_decide_eq_true (by kernel_check_true)

private theorem move56608 : moveTest 56608 = true := by kernel_check_true
private theorem target56608 : target (flat 56608) = 18755 := of_decide_eq_true (by kernel_check_true)

private theorem move56609 : moveTest 56609 = true := by kernel_check_true
private theorem target56609 : target (flat 56609) = 18781 := of_decide_eq_true (by kernel_check_true)

private theorem move56610 : moveTest 56610 = true := by kernel_check_true
private theorem target56610 : target (flat 56610) = 18776 := of_decide_eq_true (by kernel_check_true)

private theorem move56611 : moveTest 56611 = true := by kernel_check_true
private theorem target56611 : target (flat 56611) = 18786 := of_decide_eq_true (by kernel_check_true)

private theorem move56612 : moveTest 56612 = true := by kernel_check_true
private theorem target56612 : target (flat 56612) = 18779 := of_decide_eq_true (by kernel_check_true)

private theorem move56613 : moveTest 56613 = true := by kernel_check_true
private theorem target56613 : target (flat 56613) = 18790 := of_decide_eq_true (by kernel_check_true)

private theorem move56614 : moveTest 56614 = true := by kernel_check_true
private theorem target56614 : target (flat 56614) = 18735 := of_decide_eq_true (by kernel_check_true)

private theorem move56615 : moveTest 56615 = true := by kernel_check_true
private theorem target56615 : target (flat 56615) = 18728 := of_decide_eq_true (by kernel_check_true)

private theorem move56616 : moveTest 56616 = true := by kernel_check_true
private theorem target56616 : target (flat 56616) = 18740 := of_decide_eq_true (by kernel_check_true)

private theorem move56617 : moveTest 56617 = true := by kernel_check_true
private theorem target56617 : target (flat 56617) = 18712 := of_decide_eq_true (by kernel_check_true)

private theorem move56618 : moveTest 56618 = true := by kernel_check_true
private theorem target56618 : target (flat 56618) = 18789 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 56603 ≤ a) (hi : a < 56619) :
    CheckedAddress a := by
  have choice : a = 56603 ∨ a = 56604 ∨ a = 56605 ∨ a = 56606 ∨ a = 56607 ∨ a = 56608 ∨ a = 56609 ∨ a = 56610 ∨ a = 56611 ∨ a = 56612 ∨ a = 56613 ∨ a = 56614 ∨ a = 56615 ∨ a = 56616 ∨ a = 56617 ∨ a = 56618 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target56603]
    exact ⟨move56603, price18794⟩
  · unfold CheckedAddress
    rw [target56604]
    exact ⟨move56604, price18743⟩
  · unfold CheckedAddress
    rw [target56605]
    exact ⟨move56605, price18793⟩
  · unfold CheckedAddress
    rw [target56606]
    exact ⟨move56606, price18796⟩
  · unfold CheckedAddress
    rw [target56607]
    exact ⟨move56607, price18716⟩
  · unfold CheckedAddress
    rw [target56608]
    exact ⟨move56608, price18755⟩
  · unfold CheckedAddress
    rw [target56609]
    exact ⟨move56609, price18781⟩
  · unfold CheckedAddress
    rw [target56610]
    exact ⟨move56610, price18776⟩
  · unfold CheckedAddress
    rw [target56611]
    exact ⟨move56611, price18786⟩
  · unfold CheckedAddress
    rw [target56612]
    exact ⟨move56612, price18779⟩
  · unfold CheckedAddress
    rw [target56613]
    exact ⟨move56613, price18790⟩
  · unfold CheckedAddress
    rw [target56614]
    exact ⟨move56614, price18735⟩
  · unfold CheckedAddress
    rw [target56615]
    exact ⟨move56615, price18728⟩
  · unfold CheckedAddress
    rw [target56616]
    exact ⟨move56616, price18740⟩
  · unfold CheckedAddress
    rw [target56617]
    exact ⟨move56617, price18712⟩
  · unfold CheckedAddress
    rw [target56618]
    exact ⟨move56618, price18789⟩

end Levine.RankThreeLowCharts.Chart276
