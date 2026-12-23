import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49909 : moveTest 49909 = true := by kernel_check_true
private theorem target49909 : target (flat 49909) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49910 : moveTest 49910 = true := by kernel_check_true
private theorem target49910 : target (flat 49910) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49911 : moveTest 49911 = true := by kernel_check_true
private theorem target49911 : target (flat 49911) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49912 : moveTest 49912 = true := by kernel_check_true
private theorem target49912 : target (flat 49912) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49913 : moveTest 49913 = true := by kernel_check_true
private theorem target49913 : target (flat 49913) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49914 : moveTest 49914 = true := by kernel_check_true
private theorem target49914 : target (flat 49914) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49915 : moveTest 49915 = true := by kernel_check_true
private theorem target49915 : target (flat 49915) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49916 : moveTest 49916 = true := by kernel_check_true
private theorem target49916 : target (flat 49916) = 17098 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 49909 ≤ a) (hi : a < 49917) :
    CheckedAddress a := by
  have choice : a = 49909 ∨ a = 49910 ∨ a = 49911 ∨ a = 49912 ∨ a = 49913 ∨ a = 49914 ∨ a = 49915 ∨ a = 49916 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49909]
    exact ⟨move49909, price17092⟩
  · unfold CheckedAddress
    rw [target49910]
    exact ⟨move49910, price17098⟩
  · unfold CheckedAddress
    rw [target49911]
    exact ⟨move49911, price17098⟩
  · unfold CheckedAddress
    rw [target49912]
    exact ⟨move49912, price17094⟩
  · unfold CheckedAddress
    rw [target49913]
    exact ⟨move49913, price17096⟩
  · unfold CheckedAddress
    rw [target49914]
    exact ⟨move49914, price17092⟩
  · unfold CheckedAddress
    rw [target49915]
    exact ⟨move49915, price17098⟩
  · unfold CheckedAddress
    rw [target49916]
    exact ⟨move49916, price17098⟩

end Levine.RankThreeLowCharts.Chart242
