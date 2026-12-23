import Levine.RankThreeLowCharts.Chart286SharedShards.Input
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart286SharedShards.Prices006

namespace Levine.RankThreeLowCharts.Chart286
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move57505 : moveTest 57505 = true := by kernel_check_true
private theorem target57505 : target (flat 57505) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57506 : moveTest 57506 = true := by kernel_check_true
private theorem target57506 : target (flat 57506) = 19035 := of_decide_eq_true (by kernel_check_true)

private theorem move57507 : moveTest 57507 = true := by kernel_check_true
private theorem target57507 : target (flat 57507) = 19033 := of_decide_eq_true (by kernel_check_true)

private theorem move57508 : moveTest 57508 = true := by kernel_check_true
private theorem target57508 : target (flat 57508) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57509 : moveTest 57509 = true := by kernel_check_true
private theorem target57509 : target (flat 57509) = 19068 := of_decide_eq_true (by kernel_check_true)

private theorem move57510 : moveTest 57510 = true := by kernel_check_true
private theorem target57510 : target (flat 57510) = 19033 := of_decide_eq_true (by kernel_check_true)

private theorem move57511 : moveTest 57511 = true := by kernel_check_true
private theorem target57511 : target (flat 57511) = 19043 := of_decide_eq_true (by kernel_check_true)

private theorem move57512 : moveTest 57512 = true := by kernel_check_true
private theorem target57512 : target (flat 57512) = 19068 := of_decide_eq_true (by kernel_check_true)

private theorem move57513 : moveTest 57513 = true := by kernel_check_true
private theorem target57513 : target (flat 57513) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57514 : moveTest 57514 = true := by kernel_check_true
private theorem target57514 : target (flat 57514) = 19070 := of_decide_eq_true (by kernel_check_true)

private theorem move57515 : moveTest 57515 = true := by kernel_check_true
private theorem target57515 : target (flat 57515) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57516 : moveTest 57516 = true := by kernel_check_true
private theorem target57516 : target (flat 57516) = 19044 := of_decide_eq_true (by kernel_check_true)

private theorem move57517 : moveTest 57517 = true := by kernel_check_true
private theorem target57517 : target (flat 57517) = 19036 := of_decide_eq_true (by kernel_check_true)

private theorem move57518 : moveTest 57518 = true := by kernel_check_true
private theorem target57518 : target (flat 57518) = 19031 := of_decide_eq_true (by kernel_check_true)

private theorem move57519 : moveTest 57519 = true := by kernel_check_true
private theorem target57519 : target (flat 57519) = 19055 := of_decide_eq_true (by kernel_check_true)

private theorem move57520 : moveTest 57520 = true := by kernel_check_true
private theorem target57520 : target (flat 57520) = 19036 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 57505 ≤ a) (hi : a < 57521) :
    CheckedAddress a := by
  have choice : a = 57505 ∨ a = 57506 ∨ a = 57507 ∨ a = 57508 ∨ a = 57509 ∨ a = 57510 ∨ a = 57511 ∨ a = 57512 ∨ a = 57513 ∨ a = 57514 ∨ a = 57515 ∨ a = 57516 ∨ a = 57517 ∨ a = 57518 ∨ a = 57519 ∨ a = 57520 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target57505]
    exact ⟨move57505, price19035⟩
  · unfold CheckedAddress
    rw [target57506]
    exact ⟨move57506, price19035⟩
  · unfold CheckedAddress
    rw [target57507]
    exact ⟨move57507, price19033⟩
  · unfold CheckedAddress
    rw [target57508]
    exact ⟨move57508, price19043⟩
  · unfold CheckedAddress
    rw [target57509]
    exact ⟨move57509, price19068⟩
  · unfold CheckedAddress
    rw [target57510]
    exact ⟨move57510, price19033⟩
  · unfold CheckedAddress
    rw [target57511]
    exact ⟨move57511, price19043⟩
  · unfold CheckedAddress
    rw [target57512]
    exact ⟨move57512, price19068⟩
  · unfold CheckedAddress
    rw [target57513]
    exact ⟨move57513, price19070⟩
  · unfold CheckedAddress
    rw [target57514]
    exact ⟨move57514, price19070⟩
  · unfold CheckedAddress
    rw [target57515]
    exact ⟨move57515, price19044⟩
  · unfold CheckedAddress
    rw [target57516]
    exact ⟨move57516, price19044⟩
  · unfold CheckedAddress
    rw [target57517]
    exact ⟨move57517, price19036⟩
  · unfold CheckedAddress
    rw [target57518]
    exact ⟨move57518, price19031⟩
  · unfold CheckedAddress
    rw [target57519]
    exact ⟨move57519, price19055⟩
  · unfold CheckedAddress
    rw [target57520]
    exact ⟨move57520, price19036⟩

end Levine.RankThreeLowCharts.Chart286
