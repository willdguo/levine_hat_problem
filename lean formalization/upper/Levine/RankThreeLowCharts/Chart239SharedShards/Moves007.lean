import Levine.RankThreeLowCharts.Chart239SharedShards.Input
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart239SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart239
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move48504 : moveTest 48504 = true := by kernel_check_true
private theorem target48504 : target (flat 48504) = 16931 := of_decide_eq_true (by kernel_check_true)

private theorem move48505 : moveTest 48505 = true := by kernel_check_true
private theorem target48505 : target (flat 48505) = 16942 := of_decide_eq_true (by kernel_check_true)

private theorem move48506 : moveTest 48506 = true := by kernel_check_true
private theorem target48506 : target (flat 48506) = 16936 := of_decide_eq_true (by kernel_check_true)

private theorem move48507 : moveTest 48507 = true := by kernel_check_true
private theorem target48507 : target (flat 48507) = 16957 := of_decide_eq_true (by kernel_check_true)

private theorem move48508 : moveTest 48508 = true := by kernel_check_true
private theorem target48508 : target (flat 48508) = 16996 := of_decide_eq_true (by kernel_check_true)

private theorem move48509 : moveTest 48509 = true := by kernel_check_true
private theorem target48509 : target (flat 48509) = 16980 := of_decide_eq_true (by kernel_check_true)

private theorem move48510 : moveTest 48510 = true := by kernel_check_true
private theorem target48510 : target (flat 48510) = 16997 := of_decide_eq_true (by kernel_check_true)

private theorem move48511 : moveTest 48511 = true := by kernel_check_true
private theorem target48511 : target (flat 48511) = 16956 := of_decide_eq_true (by kernel_check_true)

private theorem move48512 : moveTest 48512 = true := by kernel_check_true
private theorem target48512 : target (flat 48512) = 16977 := of_decide_eq_true (by kernel_check_true)

private theorem move48513 : moveTest 48513 = true := by kernel_check_true
private theorem target48513 : target (flat 48513) = 16990 := of_decide_eq_true (by kernel_check_true)

private theorem move48514 : moveTest 48514 = true := by kernel_check_true
private theorem target48514 : target (flat 48514) = 16950 := of_decide_eq_true (by kernel_check_true)

private theorem move48515 : moveTest 48515 = true := by kernel_check_true
private theorem target48515 : target (flat 48515) = 16987 := of_decide_eq_true (by kernel_check_true)

private theorem move48516 : moveTest 48516 = true := by kernel_check_true
private theorem target48516 : target (flat 48516) = 16997 := of_decide_eq_true (by kernel_check_true)

private theorem move48517 : moveTest 48517 = true := by kernel_check_true
private theorem target48517 : target (flat 48517) = 16956 := of_decide_eq_true (by kernel_check_true)

private theorem move48518 : moveTest 48518 = true := by kernel_check_true
private theorem target48518 : target (flat 48518) = 16977 := of_decide_eq_true (by kernel_check_true)

private theorem move48519 : moveTest 48519 = true := by kernel_check_true
private theorem target48519 : target (flat 48519) = 16990 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 48504 ≤ a) (hi : a < 48520) :
    CheckedAddress a := by
  have choice : a = 48504 ∨ a = 48505 ∨ a = 48506 ∨ a = 48507 ∨ a = 48508 ∨ a = 48509 ∨ a = 48510 ∨ a = 48511 ∨ a = 48512 ∨ a = 48513 ∨ a = 48514 ∨ a = 48515 ∨ a = 48516 ∨ a = 48517 ∨ a = 48518 ∨ a = 48519 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target48504]
    exact ⟨move48504, price16931⟩
  · unfold CheckedAddress
    rw [target48505]
    exact ⟨move48505, price16942⟩
  · unfold CheckedAddress
    rw [target48506]
    exact ⟨move48506, price16936⟩
  · unfold CheckedAddress
    rw [target48507]
    exact ⟨move48507, price16957⟩
  · unfold CheckedAddress
    rw [target48508]
    exact ⟨move48508, price16996⟩
  · unfold CheckedAddress
    rw [target48509]
    exact ⟨move48509, price16980⟩
  · unfold CheckedAddress
    rw [target48510]
    exact ⟨move48510, price16997⟩
  · unfold CheckedAddress
    rw [target48511]
    exact ⟨move48511, price16956⟩
  · unfold CheckedAddress
    rw [target48512]
    exact ⟨move48512, price16977⟩
  · unfold CheckedAddress
    rw [target48513]
    exact ⟨move48513, price16990⟩
  · unfold CheckedAddress
    rw [target48514]
    exact ⟨move48514, price16950⟩
  · unfold CheckedAddress
    rw [target48515]
    exact ⟨move48515, price16987⟩
  · unfold CheckedAddress
    rw [target48516]
    exact ⟨move48516, price16997⟩
  · unfold CheckedAddress
    rw [target48517]
    exact ⟨move48517, price16956⟩
  · unfold CheckedAddress
    rw [target48518]
    exact ⟨move48518, price16977⟩
  · unfold CheckedAddress
    rw [target48519]
    exact ⟨move48519, price16990⟩

end Levine.RankThreeLowCharts.Chart239
