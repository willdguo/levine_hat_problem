import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49981 : moveTest 49981 = true := by kernel_check_true
private theorem target49981 : target (flat 49981) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49982 : moveTest 49982 = true := by kernel_check_true
private theorem target49982 : target (flat 49982) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49983 : moveTest 49983 = true := by kernel_check_true
private theorem target49983 : target (flat 49983) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49984 : moveTest 49984 = true := by kernel_check_true
private theorem target49984 : target (flat 49984) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49985 : moveTest 49985 = true := by kernel_check_true
private theorem target49985 : target (flat 49985) = 17092 := of_decide_eq_true (by kernel_check_true)

private theorem move49986 : moveTest 49986 = true := by kernel_check_true
private theorem target49986 : target (flat 49986) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49987 : moveTest 49987 = true := by kernel_check_true
private theorem target49987 : target (flat 49987) = 17094 := of_decide_eq_true (by kernel_check_true)

private theorem move49988 : moveTest 49988 = true := by kernel_check_true
private theorem target49988 : target (flat 49988) = 17087 := of_decide_eq_true (by kernel_check_true)

theorem moves37 (a : ℕ) (lo : 49981 ≤ a) (hi : a < 49989) :
    CheckedAddress a := by
  have choice : a = 49981 ∨ a = 49982 ∨ a = 49983 ∨ a = 49984 ∨ a = 49985 ∨ a = 49986 ∨ a = 49987 ∨ a = 49988 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49981]
    exact ⟨move49981, price17092⟩
  · unfold CheckedAddress
    rw [target49982]
    exact ⟨move49982, price17098⟩
  · unfold CheckedAddress
    rw [target49983]
    exact ⟨move49983, price17087⟩
  · unfold CheckedAddress
    rw [target49984]
    exact ⟨move49984, price17098⟩
  · unfold CheckedAddress
    rw [target49985]
    exact ⟨move49985, price17092⟩
  · unfold CheckedAddress
    rw [target49986]
    exact ⟨move49986, price17098⟩
  · unfold CheckedAddress
    rw [target49987]
    exact ⟨move49987, price17094⟩
  · unfold CheckedAddress
    rw [target49988]
    exact ⟨move49988, price17087⟩

end Levine.RankThreeLowCharts.Chart242
