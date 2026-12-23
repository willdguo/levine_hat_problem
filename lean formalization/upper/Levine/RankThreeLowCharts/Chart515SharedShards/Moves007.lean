import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80874 : moveTest 80874 = true := by kernel_check_true
private theorem target80874 : target (flat 80874) = 30922 := of_decide_eq_true (by kernel_check_true)

private theorem move80875 : moveTest 80875 = true := by kernel_check_true
private theorem target80875 : target (flat 80875) = 30898 := of_decide_eq_true (by kernel_check_true)

private theorem move80876 : moveTest 80876 = true := by kernel_check_true
private theorem target80876 : target (flat 80876) = 30898 := of_decide_eq_true (by kernel_check_true)

private theorem move80877 : moveTest 80877 = true := by kernel_check_true
private theorem target80877 : target (flat 80877) = 30913 := of_decide_eq_true (by kernel_check_true)

private theorem move80878 : moveTest 80878 = true := by kernel_check_true
private theorem target80878 : target (flat 80878) = 30918 := of_decide_eq_true (by kernel_check_true)

private theorem move80879 : moveTest 80879 = true := by kernel_check_true
private theorem target80879 : target (flat 80879) = 30908 := of_decide_eq_true (by kernel_check_true)

private theorem move80880 : moveTest 80880 = true := by kernel_check_true
private theorem target80880 : target (flat 80880) = 30894 := of_decide_eq_true (by kernel_check_true)

private theorem move80881 : moveTest 80881 = true := by kernel_check_true
private theorem target80881 : target (flat 80881) = 30922 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 80874 ≤ a) (hi : a < 80882) :
    CheckedAddress a := by
  have choice : a = 80874 ∨ a = 80875 ∨ a = 80876 ∨ a = 80877 ∨ a = 80878 ∨ a = 80879 ∨ a = 80880 ∨ a = 80881 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80874]
    exact ⟨move80874, price30922⟩
  · unfold CheckedAddress
    rw [target80875]
    exact ⟨move80875, price30898⟩
  · unfold CheckedAddress
    rw [target80876]
    exact ⟨move80876, price30898⟩
  · unfold CheckedAddress
    rw [target80877]
    exact ⟨move80877, price30913⟩
  · unfold CheckedAddress
    rw [target80878]
    exact ⟨move80878, price30918⟩
  · unfold CheckedAddress
    rw [target80879]
    exact ⟨move80879, price30908⟩
  · unfold CheckedAddress
    rw [target80880]
    exact ⟨move80880, price30894⟩
  · unfold CheckedAddress
    rw [target80881]
    exact ⟨move80881, price30922⟩

end Levine.RankThreeLowCharts.Chart515
