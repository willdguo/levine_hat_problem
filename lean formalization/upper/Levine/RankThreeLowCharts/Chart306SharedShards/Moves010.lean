import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59858 : moveTest 59858 = true := by kernel_check_true
private theorem target59858 : target (flat 59858) = 19909 := of_decide_eq_true (by kernel_check_true)

private theorem move59859 : moveTest 59859 = true := by kernel_check_true
private theorem target59859 : target (flat 59859) = 19912 := of_decide_eq_true (by kernel_check_true)

private theorem move59860 : moveTest 59860 = true := by kernel_check_true
private theorem target59860 : target (flat 59860) = 19912 := of_decide_eq_true (by kernel_check_true)

private theorem move59861 : moveTest 59861 = true := by kernel_check_true
private theorem target59861 : target (flat 59861) = 19848 := of_decide_eq_true (by kernel_check_true)

private theorem move59862 : moveTest 59862 = true := by kernel_check_true
private theorem target59862 : target (flat 59862) = 19901 := of_decide_eq_true (by kernel_check_true)

private theorem move59863 : moveTest 59863 = true := by kernel_check_true
private theorem target59863 : target (flat 59863) = 19874 := of_decide_eq_true (by kernel_check_true)

private theorem move59864 : moveTest 59864 = true := by kernel_check_true
private theorem target59864 : target (flat 59864) = 19848 := of_decide_eq_true (by kernel_check_true)

private theorem move59865 : moveTest 59865 = true := by kernel_check_true
private theorem target59865 : target (flat 59865) = 19901 := of_decide_eq_true (by kernel_check_true)

private theorem move59866 : moveTest 59866 = true := by kernel_check_true
private theorem target59866 : target (flat 59866) = 19874 := of_decide_eq_true (by kernel_check_true)

private theorem move59867 : moveTest 59867 = true := by kernel_check_true
private theorem target59867 : target (flat 59867) = 19842 := of_decide_eq_true (by kernel_check_true)

private theorem move59868 : moveTest 59868 = true := by kernel_check_true
private theorem target59868 : target (flat 59868) = 19891 := of_decide_eq_true (by kernel_check_true)

private theorem move59869 : moveTest 59869 = true := by kernel_check_true
private theorem target59869 : target (flat 59869) = 19864 := of_decide_eq_true (by kernel_check_true)

private theorem move59870 : moveTest 59870 = true := by kernel_check_true
private theorem target59870 : target (flat 59870) = 19883 := of_decide_eq_true (by kernel_check_true)

private theorem move59871 : moveTest 59871 = true := by kernel_check_true
private theorem target59871 : target (flat 59871) = 19910 := of_decide_eq_true (by kernel_check_true)

private theorem move59872 : moveTest 59872 = true := by kernel_check_true
private theorem target59872 : target (flat 59872) = 19902 := of_decide_eq_true (by kernel_check_true)

private theorem move59873 : moveTest 59873 = true := by kernel_check_true
private theorem target59873 : target (flat 59873) = 19875 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 59858 ≤ a) (hi : a < 59874) :
    CheckedAddress a := by
  have choice : a = 59858 ∨ a = 59859 ∨ a = 59860 ∨ a = 59861 ∨ a = 59862 ∨ a = 59863 ∨ a = 59864 ∨ a = 59865 ∨ a = 59866 ∨ a = 59867 ∨ a = 59868 ∨ a = 59869 ∨ a = 59870 ∨ a = 59871 ∨ a = 59872 ∨ a = 59873 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59858]
    exact ⟨move59858, price19909⟩
  · unfold CheckedAddress
    rw [target59859]
    exact ⟨move59859, price19912⟩
  · unfold CheckedAddress
    rw [target59860]
    exact ⟨move59860, price19912⟩
  · unfold CheckedAddress
    rw [target59861]
    exact ⟨move59861, price19848⟩
  · unfold CheckedAddress
    rw [target59862]
    exact ⟨move59862, price19901⟩
  · unfold CheckedAddress
    rw [target59863]
    exact ⟨move59863, price19874⟩
  · unfold CheckedAddress
    rw [target59864]
    exact ⟨move59864, price19848⟩
  · unfold CheckedAddress
    rw [target59865]
    exact ⟨move59865, price19901⟩
  · unfold CheckedAddress
    rw [target59866]
    exact ⟨move59866, price19874⟩
  · unfold CheckedAddress
    rw [target59867]
    exact ⟨move59867, price19842⟩
  · unfold CheckedAddress
    rw [target59868]
    exact ⟨move59868, price19891⟩
  · unfold CheckedAddress
    rw [target59869]
    exact ⟨move59869, price19864⟩
  · unfold CheckedAddress
    rw [target59870]
    exact ⟨move59870, price19883⟩
  · unfold CheckedAddress
    rw [target59871]
    exact ⟨move59871, price19910⟩
  · unfold CheckedAddress
    rw [target59872]
    exact ⟨move59872, price19902⟩
  · unfold CheckedAddress
    rw [target59873]
    exact ⟨move59873, price19875⟩

end Levine.RankThreeLowCharts.Chart306
