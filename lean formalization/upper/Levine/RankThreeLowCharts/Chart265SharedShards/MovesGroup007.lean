import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55645 : moveTest 55645 = true := by kernel_check_true
private theorem target55645 : target (flat 55645) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55646 : moveTest 55646 = true := by kernel_check_true
private theorem target55646 : target (flat 55646) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55647 : moveTest 55647 = true := by kernel_check_true
private theorem target55647 : target (flat 55647) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55648 : moveTest 55648 = true := by kernel_check_true
private theorem target55648 : target (flat 55648) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55649 : moveTest 55649 = true := by kernel_check_true
private theorem target55649 : target (flat 55649) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55650 : moveTest 55650 = true := by kernel_check_true
private theorem target55650 : target (flat 55650) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55651 : moveTest 55651 = true := by kernel_check_true
private theorem target55651 : target (flat 55651) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55652 : moveTest 55652 = true := by kernel_check_true
private theorem target55652 : target (flat 55652) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55653 : moveTest 55653 = true := by kernel_check_true
private theorem target55653 : target (flat 55653) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55654 : moveTest 55654 = true := by kernel_check_true
private theorem target55654 : target (flat 55654) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55655 : moveTest 55655 = true := by kernel_check_true
private theorem target55655 : target (flat 55655) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55656 : moveTest 55656 = true := by kernel_check_true
private theorem target55656 : target (flat 55656) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55657 : moveTest 55657 = true := by kernel_check_true
private theorem target55657 : target (flat 55657) = 18283 := of_decide_eq_true (by kernel_check_true)

private theorem move55658 : moveTest 55658 = true := by kernel_check_true
private theorem target55658 : target (flat 55658) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55659 : moveTest 55659 = true := by kernel_check_true
private theorem target55659 : target (flat 55659) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55660 : moveTest 55660 = true := by kernel_check_true
private theorem target55660 : target (flat 55660) = 18263 := of_decide_eq_true (by kernel_check_true)

theorem moves28 (a : ℕ) (lo : 55645 ≤ a) (hi : a < 55661) :
    CheckedAddress a := by
  have choice : a = 55645 ∨ a = 55646 ∨ a = 55647 ∨ a = 55648 ∨ a = 55649 ∨ a = 55650 ∨ a = 55651 ∨ a = 55652 ∨ a = 55653 ∨ a = 55654 ∨ a = 55655 ∨ a = 55656 ∨ a = 55657 ∨ a = 55658 ∨ a = 55659 ∨ a = 55660 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55645]
    exact ⟨move55645, price18275⟩
  · unfold CheckedAddress
    rw [target55646]
    exact ⟨move55646, price18269⟩
  · unfold CheckedAddress
    rw [target55647]
    exact ⟨move55647, price18272⟩
  · unfold CheckedAddress
    rw [target55648]
    exact ⟨move55648, price18272⟩
  · unfold CheckedAddress
    rw [target55649]
    exact ⟨move55649, price18269⟩
  · unfold CheckedAddress
    rw [target55650]
    exact ⟨move55650, price18266⟩
  · unfold CheckedAddress
    rw [target55651]
    exact ⟨move55651, price18277⟩
  · unfold CheckedAddress
    rw [target55652]
    exact ⟨move55652, price18275⟩
  · unfold CheckedAddress
    rw [target55653]
    exact ⟨move55653, price18274⟩
  · unfold CheckedAddress
    rw [target55654]
    exact ⟨move55654, price18263⟩
  · unfold CheckedAddress
    rw [target55655]
    exact ⟨move55655, price18263⟩
  · unfold CheckedAddress
    rw [target55656]
    exact ⟨move55656, price18274⟩
  · unfold CheckedAddress
    rw [target55657]
    exact ⟨move55657, price18283⟩
  · unfold CheckedAddress
    rw [target55658]
    exact ⟨move55658, price18274⟩
  · unfold CheckedAddress
    rw [target55659]
    exact ⟨move55659, price18263⟩
  · unfold CheckedAddress
    rw [target55660]
    exact ⟨move55660, price18263⟩

private theorem move55661 : moveTest 55661 = true := by kernel_check_true
private theorem target55661 : target (flat 55661) = 18283 := of_decide_eq_true (by kernel_check_true)

private theorem move55662 : moveTest 55662 = true := by kernel_check_true
private theorem target55662 : target (flat 55662) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55663 : moveTest 55663 = true := by kernel_check_true
private theorem target55663 : target (flat 55663) = 18283 := of_decide_eq_true (by kernel_check_true)

private theorem move55664 : moveTest 55664 = true := by kernel_check_true
private theorem target55664 : target (flat 55664) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55665 : moveTest 55665 = true := by kernel_check_true
private theorem target55665 : target (flat 55665) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55666 : moveTest 55666 = true := by kernel_check_true
private theorem target55666 : target (flat 55666) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55667 : moveTest 55667 = true := by kernel_check_true
private theorem target55667 : target (flat 55667) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55668 : moveTest 55668 = true := by kernel_check_true
private theorem target55668 : target (flat 55668) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55669 : moveTest 55669 = true := by kernel_check_true
private theorem target55669 : target (flat 55669) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55670 : moveTest 55670 = true := by kernel_check_true
private theorem target55670 : target (flat 55670) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55671 : moveTest 55671 = true := by kernel_check_true
private theorem target55671 : target (flat 55671) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55672 : moveTest 55672 = true := by kernel_check_true
private theorem target55672 : target (flat 55672) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55673 : moveTest 55673 = true := by kernel_check_true
private theorem target55673 : target (flat 55673) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55674 : moveTest 55674 = true := by kernel_check_true
private theorem target55674 : target (flat 55674) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55675 : moveTest 55675 = true := by kernel_check_true
private theorem target55675 : target (flat 55675) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55676 : moveTest 55676 = true := by kernel_check_true
private theorem target55676 : target (flat 55676) = 18277 := of_decide_eq_true (by kernel_check_true)

theorem moves29 (a : ℕ) (lo : 55661 ≤ a) (hi : a < 55677) :
    CheckedAddress a := by
  have choice : a = 55661 ∨ a = 55662 ∨ a = 55663 ∨ a = 55664 ∨ a = 55665 ∨ a = 55666 ∨ a = 55667 ∨ a = 55668 ∨ a = 55669 ∨ a = 55670 ∨ a = 55671 ∨ a = 55672 ∨ a = 55673 ∨ a = 55674 ∨ a = 55675 ∨ a = 55676 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55661]
    exact ⟨move55661, price18283⟩
  · unfold CheckedAddress
    rw [target55662]
    exact ⟨move55662, price18274⟩
  · unfold CheckedAddress
    rw [target55663]
    exact ⟨move55663, price18283⟩
  · unfold CheckedAddress
    rw [target55664]
    exact ⟨move55664, price18263⟩
  · unfold CheckedAddress
    rw [target55665]
    exact ⟨move55665, price18274⟩
  · unfold CheckedAddress
    rw [target55666]
    exact ⟨move55666, price18263⟩
  · unfold CheckedAddress
    rw [target55667]
    exact ⟨move55667, price18274⟩
  · unfold CheckedAddress
    rw [target55668]
    exact ⟨move55668, price18275⟩
  · unfold CheckedAddress
    rw [target55669]
    exact ⟨move55669, price18269⟩
  · unfold CheckedAddress
    rw [target55670]
    exact ⟨move55670, price18277⟩
  · unfold CheckedAddress
    rw [target55671]
    exact ⟨move55671, price18272⟩
  · unfold CheckedAddress
    rw [target55672]
    exact ⟨move55672, price18266⟩
  · unfold CheckedAddress
    rw [target55673]
    exact ⟨move55673, price18275⟩
  · unfold CheckedAddress
    rw [target55674]
    exact ⟨move55674, price18269⟩
  · unfold CheckedAddress
    rw [target55675]
    exact ⟨move55675, price18272⟩
  · unfold CheckedAddress
    rw [target55676]
    exact ⟨move55676, price18277⟩

private theorem move55677 : moveTest 55677 = true := by kernel_check_true
private theorem target55677 : target (flat 55677) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55678 : moveTest 55678 = true := by kernel_check_true
private theorem target55678 : target (flat 55678) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55679 : moveTest 55679 = true := by kernel_check_true
private theorem target55679 : target (flat 55679) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55680 : moveTest 55680 = true := by kernel_check_true
private theorem target55680 : target (flat 55680) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55681 : moveTest 55681 = true := by kernel_check_true
private theorem target55681 : target (flat 55681) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55682 : moveTest 55682 = true := by kernel_check_true
private theorem target55682 : target (flat 55682) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55683 : moveTest 55683 = true := by kernel_check_true
private theorem target55683 : target (flat 55683) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55684 : moveTest 55684 = true := by kernel_check_true
private theorem target55684 : target (flat 55684) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55685 : moveTest 55685 = true := by kernel_check_true
private theorem target55685 : target (flat 55685) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55686 : moveTest 55686 = true := by kernel_check_true
private theorem target55686 : target (flat 55686) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55687 : moveTest 55687 = true := by kernel_check_true
private theorem target55687 : target (flat 55687) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55688 : moveTest 55688 = true := by kernel_check_true
private theorem target55688 : target (flat 55688) = 18283 := of_decide_eq_true (by kernel_check_true)

private theorem move55689 : moveTest 55689 = true := by kernel_check_true
private theorem target55689 : target (flat 55689) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55690 : moveTest 55690 = true := by kernel_check_true
private theorem target55690 : target (flat 55690) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55691 : moveTest 55691 = true := by kernel_check_true
private theorem target55691 : target (flat 55691) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55692 : moveTest 55692 = true := by kernel_check_true
private theorem target55692 : target (flat 55692) = 18274 := of_decide_eq_true (by kernel_check_true)

theorem moves30 (a : ℕ) (lo : 55677 ≤ a) (hi : a < 55693) :
    CheckedAddress a := by
  have choice : a = 55677 ∨ a = 55678 ∨ a = 55679 ∨ a = 55680 ∨ a = 55681 ∨ a = 55682 ∨ a = 55683 ∨ a = 55684 ∨ a = 55685 ∨ a = 55686 ∨ a = 55687 ∨ a = 55688 ∨ a = 55689 ∨ a = 55690 ∨ a = 55691 ∨ a = 55692 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55677]
    exact ⟨move55677, price18266⟩
  · unfold CheckedAddress
    rw [target55678]
    exact ⟨move55678, price18266⟩
  · unfold CheckedAddress
    rw [target55679]
    exact ⟨move55679, price18272⟩
  · unfold CheckedAddress
    rw [target55680]
    exact ⟨move55680, price18269⟩
  · unfold CheckedAddress
    rw [target55681]
    exact ⟨move55681, price18277⟩
  · unfold CheckedAddress
    rw [target55682]
    exact ⟨move55682, price18275⟩
  · unfold CheckedAddress
    rw [target55683]
    exact ⟨move55683, price18272⟩
  · unfold CheckedAddress
    rw [target55684]
    exact ⟨move55684, price18269⟩
  · unfold CheckedAddress
    rw [target55685]
    exact ⟨move55685, price18266⟩
  · unfold CheckedAddress
    rw [target55686]
    exact ⟨move55686, price18277⟩
  · unfold CheckedAddress
    rw [target55687]
    exact ⟨move55687, price18275⟩
  · unfold CheckedAddress
    rw [target55688]
    exact ⟨move55688, price18283⟩
  · unfold CheckedAddress
    rw [target55689]
    exact ⟨move55689, price18263⟩
  · unfold CheckedAddress
    rw [target55690]
    exact ⟨move55690, price18274⟩
  · unfold CheckedAddress
    rw [target55691]
    exact ⟨move55691, price18263⟩
  · unfold CheckedAddress
    rw [target55692]
    exact ⟨move55692, price18274⟩

private theorem move55693 : moveTest 55693 = true := by kernel_check_true
private theorem target55693 : target (flat 55693) = 18284 := of_decide_eq_true (by kernel_check_true)

private theorem move55694 : moveTest 55694 = true := by kernel_check_true
private theorem target55694 : target (flat 55694) = 18262 := of_decide_eq_true (by kernel_check_true)

private theorem move55695 : moveTest 55695 = true := by kernel_check_true
private theorem target55695 : target (flat 55695) = 18262 := of_decide_eq_true (by kernel_check_true)

private theorem move55696 : moveTest 55696 = true := by kernel_check_true
private theorem target55696 : target (flat 55696) = 18257 := of_decide_eq_true (by kernel_check_true)

private theorem move55697 : moveTest 55697 = true := by kernel_check_true
private theorem target55697 : target (flat 55697) = 18259 := of_decide_eq_true (by kernel_check_true)

private theorem move55698 : moveTest 55698 = true := by kernel_check_true
private theorem target55698 : target (flat 55698) = 18282 := of_decide_eq_true (by kernel_check_true)

private theorem move55699 : moveTest 55699 = true := by kernel_check_true
private theorem target55699 : target (flat 55699) = 18261 := of_decide_eq_true (by kernel_check_true)

private theorem move55700 : moveTest 55700 = true := by kernel_check_true
private theorem target55700 : target (flat 55700) = 18282 := of_decide_eq_true (by kernel_check_true)

private theorem move55701 : moveTest 55701 = true := by kernel_check_true
private theorem target55701 : target (flat 55701) = 18285 := of_decide_eq_true (by kernel_check_true)

private theorem move55702 : moveTest 55702 = true := by kernel_check_true
private theorem target55702 : target (flat 55702) = 18278 := of_decide_eq_true (by kernel_check_true)

private theorem move55703 : moveTest 55703 = true := by kernel_check_true
private theorem target55703 : target (flat 55703) = 18259 := of_decide_eq_true (by kernel_check_true)

private theorem move55704 : moveTest 55704 = true := by kernel_check_true
private theorem target55704 : target (flat 55704) = 18258 := of_decide_eq_true (by kernel_check_true)

private theorem move55705 : moveTest 55705 = true := by kernel_check_true
private theorem target55705 : target (flat 55705) = 18285 := of_decide_eq_true (by kernel_check_true)

private theorem move55706 : moveTest 55706 = true := by kernel_check_true
private theorem target55706 : target (flat 55706) = 18256 := of_decide_eq_true (by kernel_check_true)

private theorem move55707 : moveTest 55707 = true := by kernel_check_true
private theorem target55707 : target (flat 55707) = 18261 := of_decide_eq_true (by kernel_check_true)

private theorem move55708 : moveTest 55708 = true := by kernel_check_true
private theorem target55708 : target (flat 55708) = 18256 := of_decide_eq_true (by kernel_check_true)

theorem moves31 (a : ℕ) (lo : 55693 ≤ a) (hi : a < 55709) :
    CheckedAddress a := by
  have choice : a = 55693 ∨ a = 55694 ∨ a = 55695 ∨ a = 55696 ∨ a = 55697 ∨ a = 55698 ∨ a = 55699 ∨ a = 55700 ∨ a = 55701 ∨ a = 55702 ∨ a = 55703 ∨ a = 55704 ∨ a = 55705 ∨ a = 55706 ∨ a = 55707 ∨ a = 55708 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55693]
    exact ⟨move55693, price18284⟩
  · unfold CheckedAddress
    rw [target55694]
    exact ⟨move55694, price18262⟩
  · unfold CheckedAddress
    rw [target55695]
    exact ⟨move55695, price18262⟩
  · unfold CheckedAddress
    rw [target55696]
    exact ⟨move55696, price18257⟩
  · unfold CheckedAddress
    rw [target55697]
    exact ⟨move55697, price18259⟩
  · unfold CheckedAddress
    rw [target55698]
    exact ⟨move55698, price18282⟩
  · unfold CheckedAddress
    rw [target55699]
    exact ⟨move55699, price18261⟩
  · unfold CheckedAddress
    rw [target55700]
    exact ⟨move55700, price18282⟩
  · unfold CheckedAddress
    rw [target55701]
    exact ⟨move55701, price18285⟩
  · unfold CheckedAddress
    rw [target55702]
    exact ⟨move55702, price18278⟩
  · unfold CheckedAddress
    rw [target55703]
    exact ⟨move55703, price18259⟩
  · unfold CheckedAddress
    rw [target55704]
    exact ⟨move55704, price18258⟩
  · unfold CheckedAddress
    rw [target55705]
    exact ⟨move55705, price18285⟩
  · unfold CheckedAddress
    rw [target55706]
    exact ⟨move55706, price18256⟩
  · unfold CheckedAddress
    rw [target55707]
    exact ⟨move55707, price18261⟩
  · unfold CheckedAddress
    rw [target55708]
    exact ⟨move55708, price18256⟩

end Levine.RankThreeLowCharts.Chart265
