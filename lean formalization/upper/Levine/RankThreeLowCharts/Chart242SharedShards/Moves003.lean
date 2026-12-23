import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices000
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices006
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49709 : moveTest 49709 = true := by kernel_check_true
private theorem target49709 : target (flat 49709) = 17082 := of_decide_eq_true (by kernel_check_true)

private theorem move49710 : moveTest 49710 = true := by kernel_check_true
private theorem target49710 : target (flat 49710) = 17080 := of_decide_eq_true (by kernel_check_true)

private theorem move49711 : moveTest 49711 = true := by kernel_check_true
private theorem target49711 : target (flat 49711) = 17081 := of_decide_eq_true (by kernel_check_true)

private theorem move49712 : moveTest 49712 = true := by kernel_check_true
private theorem target49712 : target (flat 49712) = 17093 := of_decide_eq_true (by kernel_check_true)

private theorem move49713 : moveTest 49713 = true := by kernel_check_true
private theorem target49713 : target (flat 49713) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49714 : moveTest 49714 = true := by kernel_check_true
private theorem target49714 : target (flat 49714) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49715 : moveTest 49715 = true := by kernel_check_true
private theorem target49715 : target (flat 49715) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49716 : moveTest 49716 = true := by kernel_check_true
private theorem target49716 : target (flat 49716) = 17086 := of_decide_eq_true (by kernel_check_true)

theorem moves3 (a : ℕ) (lo : 49709 ≤ a) (hi : a < 49717) :
    CheckedAddress a := by
  have choice : a = 49709 ∨ a = 49710 ∨ a = 49711 ∨ a = 49712 ∨ a = 49713 ∨ a = 49714 ∨ a = 49715 ∨ a = 49716 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49709]
    exact ⟨move49709, price17082⟩
  · unfold CheckedAddress
    rw [target49710]
    exact ⟨move49710, price17080⟩
  · unfold CheckedAddress
    rw [target49711]
    exact ⟨move49711, price17081⟩
  · unfold CheckedAddress
    rw [target49712]
    exact ⟨move49712, price17093⟩
  · unfold CheckedAddress
    rw [target49713]
    exact ⟨move49713, price17086⟩
  · unfold CheckedAddress
    rw [target49714]
    exact ⟨move49714, price17095⟩
  · unfold CheckedAddress
    rw [target49715]
    exact ⟨move49715, price17090⟩
  · unfold CheckedAddress
    rw [target49716]
    exact ⟨move49716, price17086⟩

end Levine.RankThreeLowCharts.Chart242
