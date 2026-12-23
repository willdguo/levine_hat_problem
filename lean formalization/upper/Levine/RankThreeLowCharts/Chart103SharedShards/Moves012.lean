import Levine.RankThreeLowCharts.Chart103SharedShards.Input
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart103SharedShards.Prices014

namespace Levine.RankThreeLowCharts.Chart103
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move34314 : moveTest 34314 = true := by kernel_check_true
private theorem target34314 : target (flat 34314) = 10918 := of_decide_eq_true (by kernel_check_true)

private theorem move34315 : moveTest 34315 = true := by kernel_check_true
private theorem target34315 : target (flat 34315) = 10918 := of_decide_eq_true (by kernel_check_true)

private theorem move34316 : moveTest 34316 = true := by kernel_check_true
private theorem target34316 : target (flat 34316) = 10890 := of_decide_eq_true (by kernel_check_true)

private theorem move34317 : moveTest 34317 = true := by kernel_check_true
private theorem target34317 : target (flat 34317) = 10890 := of_decide_eq_true (by kernel_check_true)

private theorem move34318 : moveTest 34318 = true := by kernel_check_true
private theorem target34318 : target (flat 34318) = 10891 := of_decide_eq_true (by kernel_check_true)

private theorem move34319 : moveTest 34319 = true := by kernel_check_true
private theorem target34319 : target (flat 34319) = 10891 := of_decide_eq_true (by kernel_check_true)

private theorem move34320 : moveTest 34320 = true := by kernel_check_true
private theorem target34320 : target (flat 34320) = 10900 := of_decide_eq_true (by kernel_check_true)

private theorem move34321 : moveTest 34321 = true := by kernel_check_true
private theorem target34321 : target (flat 34321) = 10866 := of_decide_eq_true (by kernel_check_true)

private theorem move34322 : moveTest 34322 = true := by kernel_check_true
private theorem target34322 : target (flat 34322) = 10895 := of_decide_eq_true (by kernel_check_true)

private theorem move34323 : moveTest 34323 = true := by kernel_check_true
private theorem target34323 : target (flat 34323) = 10895 := of_decide_eq_true (by kernel_check_true)

private theorem move34324 : moveTest 34324 = true := by kernel_check_true
private theorem target34324 : target (flat 34324) = 10934 := of_decide_eq_true (by kernel_check_true)

private theorem move34325 : moveTest 34325 = true := by kernel_check_true
private theorem target34325 : target (flat 34325) = 10923 := of_decide_eq_true (by kernel_check_true)

private theorem move34326 : moveTest 34326 = true := by kernel_check_true
private theorem target34326 : target (flat 34326) = 10918 := of_decide_eq_true (by kernel_check_true)

private theorem move34327 : moveTest 34327 = true := by kernel_check_true
private theorem target34327 : target (flat 34327) = 10918 := of_decide_eq_true (by kernel_check_true)

private theorem move34328 : moveTest 34328 = true := by kernel_check_true
private theorem target34328 : target (flat 34328) = 10920 := of_decide_eq_true (by kernel_check_true)

private theorem move34329 : moveTest 34329 = true := by kernel_check_true
private theorem target34329 : target (flat 34329) = 10884 := of_decide_eq_true (by kernel_check_true)

theorem moves12 (a : ℕ) (lo : 34314 ≤ a) (hi : a < 34330) :
    CheckedAddress a := by
  have choice : a = 34314 ∨ a = 34315 ∨ a = 34316 ∨ a = 34317 ∨ a = 34318 ∨ a = 34319 ∨ a = 34320 ∨ a = 34321 ∨ a = 34322 ∨ a = 34323 ∨ a = 34324 ∨ a = 34325 ∨ a = 34326 ∨ a = 34327 ∨ a = 34328 ∨ a = 34329 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target34314]
    exact ⟨move34314, price10918⟩
  · unfold CheckedAddress
    rw [target34315]
    exact ⟨move34315, price10918⟩
  · unfold CheckedAddress
    rw [target34316]
    exact ⟨move34316, price10890⟩
  · unfold CheckedAddress
    rw [target34317]
    exact ⟨move34317, price10890⟩
  · unfold CheckedAddress
    rw [target34318]
    exact ⟨move34318, price10891⟩
  · unfold CheckedAddress
    rw [target34319]
    exact ⟨move34319, price10891⟩
  · unfold CheckedAddress
    rw [target34320]
    exact ⟨move34320, price10900⟩
  · unfold CheckedAddress
    rw [target34321]
    exact ⟨move34321, price10866⟩
  · unfold CheckedAddress
    rw [target34322]
    exact ⟨move34322, price10895⟩
  · unfold CheckedAddress
    rw [target34323]
    exact ⟨move34323, price10895⟩
  · unfold CheckedAddress
    rw [target34324]
    exact ⟨move34324, price10934⟩
  · unfold CheckedAddress
    rw [target34325]
    exact ⟨move34325, price10923⟩
  · unfold CheckedAddress
    rw [target34326]
    exact ⟨move34326, price10918⟩
  · unfold CheckedAddress
    rw [target34327]
    exact ⟨move34327, price10918⟩
  · unfold CheckedAddress
    rw [target34328]
    exact ⟨move34328, price10920⟩
  · unfold CheckedAddress
    rw [target34329]
    exact ⟨move34329, price10884⟩

end Levine.RankThreeLowCharts.Chart103
