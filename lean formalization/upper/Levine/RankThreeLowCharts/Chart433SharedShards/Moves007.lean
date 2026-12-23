import Levine.RankThreeLowCharts.Chart433SharedShards.Input
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices016
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices018
import Levine.RankThreeLowCharts.Chart433SharedShards.Prices021

namespace Levine.RankThreeLowCharts.Chart433
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move68998 : moveTest 68998 = true := by kernel_check_true
private theorem target68998 : target (flat 68998) = 24346 := of_decide_eq_true (by kernel_check_true)

private theorem move68999 : moveTest 68999 = true := by kernel_check_true
private theorem target68999 : target (flat 68999) = 24330 := of_decide_eq_true (by kernel_check_true)

private theorem move69000 : moveTest 69000 = true := by kernel_check_true
private theorem target69000 : target (flat 69000) = 24331 := of_decide_eq_true (by kernel_check_true)

private theorem move69001 : moveTest 69001 = true := by kernel_check_true
private theorem target69001 : target (flat 69001) = 24318 := of_decide_eq_true (by kernel_check_true)

private theorem move69002 : moveTest 69002 = true := by kernel_check_true
private theorem target69002 : target (flat 69002) = 24333 := of_decide_eq_true (by kernel_check_true)

private theorem move69003 : moveTest 69003 = true := by kernel_check_true
private theorem target69003 : target (flat 69003) = 24335 := of_decide_eq_true (by kernel_check_true)

private theorem move69004 : moveTest 69004 = true := by kernel_check_true
private theorem target69004 : target (flat 69004) = 24322 := of_decide_eq_true (by kernel_check_true)

private theorem move69005 : moveTest 69005 = true := by kernel_check_true
private theorem target69005 : target (flat 69005) = 24340 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 68998 ≤ a) (hi : a < 69006) :
    CheckedAddress a := by
  have choice : a = 68998 ∨ a = 68999 ∨ a = 69000 ∨ a = 69001 ∨ a = 69002 ∨ a = 69003 ∨ a = 69004 ∨ a = 69005 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target68998]
    exact ⟨move68998, price24346⟩
  · unfold CheckedAddress
    rw [target68999]
    exact ⟨move68999, price24330⟩
  · unfold CheckedAddress
    rw [target69000]
    exact ⟨move69000, price24331⟩
  · unfold CheckedAddress
    rw [target69001]
    exact ⟨move69001, price24318⟩
  · unfold CheckedAddress
    rw [target69002]
    exact ⟨move69002, price24333⟩
  · unfold CheckedAddress
    rw [target69003]
    exact ⟨move69003, price24335⟩
  · unfold CheckedAddress
    rw [target69004]
    exact ⟨move69004, price24322⟩
  · unfold CheckedAddress
    rw [target69005]
    exact ⟨move69005, price24340⟩

end Levine.RankThreeLowCharts.Chart433
