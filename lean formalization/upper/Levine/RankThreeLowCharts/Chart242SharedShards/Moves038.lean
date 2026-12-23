import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices011

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49989 : moveTest 49989 = true := by kernel_check_true
private theorem target49989 : target (flat 49989) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49990 : moveTest 49990 = true := by kernel_check_true
private theorem target49990 : target (flat 49990) = 17087 := of_decide_eq_true (by kernel_check_true)

private theorem move49991 : moveTest 49991 = true := by kernel_check_true
private theorem target49991 : target (flat 49991) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49992 : moveTest 49992 = true := by kernel_check_true
private theorem target49992 : target (flat 49992) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49993 : moveTest 49993 = true := by kernel_check_true
private theorem target49993 : target (flat 49993) = 17102 := of_decide_eq_true (by kernel_check_true)

private theorem move49994 : moveTest 49994 = true := by kernel_check_true
private theorem target49994 : target (flat 49994) = 17098 := of_decide_eq_true (by kernel_check_true)

private theorem move49995 : moveTest 49995 = true := by kernel_check_true
private theorem target49995 : target (flat 49995) = 17099 := of_decide_eq_true (by kernel_check_true)

private theorem move49996 : moveTest 49996 = true := by kernel_check_true
private theorem target49996 : target (flat 49996) = 17102 := of_decide_eq_true (by kernel_check_true)

theorem moves38 (a : ℕ) (lo : 49989 ≤ a) (hi : a < 49997) :
    CheckedAddress a := by
  have choice : a = 49989 ∨ a = 49990 ∨ a = 49991 ∨ a = 49992 ∨ a = 49993 ∨ a = 49994 ∨ a = 49995 ∨ a = 49996 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49989]
    exact ⟨move49989, price17087⟩
  · unfold CheckedAddress
    rw [target49990]
    exact ⟨move49990, price17087⟩
  · unfold CheckedAddress
    rw [target49991]
    exact ⟨move49991, price17098⟩
  · unfold CheckedAddress
    rw [target49992]
    exact ⟨move49992, price17099⟩
  · unfold CheckedAddress
    rw [target49993]
    exact ⟨move49993, price17102⟩
  · unfold CheckedAddress
    rw [target49994]
    exact ⟨move49994, price17098⟩
  · unfold CheckedAddress
    rw [target49995]
    exact ⟨move49995, price17099⟩
  · unfold CheckedAddress
    rw [target49996]
    exact ⟨move49996, price17102⟩

end Levine.RankThreeLowCharts.Chart242
