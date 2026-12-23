import Levine.RankThreeLowCharts.Chart306SharedShards.Input
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices012
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices013
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices014
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices015
import Levine.RankThreeLowCharts.Chart306SharedShards.Prices016

namespace Levine.RankThreeLowCharts.Chart306
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move59842 : moveTest 59842 = true := by kernel_check_true
private theorem target59842 : target (flat 59842) = 19865 := of_decide_eq_true (by kernel_check_true)

private theorem move59843 : moveTest 59843 = true := by kernel_check_true
private theorem target59843 : target (flat 59843) = 19851 := of_decide_eq_true (by kernel_check_true)

private theorem move59844 : moveTest 59844 = true := by kernel_check_true
private theorem target59844 : target (flat 59844) = 19904 := of_decide_eq_true (by kernel_check_true)

private theorem move59845 : moveTest 59845 = true := by kernel_check_true
private theorem target59845 : target (flat 59845) = 19878 := of_decide_eq_true (by kernel_check_true)

private theorem move59846 : moveTest 59846 = true := by kernel_check_true
private theorem target59846 : target (flat 59846) = 19843 := of_decide_eq_true (by kernel_check_true)

private theorem move59847 : moveTest 59847 = true := by kernel_check_true
private theorem target59847 : target (flat 59847) = 19892 := of_decide_eq_true (by kernel_check_true)

private theorem move59848 : moveTest 59848 = true := by kernel_check_true
private theorem target59848 : target (flat 59848) = 19865 := of_decide_eq_true (by kernel_check_true)

private theorem move59849 : moveTest 59849 = true := by kernel_check_true
private theorem target59849 : target (flat 59849) = 19906 := of_decide_eq_true (by kernel_check_true)

private theorem move59850 : moveTest 59850 = true := by kernel_check_true
private theorem target59850 : target (flat 59850) = 19895 := of_decide_eq_true (by kernel_check_true)

private theorem move59851 : moveTest 59851 = true := by kernel_check_true
private theorem target59851 : target (flat 59851) = 19845 := of_decide_eq_true (by kernel_check_true)

private theorem move59852 : moveTest 59852 = true := by kernel_check_true
private theorem target59852 : target (flat 59852) = 19894 := of_decide_eq_true (by kernel_check_true)

private theorem move59853 : moveTest 59853 = true := by kernel_check_true
private theorem target59853 : target (flat 59853) = 19867 := of_decide_eq_true (by kernel_check_true)

private theorem move59854 : moveTest 59854 = true := by kernel_check_true
private theorem target59854 : target (flat 59854) = 19895 := of_decide_eq_true (by kernel_check_true)

private theorem move59855 : moveTest 59855 = true := by kernel_check_true
private theorem target59855 : target (flat 59855) = 19882 := of_decide_eq_true (by kernel_check_true)

private theorem move59856 : moveTest 59856 = true := by kernel_check_true
private theorem target59856 : target (flat 59856) = 19882 := of_decide_eq_true (by kernel_check_true)

private theorem move59857 : moveTest 59857 = true := by kernel_check_true
private theorem target59857 : target (flat 59857) = 19909 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 59842 ≤ a) (hi : a < 59858) :
    CheckedAddress a := by
  have choice : a = 59842 ∨ a = 59843 ∨ a = 59844 ∨ a = 59845 ∨ a = 59846 ∨ a = 59847 ∨ a = 59848 ∨ a = 59849 ∨ a = 59850 ∨ a = 59851 ∨ a = 59852 ∨ a = 59853 ∨ a = 59854 ∨ a = 59855 ∨ a = 59856 ∨ a = 59857 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target59842]
    exact ⟨move59842, price19865⟩
  · unfold CheckedAddress
    rw [target59843]
    exact ⟨move59843, price19851⟩
  · unfold CheckedAddress
    rw [target59844]
    exact ⟨move59844, price19904⟩
  · unfold CheckedAddress
    rw [target59845]
    exact ⟨move59845, price19878⟩
  · unfold CheckedAddress
    rw [target59846]
    exact ⟨move59846, price19843⟩
  · unfold CheckedAddress
    rw [target59847]
    exact ⟨move59847, price19892⟩
  · unfold CheckedAddress
    rw [target59848]
    exact ⟨move59848, price19865⟩
  · unfold CheckedAddress
    rw [target59849]
    exact ⟨move59849, price19906⟩
  · unfold CheckedAddress
    rw [target59850]
    exact ⟨move59850, price19895⟩
  · unfold CheckedAddress
    rw [target59851]
    exact ⟨move59851, price19845⟩
  · unfold CheckedAddress
    rw [target59852]
    exact ⟨move59852, price19894⟩
  · unfold CheckedAddress
    rw [target59853]
    exact ⟨move59853, price19867⟩
  · unfold CheckedAddress
    rw [target59854]
    exact ⟨move59854, price19895⟩
  · unfold CheckedAddress
    rw [target59855]
    exact ⟨move59855, price19882⟩
  · unfold CheckedAddress
    rw [target59856]
    exact ⟨move59856, price19882⟩
  · unfold CheckedAddress
    rw [target59857]
    exact ⟨move59857, price19909⟩

end Levine.RankThreeLowCharts.Chart306
