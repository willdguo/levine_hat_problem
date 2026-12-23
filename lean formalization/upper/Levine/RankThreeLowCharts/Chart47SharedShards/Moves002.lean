import Levine.RankThreeLowCharts.Chart47SharedShards.Input
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices011
import Levine.RankThreeLowCharts.Chart47SharedShards.Prices012

namespace Levine.RankThreeLowCharts.Chart47
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move20048 : moveTest 20048 = true := by kernel_check_true
private theorem target20048 : target (flat 20048) = 3887 := of_decide_eq_true (by kernel_check_true)

private theorem move20049 : moveTest 20049 = true := by kernel_check_true
private theorem target20049 : target (flat 20049) = 3922 := of_decide_eq_true (by kernel_check_true)

private theorem move20050 : moveTest 20050 = true := by kernel_check_true
private theorem target20050 : target (flat 20050) = 3884 := of_decide_eq_true (by kernel_check_true)

private theorem move20051 : moveTest 20051 = true := by kernel_check_true
private theorem target20051 : target (flat 20051) = 3920 := of_decide_eq_true (by kernel_check_true)

private theorem move20052 : moveTest 20052 = true := by kernel_check_true
private theorem target20052 : target (flat 20052) = 3856 := of_decide_eq_true (by kernel_check_true)

private theorem move20053 : moveTest 20053 = true := by kernel_check_true
private theorem target20053 : target (flat 20053) = 3898 := of_decide_eq_true (by kernel_check_true)

private theorem move20054 : moveTest 20054 = true := by kernel_check_true
private theorem target20054 : target (flat 20054) = 3887 := of_decide_eq_true (by kernel_check_true)

private theorem move20055 : moveTest 20055 = true := by kernel_check_true
private theorem target20055 : target (flat 20055) = 3922 := of_decide_eq_true (by kernel_check_true)

private theorem move20056 : moveTest 20056 = true := by kernel_check_true
private theorem target20056 : target (flat 20056) = 3884 := of_decide_eq_true (by kernel_check_true)

private theorem move20057 : moveTest 20057 = true := by kernel_check_true
private theorem target20057 : target (flat 20057) = 3920 := of_decide_eq_true (by kernel_check_true)

private theorem move20058 : moveTest 20058 = true := by kernel_check_true
private theorem target20058 : target (flat 20058) = 3856 := of_decide_eq_true (by kernel_check_true)

private theorem move20059 : moveTest 20059 = true := by kernel_check_true
private theorem target20059 : target (flat 20059) = 3898 := of_decide_eq_true (by kernel_check_true)

private theorem move20060 : moveTest 20060 = true := by kernel_check_true
private theorem target20060 : target (flat 20060) = 3867 := of_decide_eq_true (by kernel_check_true)

private theorem move20061 : moveTest 20061 = true := by kernel_check_true
private theorem target20061 : target (flat 20061) = 3905 := of_decide_eq_true (by kernel_check_true)

private theorem move20062 : moveTest 20062 = true := by kernel_check_true
private theorem target20062 : target (flat 20062) = 3878 := of_decide_eq_true (by kernel_check_true)

private theorem move20063 : moveTest 20063 = true := by kernel_check_true
private theorem target20063 : target (flat 20063) = 3915 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 20048 ≤ a) (hi : a < 20064) :
    CheckedAddress a := by
  have choice : a = 20048 ∨ a = 20049 ∨ a = 20050 ∨ a = 20051 ∨ a = 20052 ∨ a = 20053 ∨ a = 20054 ∨ a = 20055 ∨ a = 20056 ∨ a = 20057 ∨ a = 20058 ∨ a = 20059 ∨ a = 20060 ∨ a = 20061 ∨ a = 20062 ∨ a = 20063 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target20048]
    exact ⟨move20048, price3887⟩
  · unfold CheckedAddress
    rw [target20049]
    exact ⟨move20049, price3922⟩
  · unfold CheckedAddress
    rw [target20050]
    exact ⟨move20050, price3884⟩
  · unfold CheckedAddress
    rw [target20051]
    exact ⟨move20051, price3920⟩
  · unfold CheckedAddress
    rw [target20052]
    exact ⟨move20052, price3856⟩
  · unfold CheckedAddress
    rw [target20053]
    exact ⟨move20053, price3898⟩
  · unfold CheckedAddress
    rw [target20054]
    exact ⟨move20054, price3887⟩
  · unfold CheckedAddress
    rw [target20055]
    exact ⟨move20055, price3922⟩
  · unfold CheckedAddress
    rw [target20056]
    exact ⟨move20056, price3884⟩
  · unfold CheckedAddress
    rw [target20057]
    exact ⟨move20057, price3920⟩
  · unfold CheckedAddress
    rw [target20058]
    exact ⟨move20058, price3856⟩
  · unfold CheckedAddress
    rw [target20059]
    exact ⟨move20059, price3898⟩
  · unfold CheckedAddress
    rw [target20060]
    exact ⟨move20060, price3867⟩
  · unfold CheckedAddress
    rw [target20061]
    exact ⟨move20061, price3905⟩
  · unfold CheckedAddress
    rw [target20062]
    exact ⟨move20062, price3878⟩
  · unfold CheckedAddress
    rw [target20063]
    exact ⟨move20063, price3915⟩

end Levine.RankThreeLowCharts.Chart47
