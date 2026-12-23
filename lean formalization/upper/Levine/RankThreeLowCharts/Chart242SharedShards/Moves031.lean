import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49933 : moveTest 49933 = true := by kernel_check_true
private theorem target49933 : target (flat 49933) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49934 : moveTest 49934 = true := by kernel_check_true
private theorem target49934 : target (flat 49934) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49935 : moveTest 49935 = true := by kernel_check_true
private theorem target49935 : target (flat 49935) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49936 : moveTest 49936 = true := by kernel_check_true
private theorem target49936 : target (flat 49936) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49937 : moveTest 49937 = true := by kernel_check_true
private theorem target49937 : target (flat 49937) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49938 : moveTest 49938 = true := by kernel_check_true
private theorem target49938 : target (flat 49938) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49939 : moveTest 49939 = true := by kernel_check_true
private theorem target49939 : target (flat 49939) = 17101 := of_decide_eq_true (by kernel_check_true)

private theorem move49940 : moveTest 49940 = true := by kernel_check_true
private theorem target49940 : target (flat 49940) = 17100 := of_decide_eq_true (by kernel_check_true)

theorem moves31 (a : ℕ) (lo : 49933 ≤ a) (hi : a < 49941) :
    CheckedAddress a := by
  have choice : a = 49933 ∨ a = 49934 ∨ a = 49935 ∨ a = 49936 ∨ a = 49937 ∨ a = 49938 ∨ a = 49939 ∨ a = 49940 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49933]
    exact ⟨move49933, price17087⟩
  · unfold CheckedAddress
    rw [target49934]
    exact ⟨move49934, price17101⟩
  · unfold CheckedAddress
    rw [target49935]
    exact ⟨move49935, price17098⟩
  · unfold CheckedAddress
    rw [target49936]
    exact ⟨move49936, price17099⟩
  · unfold CheckedAddress
    rw [target49937]
    exact ⟨move49937, price17102⟩
  · unfold CheckedAddress
    rw [target49938]
    exact ⟨move49938, price17087⟩
  · unfold CheckedAddress
    rw [target49939]
    exact ⟨move49939, price17101⟩
  · unfold CheckedAddress
    rw [target49940]
    exact ⟨move49940, price17100⟩

end Levine.RankThreeLowCharts.Chart242
