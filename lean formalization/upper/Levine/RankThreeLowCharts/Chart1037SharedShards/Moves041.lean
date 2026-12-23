import Levine.RankThreeLowCharts.Chart1037SharedShards.Input
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart1037SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart1037
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move106935 : moveTest 106935 = true := by kernel_check_true
private theorem target106935 : target (flat 106935) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106936 : moveTest 106936 = true := by kernel_check_true
private theorem target106936 : target (flat 106936) = 45341 := of_decide_eq_true (by kernel_check_true)

private theorem move106937 : moveTest 106937 = true := by kernel_check_true
private theorem target106937 : target (flat 106937) = 45348 := of_decide_eq_true (by kernel_check_true)

private theorem move106938 : moveTest 106938 = true := by kernel_check_true
private theorem target106938 : target (flat 106938) = 45339 := of_decide_eq_true (by kernel_check_true)

private theorem move106939 : moveTest 106939 = true := by kernel_check_true
private theorem target106939 : target (flat 106939) = 45329 := of_decide_eq_true (by kernel_check_true)

private theorem move106940 : moveTest 106940 = true := by kernel_check_true
private theorem target106940 : target (flat 106940) = 45333 := of_decide_eq_true (by kernel_check_true)

private theorem move106941 : moveTest 106941 = true := by kernel_check_true
private theorem target106941 : target (flat 106941) = 45337 := of_decide_eq_true (by kernel_check_true)

private theorem move106942 : moveTest 106942 = true := by kernel_check_true
private theorem target106942 : target (flat 106942) = 45337 := of_decide_eq_true (by kernel_check_true)

theorem moves41 (a : ℕ) (lo : 106935 ≤ a) (hi : a < 106943) :
    CheckedAddress a := by
  have choice : a = 106935 ∨ a = 106936 ∨ a = 106937 ∨ a = 106938 ∨ a = 106939 ∨ a = 106940 ∨ a = 106941 ∨ a = 106942 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target106935]
    exact ⟨move106935, price45341⟩
  · unfold CheckedAddress
    rw [target106936]
    exact ⟨move106936, price45341⟩
  · unfold CheckedAddress
    rw [target106937]
    exact ⟨move106937, price45348⟩
  · unfold CheckedAddress
    rw [target106938]
    exact ⟨move106938, price45339⟩
  · unfold CheckedAddress
    rw [target106939]
    exact ⟨move106939, price45329⟩
  · unfold CheckedAddress
    rw [target106940]
    exact ⟨move106940, price45333⟩
  · unfold CheckedAddress
    rw [target106941]
    exact ⟨move106941, price45337⟩
  · unfold CheckedAddress
    rw [target106942]
    exact ⟨move106942, price45337⟩

end Levine.RankThreeLowCharts.Chart1037
