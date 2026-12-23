import Levine.RankThreeLowCharts.Chart515SharedShards.Input
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart515SharedShards.Prices020

namespace Levine.RankThreeLowCharts.Chart515
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move80938 : moveTest 80938 = true := by kernel_check_true
private theorem target80938 : target (flat 80938) = 30912 := of_decide_eq_true (by kernel_check_true)

private theorem move80939 : moveTest 80939 = true := by kernel_check_true
private theorem target80939 : target (flat 80939) = 30929 := of_decide_eq_true (by kernel_check_true)

private theorem move80940 : moveTest 80940 = true := by kernel_check_true
private theorem target80940 : target (flat 80940) = 30917 := of_decide_eq_true (by kernel_check_true)

private theorem move80941 : moveTest 80941 = true := by kernel_check_true
private theorem target80941 : target (flat 80941) = 30933 := of_decide_eq_true (by kernel_check_true)

private theorem move80942 : moveTest 80942 = true := by kernel_check_true
private theorem target80942 : target (flat 80942) = 30934 := of_decide_eq_true (by kernel_check_true)

private theorem move80943 : moveTest 80943 = true := by kernel_check_true
private theorem target80943 : target (flat 80943) = 30910 := of_decide_eq_true (by kernel_check_true)

private theorem move80944 : moveTest 80944 = true := by kernel_check_true
private theorem target80944 : target (flat 80944) = 30898 := of_decide_eq_true (by kernel_check_true)

private theorem move80945 : moveTest 80945 = true := by kernel_check_true
private theorem target80945 : target (flat 80945) = 30897 := of_decide_eq_true (by kernel_check_true)

theorem moves15 (a : ℕ) (lo : 80938 ≤ a) (hi : a < 80946) :
    CheckedAddress a := by
  have choice : a = 80938 ∨ a = 80939 ∨ a = 80940 ∨ a = 80941 ∨ a = 80942 ∨ a = 80943 ∨ a = 80944 ∨ a = 80945 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target80938]
    exact ⟨move80938, price30912⟩
  · unfold CheckedAddress
    rw [target80939]
    exact ⟨move80939, price30929⟩
  · unfold CheckedAddress
    rw [target80940]
    exact ⟨move80940, price30917⟩
  · unfold CheckedAddress
    rw [target80941]
    exact ⟨move80941, price30933⟩
  · unfold CheckedAddress
    rw [target80942]
    exact ⟨move80942, price30934⟩
  · unfold CheckedAddress
    rw [target80943]
    exact ⟨move80943, price30910⟩
  · unfold CheckedAddress
    rw [target80944]
    exact ⟨move80944, price30898⟩
  · unfold CheckedAddress
    rw [target80945]
    exact ⟨move80945, price30897⟩

end Levine.RankThreeLowCharts.Chart515
