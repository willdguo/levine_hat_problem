import Levine.RankThreeLowCharts.Chart364SharedShards.Input
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices001
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices003
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices004
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices005
import Levine.RankThreeLowCharts.Chart364SharedShards.Prices006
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

private theorem move62669 : moveTest 62669 = true := by kernel_check_true
private theorem target62669 : target (flat 62669) = 21250 := of_decide_eq_true (by kernel_check_true)

private theorem move62670 : moveTest 62670 = true := by kernel_check_true
private theorem target62670 : target (flat 62670) = 21228 := of_decide_eq_true (by kernel_check_true)

private theorem move62671 : moveTest 62671 = true := by kernel_check_true
private theorem target62671 : target (flat 62671) = 21226 := of_decide_eq_true (by kernel_check_true)

private theorem move62672 : moveTest 62672 = true := by kernel_check_true
private theorem target62672 : target (flat 62672) = 21192 := of_decide_eq_true (by kernel_check_true)

private theorem move62673 : moveTest 62673 = true := by kernel_check_true
private theorem target62673 : target (flat 62673) = 21207 := of_decide_eq_true (by kernel_check_true)

private theorem move62674 : moveTest 62674 = true := by kernel_check_true
private theorem target62674 : target (flat 62674) = 21192 := of_decide_eq_true (by kernel_check_true)

private theorem move62675 : moveTest 62675 = true := by kernel_check_true
private theorem target62675 : target (flat 62675) = 21223 := of_decide_eq_true (by kernel_check_true)

private theorem move62676 : moveTest 62676 = true := by kernel_check_true
private theorem target62676 : target (flat 62676) = 21214 := of_decide_eq_true (by kernel_check_true)

private theorem move62677 : moveTest 62677 = true := by kernel_check_true
private theorem target62677 : target (flat 62677) = 21219 := of_decide_eq_true (by kernel_check_true)

private theorem move62678 : moveTest 62678 = true := by kernel_check_true
private theorem target62678 : target (flat 62678) = 21249 := of_decide_eq_true (by kernel_check_true)

private theorem move62679 : moveTest 62679 = true := by kernel_check_true
private theorem target62679 : target (flat 62679) = 21249 := of_decide_eq_true (by kernel_check_true)

private theorem move62680 : moveTest 62680 = true := by kernel_check_true
private theorem target62680 : target (flat 62680) = 21251 := of_decide_eq_true (by kernel_check_true)

private theorem move62681 : moveTest 62681 = true := by kernel_check_true
private theorem target62681 : target (flat 62681) = 21237 := of_decide_eq_true (by kernel_check_true)

private theorem move62682 : moveTest 62682 = true := by kernel_check_true
private theorem target62682 : target (flat 62682) = 21233 := of_decide_eq_true (by kernel_check_true)

private theorem move62683 : moveTest 62683 = true := by kernel_check_true
private theorem target62683 : target (flat 62683) = 21230 := of_decide_eq_true (by kernel_check_true)

private theorem move62684 : moveTest 62684 = true := by kernel_check_true
private theorem target62684 : target (flat 62684) = 21241 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 62669 ≤ a) (hi : a < 62685) :
    CheckedAddress a := by
  have choice : a = 62669 ∨ a = 62670 ∨ a = 62671 ∨ a = 62672 ∨ a = 62673 ∨ a = 62674 ∨ a = 62675 ∨ a = 62676 ∨ a = 62677 ∨ a = 62678 ∨ a = 62679 ∨ a = 62680 ∨ a = 62681 ∨ a = 62682 ∨ a = 62683 ∨ a = 62684 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target62669]
    exact ⟨move62669, price21250⟩
  · unfold CheckedAddress
    rw [target62670]
    exact ⟨move62670, price21228⟩
  · unfold CheckedAddress
    rw [target62671]
    exact ⟨move62671, price21226⟩
  · unfold CheckedAddress
    rw [target62672]
    exact ⟨move62672, price21192⟩
  · unfold CheckedAddress
    rw [target62673]
    exact ⟨move62673, price21207⟩
  · unfold CheckedAddress
    rw [target62674]
    exact ⟨move62674, price21192⟩
  · unfold CheckedAddress
    rw [target62675]
    exact ⟨move62675, price21223⟩
  · unfold CheckedAddress
    rw [target62676]
    exact ⟨move62676, price21214⟩
  · unfold CheckedAddress
    rw [target62677]
    exact ⟨move62677, price21219⟩
  · unfold CheckedAddress
    rw [target62678]
    exact ⟨move62678, price21249⟩
  · unfold CheckedAddress
    rw [target62679]
    exact ⟨move62679, price21249⟩
  · unfold CheckedAddress
    rw [target62680]
    exact ⟨move62680, price21251⟩
  · unfold CheckedAddress
    rw [target62681]
    exact ⟨move62681, price21237⟩
  · unfold CheckedAddress
    rw [target62682]
    exact ⟨move62682, price21233⟩
  · unfold CheckedAddress
    rw [target62683]
    exact ⟨move62683, price21230⟩
  · unfold CheckedAddress
    rw [target62684]
    exact ⟨move62684, price21241⟩

end Levine.RankThreeLowCharts.Chart364
