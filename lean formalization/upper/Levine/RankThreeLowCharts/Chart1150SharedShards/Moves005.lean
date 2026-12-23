import Levine.RankThreeLowCharts.Chart1150SharedShards.Input
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices020
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices021
import Levine.RankThreeLowCharts.Chart1150SharedShards.Prices023

namespace Levine.RankThreeLowCharts.Chart1150
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move109934 : moveTest 109934 = true := by kernel_check_true
private theorem target109934 : target (flat 109934) = 46384 := of_decide_eq_true (by kernel_check_true)

private theorem move109935 : moveTest 109935 = true := by kernel_check_true
private theorem target109935 : target (flat 109935) = 46381 := of_decide_eq_true (by kernel_check_true)

private theorem move109936 : moveTest 109936 = true := by kernel_check_true
private theorem target109936 : target (flat 109936) = 46372 := of_decide_eq_true (by kernel_check_true)

private theorem move109937 : moveTest 109937 = true := by kernel_check_true
private theorem target109937 : target (flat 109937) = 46370 := of_decide_eq_true (by kernel_check_true)

private theorem move109938 : moveTest 109938 = true := by kernel_check_true
private theorem target109938 : target (flat 109938) = 46387 := of_decide_eq_true (by kernel_check_true)

private theorem move109939 : moveTest 109939 = true := by kernel_check_true
private theorem target109939 : target (flat 109939) = 46347 := of_decide_eq_true (by kernel_check_true)

private theorem move109940 : moveTest 109940 = true := by kernel_check_true
private theorem target109940 : target (flat 109940) = 46348 := of_decide_eq_true (by kernel_check_true)

private theorem move109941 : moveTest 109941 = true := by kernel_check_true
private theorem target109941 : target (flat 109941) = 46368 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 109934 ≤ a) (hi : a < 109942) :
    CheckedAddress a := by
  have choice : a = 109934 ∨ a = 109935 ∨ a = 109936 ∨ a = 109937 ∨ a = 109938 ∨ a = 109939 ∨ a = 109940 ∨ a = 109941 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target109934]
    exact ⟨move109934, price46384⟩
  · unfold CheckedAddress
    rw [target109935]
    exact ⟨move109935, price46381⟩
  · unfold CheckedAddress
    rw [target109936]
    exact ⟨move109936, price46372⟩
  · unfold CheckedAddress
    rw [target109937]
    exact ⟨move109937, price46370⟩
  · unfold CheckedAddress
    rw [target109938]
    exact ⟨move109938, price46387⟩
  · unfold CheckedAddress
    rw [target109939]
    exact ⟨move109939, price46347⟩
  · unfold CheckedAddress
    rw [target109940]
    exact ⟨move109940, price46348⟩
  · unfold CheckedAddress
    rw [target109941]
    exact ⟨move109941, price46368⟩

end Levine.RankThreeLowCharts.Chart1150
