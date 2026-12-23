import Levine.RankThreeLowCharts.Chart1349SharedShards.Input
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices010
import Levine.RankThreeLowCharts.Chart1349SharedShards.Prices019

namespace Levine.RankThreeLowCharts.Chart1349
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move113882 : moveTest 113882 = true := by kernel_check_true
private theorem target113882 : target (flat 113882) = 49504 := of_decide_eq_true (by kernel_check_true)

private theorem move113883 : moveTest 113883 = true := by kernel_check_true
private theorem target113883 : target (flat 113883) = 49510 := of_decide_eq_true (by kernel_check_true)

private theorem move113884 : moveTest 113884 = true := by kernel_check_true
private theorem target113884 : target (flat 113884) = 49517 := of_decide_eq_true (by kernel_check_true)

private theorem move113885 : moveTest 113885 = true := by kernel_check_true
private theorem target113885 : target (flat 113885) = 49536 := of_decide_eq_true (by kernel_check_true)

private theorem move113886 : moveTest 113886 = true := by kernel_check_true
private theorem target113886 : target (flat 113886) = 49519 := of_decide_eq_true (by kernel_check_true)

private theorem move113887 : moveTest 113887 = true := by kernel_check_true
private theorem target113887 : target (flat 113887) = 49507 := of_decide_eq_true (by kernel_check_true)

private theorem move113888 : moveTest 113888 = true := by kernel_check_true
private theorem target113888 : target (flat 113888) = 49502 := of_decide_eq_true (by kernel_check_true)

private theorem move113889 : moveTest 113889 = true := by kernel_check_true
private theorem target113889 : target (flat 113889) = 49506 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 113882 ≤ a) (hi : a < 113890) :
    CheckedAddress a := by
  have choice : a = 113882 ∨ a = 113883 ∨ a = 113884 ∨ a = 113885 ∨ a = 113886 ∨ a = 113887 ∨ a = 113888 ∨ a = 113889 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target113882]
    exact ⟨move113882, price49504⟩
  · unfold CheckedAddress
    rw [target113883]
    exact ⟨move113883, price49510⟩
  · unfold CheckedAddress
    rw [target113884]
    exact ⟨move113884, price49517⟩
  · unfold CheckedAddress
    rw [target113885]
    exact ⟨move113885, price49536⟩
  · unfold CheckedAddress
    rw [target113886]
    exact ⟨move113886, price49519⟩
  · unfold CheckedAddress
    rw [target113887]
    exact ⟨move113887, price49507⟩
  · unfold CheckedAddress
    rw [target113888]
    exact ⟨move113888, price49502⟩
  · unfold CheckedAddress
    rw [target113889]
    exact ⟨move113889, price49506⟩

end Levine.RankThreeLowCharts.Chart1349
