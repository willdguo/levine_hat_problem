import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices017

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80826 : moveTest 80826 = true := by kernel_check_true
private theorem target80826 : target (flat 80826) = 30898 := of_decide_eq_true (by kernel_check_true)

private theorem move80827 : moveTest 80827 = true := by kernel_check_true
private theorem target80827 : target (flat 80827) = 30897 := of_decide_eq_true (by kernel_check_true)

private theorem move80828 : moveTest 80828 = true := by kernel_check_true
private theorem target80828 : target (flat 80828) = 30923 := of_decide_eq_true (by kernel_check_true)

private theorem move80829 : moveTest 80829 = true := by kernel_check_true
private theorem target80829 : target (flat 80829) = 30904 := of_decide_eq_true (by kernel_check_true)

private theorem move80830 : moveTest 80830 = true := by kernel_check_true
private theorem target80830 : target (flat 80830) = 30905 := of_decide_eq_true (by kernel_check_true)

private theorem move80831 : moveTest 80831 = true := by kernel_check_true
private theorem target80831 : target (flat 80831) = 30928 := of_decide_eq_true (by kernel_check_true)

private theorem move80832 : moveTest 80832 = true := by kernel_check_true
private theorem target80832 : target (flat 80832) = 30909 := of_decide_eq_true (by kernel_check_true)

private theorem move80833 : moveTest 80833 = true := by kernel_check_true
private theorem target80833 : target (flat 80833) = 30896 := of_decide_eq_true (by kernel_check_true)

theorem moves1 (a : ℕ) (lo : 80826 ≤ a) (hi : a < 80834) :
    CheckedAddress a := by
  have choice : a = 80826 ∨ a = 80827 ∨ a = 80828 ∨ a = 80829 ∨ a = 80830 ∨ a = 80831 ∨ a = 80832 ∨ a = 80833 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80826]
    exact ⟨move80826, price30898⟩
  · unfold CheckedAddress
    rw [target80827]
    exact ⟨move80827, price30897⟩
  · unfold CheckedAddress
    rw [target80828]
    exact ⟨move80828, price30923⟩
  · unfold CheckedAddress
    rw [target80829]
    exact ⟨move80829, price30904⟩
  · unfold CheckedAddress
    rw [target80830]
    exact ⟨move80830, price30905⟩
  · unfold CheckedAddress
    rw [target80831]
    exact ⟨move80831, price30928⟩
  · unfold CheckedAddress
    rw [target80832]
    exact ⟨move80832, price30909⟩
  · unfold CheckedAddress
    rw [target80833]
    exact ⟨move80833, price30896⟩

end Levine.RankThreeLowCharts.Chart515
