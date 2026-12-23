import Levine.RankThreeLowCharts.Chart894SharedShards.Input
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart894SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart894
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move100541 : moveTest 100541 = true := by kernel_check_true
private theorem target100541 : target (flat 100541) = 43119 := of_decide_eq_true (by kernel_check_true)

private theorem move100542 : moveTest 100542 = true := by kernel_check_true
private theorem target100542 : target (flat 100542) = 43121 := of_decide_eq_true (by kernel_check_true)

private theorem move100543 : moveTest 100543 = true := by kernel_check_true
private theorem target100543 : target (flat 100543) = 43147 := of_decide_eq_true (by kernel_check_true)

private theorem move100544 : moveTest 100544 = true := by kernel_check_true
private theorem target100544 : target (flat 100544) = 43159 := of_decide_eq_true (by kernel_check_true)

private theorem move100545 : moveTest 100545 = true := by kernel_check_true
private theorem target100545 : target (flat 100545) = 43166 := of_decide_eq_true (by kernel_check_true)

private theorem move100546 : moveTest 100546 = true := by kernel_check_true
private theorem target100546 : target (flat 100546) = 43174 := of_decide_eq_true (by kernel_check_true)

private theorem move100547 : moveTest 100547 = true := by kernel_check_true
private theorem target100547 : target (flat 100547) = 43139 := of_decide_eq_true (by kernel_check_true)

private theorem move100548 : moveTest 100548 = true := by kernel_check_true
private theorem target100548 : target (flat 100548) = 43152 := of_decide_eq_true (by kernel_check_true)

private theorem move100549 : moveTest 100549 = true := by kernel_check_true
private theorem target100549 : target (flat 100549) = 43141 := of_decide_eq_true (by kernel_check_true)

private theorem move100550 : moveTest 100550 = true := by kernel_check_true
private theorem target100550 : target (flat 100550) = 43146 := of_decide_eq_true (by kernel_check_true)

private theorem move100551 : moveTest 100551 = true := by kernel_check_true
private theorem target100551 : target (flat 100551) = 43116 := of_decide_eq_true (by kernel_check_true)

private theorem move100552 : moveTest 100552 = true := by kernel_check_true
private theorem target100552 : target (flat 100552) = 43117 := of_decide_eq_true (by kernel_check_true)

private theorem move100553 : moveTest 100553 = true := by kernel_check_true
private theorem target100553 : target (flat 100553) = 43144 := of_decide_eq_true (by kernel_check_true)

private theorem move100554 : moveTest 100554 = true := by kernel_check_true
private theorem target100554 : target (flat 100554) = 43155 := of_decide_eq_true (by kernel_check_true)

private theorem move100555 : moveTest 100555 = true := by kernel_check_true
private theorem target100555 : target (flat 100555) = 43156 := of_decide_eq_true (by kernel_check_true)

private theorem move100556 : moveTest 100556 = true := by kernel_check_true
private theorem target100556 : target (flat 100556) = 43128 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 100541 ≤ a) (hi : a < 100557) :
    CheckedAddress a := by
  have choice : a = 100541 ∨ a = 100542 ∨ a = 100543 ∨ a = 100544 ∨ a = 100545 ∨ a = 100546 ∨ a = 100547 ∨ a = 100548 ∨ a = 100549 ∨ a = 100550 ∨ a = 100551 ∨ a = 100552 ∨ a = 100553 ∨ a = 100554 ∨ a = 100555 ∨ a = 100556 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target100541]
    exact ⟨move100541, price43119⟩
  · unfold CheckedAddress
    rw [target100542]
    exact ⟨move100542, price43121⟩
  · unfold CheckedAddress
    rw [target100543]
    exact ⟨move100543, price43147⟩
  · unfold CheckedAddress
    rw [target100544]
    exact ⟨move100544, price43159⟩
  · unfold CheckedAddress
    rw [target100545]
    exact ⟨move100545, price43166⟩
  · unfold CheckedAddress
    rw [target100546]
    exact ⟨move100546, price43174⟩
  · unfold CheckedAddress
    rw [target100547]
    exact ⟨move100547, price43139⟩
  · unfold CheckedAddress
    rw [target100548]
    exact ⟨move100548, price43152⟩
  · unfold CheckedAddress
    rw [target100549]
    exact ⟨move100549, price43141⟩
  · unfold CheckedAddress
    rw [target100550]
    exact ⟨move100550, price43146⟩
  · unfold CheckedAddress
    rw [target100551]
    exact ⟨move100551, price43116⟩
  · unfold CheckedAddress
    rw [target100552]
    exact ⟨move100552, price43117⟩
  · unfold CheckedAddress
    rw [target100553]
    exact ⟨move100553, price43144⟩
  · unfold CheckedAddress
    rw [target100554]
    exact ⟨move100554, price43155⟩
  · unfold CheckedAddress
    rw [target100555]
    exact ⟨move100555, price43156⟩
  · unfold CheckedAddress
    rw [target100556]
    exact ⟨move100556, price43128⟩

end Levine.RankThreeLowCharts.Chart894
