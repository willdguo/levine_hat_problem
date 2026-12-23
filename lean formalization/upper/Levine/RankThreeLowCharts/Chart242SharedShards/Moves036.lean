import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49973 : moveTest 49973 = true := by kernel_check_true
private theorem target49973 : target (flat 49973) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49974 : moveTest 49974 = true := by kernel_check_true
private theorem target49974 : target (flat 49974) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49975 : moveTest 49975 = true := by kernel_check_true
private theorem target49975 : target (flat 49975) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49976 : moveTest 49976 = true := by kernel_check_true
private theorem target49976 : target (flat 49976) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49977 : moveTest 49977 = true := by kernel_check_true
private theorem target49977 : target (flat 49977) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49978 : moveTest 49978 = true := by kernel_check_true
private theorem target49978 : target (flat 49978) = 17096 := of_decide_eq_true (by kernel_check_true)

private theorem move49979 : moveTest 49979 = true := by kernel_check_true
private theorem target49979 : target (flat 49979) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49980 : moveTest 49980 = true := by kernel_check_true
private theorem target49980 : target (flat 49980) = 17098 := of_decide_eq_true (by kernel_check_true)

theorem moves36 (a : ℕ) (lo : 49973 ≤ a) (hi : a < 49981) :
    CheckedAddress a := by
  have choice : a = 49973 ∨ a = 49974 ∨ a = 49975 ∨ a = 49976 ∨ a = 49977 ∨ a = 49978 ∨ a = 49979 ∨ a = 49980 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49973]
    exact ⟨move49973, price17098⟩
  · unfold CheckedAddress
    rw [target49974]
    exact ⟨move49974, price17098⟩
  · unfold CheckedAddress
    rw [target49975]
    exact ⟨move49975, price17096⟩
  · unfold CheckedAddress
    rw [target49976]
    exact ⟨move49976, price17096⟩
  · unfold CheckedAddress
    rw [target49977]
    exact ⟨move49977, price17094⟩
  · unfold CheckedAddress
    rw [target49978]
    exact ⟨move49978, price17096⟩
  · unfold CheckedAddress
    rw [target49979]
    exact ⟨move49979, price17094⟩
  · unfold CheckedAddress
    rw [target49980]
    exact ⟨move49980, price17098⟩

end Levine.RankThreeLowCharts.Chart242
