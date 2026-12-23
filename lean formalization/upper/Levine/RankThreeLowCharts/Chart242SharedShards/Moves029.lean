import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49917 : moveTest 49917 = true := by kernel_check_true
private theorem target49917 : target (flat 49917) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49918 : moveTest 49918 = true := by kernel_check_true
private theorem target49918 : target (flat 49918) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49919 : moveTest 49919 = true := by kernel_check_true
private theorem target49919 : target (flat 49919) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49920 : moveTest 49920 = true := by kernel_check_true
private theorem target49920 : target (flat 49920) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49921 : moveTest 49921 = true := by kernel_check_true
private theorem target49921 : target (flat 49921) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49922 : moveTest 49922 = true := by kernel_check_true
private theorem target49922 : target (flat 49922) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49923 : moveTest 49923 = true := by kernel_check_true
private theorem target49923 : target (flat 49923) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49924 : moveTest 49924 = true := by kernel_check_true
private theorem target49924 : target (flat 49924) = 17096 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 49917 ≤ a) (hi : a < 49925) :
    CheckedAddress a := by
  have choice : a = 49917 ∨ a = 49918 ∨ a = 49919 ∨ a = 49920 ∨ a = 49921 ∨ a = 49922 ∨ a = 49923 ∨ a = 49924 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49917]
    exact ⟨move49917, price17096⟩
  · unfold CheckedAddress
    rw [target49918]
    exact ⟨move49918, price17096⟩
  · unfold CheckedAddress
    rw [target49919]
    exact ⟨move49919, price17096⟩
  · unfold CheckedAddress
    rw [target49920]
    exact ⟨move49920, price17096⟩
  · unfold CheckedAddress
    rw [target49921]
    exact ⟨move49921, price17098⟩
  · unfold CheckedAddress
    rw [target49922]
    exact ⟨move49922, price17092⟩
  · unfold CheckedAddress
    rw [target49923]
    exact ⟨move49923, price17098⟩
  · unfold CheckedAddress
    rw [target49924]
    exact ⟨move49924, price17096⟩

end Levine.RankThreeLowCharts.Chart242
