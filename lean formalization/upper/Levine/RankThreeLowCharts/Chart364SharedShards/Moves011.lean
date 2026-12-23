import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices007
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices008
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices009
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices010

namespace Levine.RankThreeLowCharts.Chart364
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move62701 : moveTest 62701 = true := by kernel_check_true
private theorem target62701 : target (flat 62701) = 21216 := of_decide_eq_true (by kernel_check_true)

private theorem move62702 : moveTest 62702 = true := by kernel_check_true
private theorem target62702 : target (flat 62702) = 21236 := of_decide_eq_true (by kernel_check_true)

private theorem move62703 : moveTest 62703 = true := by kernel_check_true
private theorem target62703 : target (flat 62703) = 21239 := of_decide_eq_true (by kernel_check_true)

private theorem move62704 : moveTest 62704 = true := by kernel_check_true
private theorem target62704 : target (flat 62704) = 21234 := of_decide_eq_true (by kernel_check_true)

private theorem move62705 : moveTest 62705 = true := by kernel_check_true
private theorem target62705 : target (flat 62705) = 21231 := of_decide_eq_true (by kernel_check_true)

private theorem move62706 : moveTest 62706 = true := by kernel_check_true
private theorem target62706 : target (flat 62706) = 21242 := of_decide_eq_true (by kernel_check_true)

private theorem move62707 : moveTest 62707 = true := by kernel_check_true
private theorem target62707 : target (flat 62707) = 21235 := of_decide_eq_true (by kernel_check_true)

private theorem move62708 : moveTest 62708 = true := by kernel_check_true
private theorem target62708 : target (flat 62708) = 21232 := of_decide_eq_true (by kernel_check_true)

private theorem move62709 : moveTest 62709 = true := by kernel_check_true
private theorem target62709 : target (flat 62709) = 21246 := of_decide_eq_true (by kernel_check_true)

private theorem move62710 : moveTest 62710 = true := by kernel_check_true
private theorem target62710 : target (flat 62710) = 21248 := of_decide_eq_true (by kernel_check_true)

private theorem move62711 : moveTest 62711 = true := by kernel_check_true
private theorem target62711 : target (flat 62711) = 21230 := of_decide_eq_true (by kernel_check_true)

private theorem move62712 : moveTest 62712 = true := by kernel_check_true
private theorem target62712 : target (flat 62712) = 21233 := of_decide_eq_true (by kernel_check_true)

private theorem move62713 : moveTest 62713 = true := by kernel_check_true
private theorem target62713 : target (flat 62713) = 21241 := of_decide_eq_true (by kernel_check_true)

private theorem move62714 : moveTest 62714 = true := by kernel_check_true
private theorem target62714 : target (flat 62714) = 21237 := of_decide_eq_true (by kernel_check_true)

private theorem move62715 : moveTest 62715 = true := by kernel_check_true
private theorem target62715 : target (flat 62715) = 21209 := of_decide_eq_true (by kernel_check_true)

private theorem move62716 : moveTest 62716 = true := by kernel_check_true
private theorem target62716 : target (flat 62716) = 21221 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 62701 ≤ a) (hi : a < 62717) :
    CheckedAddress a := by
  have choice : a = 62701 ∨ a = 62702 ∨ a = 62703 ∨ a = 62704 ∨ a = 62705 ∨ a = 62706 ∨ a = 62707 ∨ a = 62708 ∨ a = 62709 ∨ a = 62710 ∨ a = 62711 ∨ a = 62712 ∨ a = 62713 ∨ a = 62714 ∨ a = 62715 ∨ a = 62716 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62701]
    exact ⟨move62701, price21216⟩
  · unfold CheckedAddress
    rw [target62702]
    exact ⟨move62702, price21236⟩
  · unfold CheckedAddress
    rw [target62703]
    exact ⟨move62703, price21239⟩
  · unfold CheckedAddress
    rw [target62704]
    exact ⟨move62704, price21234⟩
  · unfold CheckedAddress
    rw [target62705]
    exact ⟨move62705, price21231⟩
  · unfold CheckedAddress
    rw [target62706]
    exact ⟨move62706, price21242⟩
  · unfold CheckedAddress
    rw [target62707]
    exact ⟨move62707, price21235⟩
  · unfold CheckedAddress
    rw [target62708]
    exact ⟨move62708, price21232⟩
  · unfold CheckedAddress
    rw [target62709]
    exact ⟨move62709, price21246⟩
  · unfold CheckedAddress
    rw [target62710]
    exact ⟨move62710, price21248⟩
  · unfold CheckedAddress
    rw [target62711]
    exact ⟨move62711, price21230⟩
  · unfold CheckedAddress
    rw [target62712]
    exact ⟨move62712, price21233⟩
  · unfold CheckedAddress
    rw [target62713]
    exact ⟨move62713, price21241⟩
  · unfold CheckedAddress
    rw [target62714]
    exact ⟨move62714, price21237⟩
  · unfold CheckedAddress
    rw [target62715]
    exact ⟨move62715, price21209⟩
  · unfold CheckedAddress
    rw [target62716]
    exact ⟨move62716, price21221⟩

end Levine.RankThreeLowCharts.Chart364
