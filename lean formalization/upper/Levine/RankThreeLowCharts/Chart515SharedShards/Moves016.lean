import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices019
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices022

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80946 : moveTest 80946 = true := by kernel_check_true
private theorem target80946 : target (flat 80946) = 30923 := of_decide_eq_true (by kernel_check_true)

private theorem move80947 : moveTest 80947 = true := by kernel_check_true
private theorem target80947 : target (flat 80947) = 30921 := of_decide_eq_true (by kernel_check_true)

private theorem move80948 : moveTest 80948 = true := by kernel_check_true
private theorem target80948 : target (flat 80948) = 30930 := of_decide_eq_true (by kernel_check_true)

private theorem move80949 : moveTest 80949 = true := by kernel_check_true
private theorem target80949 : target (flat 80949) = 30931 := of_decide_eq_true (by kernel_check_true)

private theorem move80950 : moveTest 80950 = true := by kernel_check_true
private theorem target80950 : target (flat 80950) = 30920 := of_decide_eq_true (by kernel_check_true)

private theorem move80951 : moveTest 80951 = true := by kernel_check_true
private theorem target80951 : target (flat 80951) = 30935 := of_decide_eq_true (by kernel_check_true)

private theorem move80952 : moveTest 80952 = true := by kernel_check_true
private theorem target80952 : target (flat 80952) = 30937 := of_decide_eq_true (by kernel_check_true)

private theorem move80953 : moveTest 80953 = true := by kernel_check_true
private theorem target80953 : target (flat 80953) = 30931 := of_decide_eq_true (by kernel_check_true)

theorem moves16 (a : ℕ) (lo : 80946 ≤ a) (hi : a < 80954) :
    CheckedAddress a := by
  have choice : a = 80946 ∨ a = 80947 ∨ a = 80948 ∨ a = 80949 ∨ a = 80950 ∨ a = 80951 ∨ a = 80952 ∨ a = 80953 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80946]
    exact ⟨move80946, price30923⟩
  · unfold CheckedAddress
    rw [target80947]
    exact ⟨move80947, price30921⟩
  · unfold CheckedAddress
    rw [target80948]
    exact ⟨move80948, price30930⟩
  · unfold CheckedAddress
    rw [target80949]
    exact ⟨move80949, price30931⟩
  · unfold CheckedAddress
    rw [target80950]
    exact ⟨move80950, price30920⟩
  · unfold CheckedAddress
    rw [target80951]
    exact ⟨move80951, price30935⟩
  · unfold CheckedAddress
    rw [target80952]
    exact ⟨move80952, price30937⟩
  · unfold CheckedAddress
    rw [target80953]
    exact ⟨move80953, price30931⟩

end Levine.RankThreeLowCharts.Chart515
