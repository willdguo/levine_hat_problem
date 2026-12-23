import Levine.RankThreeLowCharts.Chart242SharedShards.Input
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices002
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart242SharedShards.Prices008

namespace Levine.RankThreeLowCharts.Chart242
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move49701 : moveTest 49701 = true := by kernel_check_true
private theorem target49701 : target (flat 49701) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49702 : moveTest 49702 = true := by kernel_check_true
private theorem target49702 : target (flat 49702) = 17095 := of_decide_eq_true (by kernel_check_true)

private theorem move49703 : moveTest 49703 = true := by kernel_check_true
private theorem target49703 : target (flat 49703) = 17089 := of_decide_eq_true (by kernel_check_true)

private theorem move49704 : moveTest 49704 = true := by kernel_check_true
private theorem target49704 : target (flat 49704) = 17097 := of_decide_eq_true (by kernel_check_true)

private theorem move49705 : moveTest 49705 = true := by kernel_check_true
private theorem target49705 : target (flat 49705) = 17090 := of_decide_eq_true (by kernel_check_true)

private theorem move49706 : moveTest 49706 = true := by kernel_check_true
private theorem target49706 : target (flat 49706) = 17086 := of_decide_eq_true (by kernel_check_true)

private theorem move49707 : moveTest 49707 = true := by kernel_check_true
private theorem target49707 : target (flat 49707) = 17085 := of_decide_eq_true (by kernel_check_true)

private theorem move49708 : moveTest 49708 = true := by kernel_check_true
private theorem target49708 : target (flat 49708) = 17085 := of_decide_eq_true (by kernel_check_true)

theorem moves2 (a : ℕ) (lo : 49701 ≤ a) (hi : a < 49709) :
    CheckedAddress a := by
  have choice : a = 49701 ∨ a = 49702 ∨ a = 49703 ∨ a = 49704 ∨ a = 49705 ∨ a = 49706 ∨ a = 49707 ∨ a = 49708 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target49701]
    exact ⟨move49701, price17097⟩
  · unfold CheckedAddress
    rw [target49702]
    exact ⟨move49702, price17095⟩
  · unfold CheckedAddress
    rw [target49703]
    exact ⟨move49703, price17089⟩
  · unfold CheckedAddress
    rw [target49704]
    exact ⟨move49704, price17097⟩
  · unfold CheckedAddress
    rw [target49705]
    exact ⟨move49705, price17090⟩
  · unfold CheckedAddress
    rw [target49706]
    exact ⟨move49706, price17086⟩
  · unfold CheckedAddress
    rw [target49707]
    exact ⟨move49707, price17085⟩
  · unfold CheckedAddress
    rw [target49708]
    exact ⟨move49708, price17085⟩

end Levine.RankThreeLowCharts.Chart242
