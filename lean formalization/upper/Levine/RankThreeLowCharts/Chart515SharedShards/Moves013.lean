import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80922 : moveTest 80922 = true := by kernel_check_true
private theorem target80922 : target (flat 80922) = 30933 := of_decide_eq_true (by kernel_check_true)

private theorem move80923 : moveTest 80923 = true := by kernel_check_true
private theorem target80923 : target (flat 80923) = 30915 := of_decide_eq_true (by kernel_check_true)

private theorem move80924 : moveTest 80924 = true := by kernel_check_true
private theorem target80924 : target (flat 80924) = 30931 := of_decide_eq_true (by kernel_check_true)

private theorem move80925 : moveTest 80925 = true := by kernel_check_true
private theorem target80925 : target (flat 80925) = 30920 := of_decide_eq_true (by kernel_check_true)

private theorem move80926 : moveTest 80926 = true := by kernel_check_true
private theorem target80926 : target (flat 80926) = 30937 := of_decide_eq_true (by kernel_check_true)

private theorem move80927 : moveTest 80927 = true := by kernel_check_true
private theorem target80927 : target (flat 80927) = 30933 := of_decide_eq_true (by kernel_check_true)

private theorem move80928 : moveTest 80928 = true := by kernel_check_true
private theorem target80928 : target (flat 80928) = 30893 := of_decide_eq_true (by kernel_check_true)

private theorem move80929 : moveTest 80929 = true := by kernel_check_true
private theorem target80929 : target (flat 80929) = 30908 := of_decide_eq_true (by kernel_check_true)

theorem moves13 (a : ℕ) (lo : 80922 ≤ a) (hi : a < 80930) :
    CheckedAddress a := by
  have choice : a = 80922 ∨ a = 80923 ∨ a = 80924 ∨ a = 80925 ∨ a = 80926 ∨ a = 80927 ∨ a = 80928 ∨ a = 80929 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80922]
    exact ⟨move80922, price30933⟩
  · unfold CheckedAddress
    rw [target80923]
    exact ⟨move80923, price30915⟩
  · unfold CheckedAddress
    rw [target80924]
    exact ⟨move80924, price30931⟩
  · unfold CheckedAddress
    rw [target80925]
    exact ⟨move80925, price30920⟩
  · unfold CheckedAddress
    rw [target80926]
    exact ⟨move80926, price30937⟩
  · unfold CheckedAddress
    rw [target80927]
    exact ⟨move80927, price30933⟩
  · unfold CheckedAddress
    rw [target80928]
    exact ⟨move80928, price30893⟩
  · unfold CheckedAddress
    rw [target80929]
    exact ⟨move80929, price30908⟩

end Levine.RankThreeLowCharts.Chart515
