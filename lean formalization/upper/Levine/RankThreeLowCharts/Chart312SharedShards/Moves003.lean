import Levine.RankThreeLowCharts.Chart312SharedShards.Input
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices017
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart312SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart312
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move61527 : moveTest 61527 = true := by kernel_check_true
private theorem target61527 : target (flat 61527) = 20569 := of_decide_eq_true (by kernel_check_true)

private theorem move61528 : moveTest 61528 = true := by kernel_check_true
private theorem target61528 : target (flat 61528) = 20537 := of_decide_eq_true (by kernel_check_true)

private theorem move61529 : moveTest 61529 = true := by kernel_check_true
private theorem target61529 : target (flat 61529) = 20557 := of_decide_eq_true (by kernel_check_true)

private theorem move61530 : moveTest 61530 = true := by kernel_check_true
private theorem target61530 : target (flat 61530) = 20525 := of_decide_eq_true (by kernel_check_true)

private theorem move61531 : moveTest 61531 = true := by kernel_check_true
private theorem target61531 : target (flat 61531) = 20577 := of_decide_eq_true (by kernel_check_true)

private theorem move61532 : moveTest 61532 = true := by kernel_check_true
private theorem target61532 : target (flat 61532) = 20545 := of_decide_eq_true (by kernel_check_true)

private theorem move61533 : moveTest 61533 = true := by kernel_check_true
private theorem target61533 : target (flat 61533) = 20521 := of_decide_eq_true (by kernel_check_true)

private theorem move61534 : moveTest 61534 = true := by kernel_check_true
private theorem target61534 : target (flat 61534) = 20475 := of_decide_eq_true (by kernel_check_true)

private theorem move61535 : moveTest 61535 = true := by kernel_check_true
private theorem target61535 : target (flat 61535) = 20601 := of_decide_eq_true (by kernel_check_true)

private theorem move61536 : moveTest 61536 = true := by kernel_check_true
private theorem target61536 : target (flat 61536) = 20515 := of_decide_eq_true (by kernel_check_true)

private theorem move61537 : moveTest 61537 = true := by kernel_check_true
private theorem target61537 : target (flat 61537) = 20469 := of_decide_eq_true (by kernel_check_true)

private theorem move61538 : moveTest 61538 = true := by kernel_check_true
private theorem target61538 : target (flat 61538) = 20595 := of_decide_eq_true (by kernel_check_true)

private theorem move61539 : moveTest 61539 = true := by kernel_check_true
private theorem target61539 : target (flat 61539) = 20561 := of_decide_eq_true (by kernel_check_true)

private theorem move61540 : moveTest 61540 = true := by kernel_check_true
private theorem target61540 : target (flat 61540) = 20529 := of_decide_eq_true (by kernel_check_true)

private theorem move61541 : moveTest 61541 = true := by kernel_check_true
private theorem target61541 : target (flat 61541) = 20509 := of_decide_eq_true (by kernel_check_true)

private theorem move61542 : moveTest 61542 = true := by kernel_check_true
private theorem target61542 : target (flat 61542) = 20505 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 61527 ≤ a) (hi : a < 61543) :
    CheckedAddress a := by
  have choice : a = 61527 ∨ a = 61528 ∨ a = 61529 ∨ a = 61530 ∨ a = 61531 ∨ a = 61532 ∨ a = 61533 ∨ a = 61534 ∨ a = 61535 ∨ a = 61536 ∨ a = 61537 ∨ a = 61538 ∨ a = 61539 ∨ a = 61540 ∨ a = 61541 ∨ a = 61542 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target61527]
    exact ⟨move61527, price20569⟩
  · unfold CheckedAddress
    rw [target61528]
    exact ⟨move61528, price20537⟩
  · unfold CheckedAddress
    rw [target61529]
    exact ⟨move61529, price20557⟩
  · unfold CheckedAddress
    rw [target61530]
    exact ⟨move61530, price20525⟩
  · unfold CheckedAddress
    rw [target61531]
    exact ⟨move61531, price20577⟩
  · unfold CheckedAddress
    rw [target61532]
    exact ⟨move61532, price20545⟩
  · unfold CheckedAddress
    rw [target61533]
    exact ⟨move61533, price20521⟩
  · unfold CheckedAddress
    rw [target61534]
    exact ⟨move61534, price20475⟩
  · unfold CheckedAddress
    rw [target61535]
    exact ⟨move61535, price20601⟩
  · unfold CheckedAddress
    rw [target61536]
    exact ⟨move61536, price20515⟩
  · unfold CheckedAddress
    rw [target61537]
    exact ⟨move61537, price20469⟩
  · unfold CheckedAddress
    rw [target61538]
    exact ⟨move61538, price20595⟩
  · unfold CheckedAddress
    rw [target61539]
    exact ⟨move61539, price20561⟩
  · unfold CheckedAddress
    rw [target61540]
    exact ⟨move61540, price20529⟩
  · unfold CheckedAddress
    rw [target61541]
    exact ⟨move61541, price20509⟩
  · unfold CheckedAddress
    rw [target61542]
    exact ⟨move61542, price20505⟩

end Levine.RankThreeLowCharts.Chart312
