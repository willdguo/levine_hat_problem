import Levine.RankThreeLowCharts.Chart476SharedShards.Input
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup005
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup006

namespace Levine.RankThreeLowCharts.Chart476
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move76652 : moveTest 76652 = true := by kernel_check_true
private theorem target76652 : target (flat 76652) = 29158 := of_decide_eq_true (by kernel_check_true)

private theorem move76653 : moveTest 76653 = true := by kernel_check_true
private theorem target76653 : target (flat 76653) = 29124 := of_decide_eq_true (by kernel_check_true)

private theorem move76654 : moveTest 76654 = true := by kernel_check_true
private theorem target76654 : target (flat 76654) = 29156 := of_decide_eq_true (by kernel_check_true)

private theorem move76655 : moveTest 76655 = true := by kernel_check_true
private theorem target76655 : target (flat 76655) = 29157 := of_decide_eq_true (by kernel_check_true)

private theorem move76656 : moveTest 76656 = true := by kernel_check_true
private theorem target76656 : target (flat 76656) = 29123 := of_decide_eq_true (by kernel_check_true)

private theorem move76657 : moveTest 76657 = true := by kernel_check_true
private theorem target76657 : target (flat 76657) = 29154 := of_decide_eq_true (by kernel_check_true)

private theorem move76658 : moveTest 76658 = true := by kernel_check_true
private theorem target76658 : target (flat 76658) = 29095 := of_decide_eq_true (by kernel_check_true)

private theorem move76659 : moveTest 76659 = true := by kernel_check_true
private theorem target76659 : target (flat 76659) = 29067 := of_decide_eq_true (by kernel_check_true)

private theorem move76660 : moveTest 76660 = true := by kernel_check_true
private theorem target76660 : target (flat 76660) = 29150 := of_decide_eq_true (by kernel_check_true)

private theorem move76661 : moveTest 76661 = true := by kernel_check_true
private theorem target76661 : target (flat 76661) = 29130 := of_decide_eq_true (by kernel_check_true)

private theorem move76662 : moveTest 76662 = true := by kernel_check_true
private theorem target76662 : target (flat 76662) = 29094 := of_decide_eq_true (by kernel_check_true)

private theorem move76663 : moveTest 76663 = true := by kernel_check_true
private theorem target76663 : target (flat 76663) = 29066 := of_decide_eq_true (by kernel_check_true)

private theorem move76664 : moveTest 76664 = true := by kernel_check_true
private theorem target76664 : target (flat 76664) = 29092 := of_decide_eq_true (by kernel_check_true)

private theorem move76665 : moveTest 76665 = true := by kernel_check_true
private theorem target76665 : target (flat 76665) = 29149 := of_decide_eq_true (by kernel_check_true)

private theorem move76666 : moveTest 76666 = true := by kernel_check_true
private theorem target76666 : target (flat 76666) = 29166 := of_decide_eq_true (by kernel_check_true)

private theorem move76667 : moveTest 76667 = true := by kernel_check_true
private theorem target76667 : target (flat 76667) = 29129 := of_decide_eq_true (by kernel_check_true)

theorem moves8 (a : ℕ) (lo : 76652 ≤ a) (hi : a < 76668) :
    CheckedAddress a := by
  have choice : a = 76652 ∨ a = 76653 ∨ a = 76654 ∨ a = 76655 ∨ a = 76656 ∨ a = 76657 ∨ a = 76658 ∨ a = 76659 ∨ a = 76660 ∨ a = 76661 ∨ a = 76662 ∨ a = 76663 ∨ a = 76664 ∨ a = 76665 ∨ a = 76666 ∨ a = 76667 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76652]
    exact ⟨move76652, price29158⟩
  · unfold CheckedAddress
    rw [target76653]
    exact ⟨move76653, price29124⟩
  · unfold CheckedAddress
    rw [target76654]
    exact ⟨move76654, price29156⟩
  · unfold CheckedAddress
    rw [target76655]
    exact ⟨move76655, price29157⟩
  · unfold CheckedAddress
    rw [target76656]
    exact ⟨move76656, price29123⟩
  · unfold CheckedAddress
    rw [target76657]
    exact ⟨move76657, price29154⟩
  · unfold CheckedAddress
    rw [target76658]
    exact ⟨move76658, price29095⟩
  · unfold CheckedAddress
    rw [target76659]
    exact ⟨move76659, price29067⟩
  · unfold CheckedAddress
    rw [target76660]
    exact ⟨move76660, price29150⟩
  · unfold CheckedAddress
    rw [target76661]
    exact ⟨move76661, price29130⟩
  · unfold CheckedAddress
    rw [target76662]
    exact ⟨move76662, price29094⟩
  · unfold CheckedAddress
    rw [target76663]
    exact ⟨move76663, price29066⟩
  · unfold CheckedAddress
    rw [target76664]
    exact ⟨move76664, price29092⟩
  · unfold CheckedAddress
    rw [target76665]
    exact ⟨move76665, price29149⟩
  · unfold CheckedAddress
    rw [target76666]
    exact ⟨move76666, price29166⟩
  · unfold CheckedAddress
    rw [target76667]
    exact ⟨move76667, price29129⟩

private theorem move76668 : moveTest 76668 = true := by kernel_check_true
private theorem target76668 : target (flat 76668) = 29165 := of_decide_eq_true (by kernel_check_true)

private theorem move76669 : moveTest 76669 = true := by kernel_check_true
private theorem target76669 : target (flat 76669) = 29127 := of_decide_eq_true (by kernel_check_true)

private theorem move76670 : moveTest 76670 = true := by kernel_check_true
private theorem target76670 : target (flat 76670) = 29162 := of_decide_eq_true (by kernel_check_true)

private theorem move76671 : moveTest 76671 = true := by kernel_check_true
private theorem target76671 : target (flat 76671) = 29072 := of_decide_eq_true (by kernel_check_true)

private theorem move76672 : moveTest 76672 = true := by kernel_check_true
private theorem target76672 : target (flat 76672) = 29075 := of_decide_eq_true (by kernel_check_true)

private theorem move76673 : moveTest 76673 = true := by kernel_check_true
private theorem target76673 : target (flat 76673) = 29082 := of_decide_eq_true (by kernel_check_true)

private theorem move76674 : moveTest 76674 = true := by kernel_check_true
private theorem target76674 : target (flat 76674) = 29084 := of_decide_eq_true (by kernel_check_true)

private theorem move76675 : moveTest 76675 = true := by kernel_check_true
private theorem target76675 : target (flat 76675) = 29083 := of_decide_eq_true (by kernel_check_true)

private theorem move76676 : moveTest 76676 = true := by kernel_check_true
private theorem target76676 : target (flat 76676) = 29085 := of_decide_eq_true (by kernel_check_true)

private theorem move76677 : moveTest 76677 = true := by kernel_check_true
private theorem target76677 : target (flat 76677) = 29073 := of_decide_eq_true (by kernel_check_true)

private theorem move76678 : moveTest 76678 = true := by kernel_check_true
private theorem target76678 : target (flat 76678) = 29060 := of_decide_eq_true (by kernel_check_true)

private theorem move76679 : moveTest 76679 = true := by kernel_check_true
private theorem target76679 : target (flat 76679) = 29116 := of_decide_eq_true (by kernel_check_true)

private theorem move76680 : moveTest 76680 = true := by kernel_check_true
private theorem target76680 : target (flat 76680) = 29117 := of_decide_eq_true (by kernel_check_true)

private theorem move76681 : moveTest 76681 = true := by kernel_check_true
private theorem target76681 : target (flat 76681) = 29076 := of_decide_eq_true (by kernel_check_true)

private theorem move76682 : moveTest 76682 = true := by kernel_check_true
private theorem target76682 : target (flat 76682) = 29062 := of_decide_eq_true (by kernel_check_true)

private theorem move76683 : moveTest 76683 = true := by kernel_check_true
private theorem target76683 : target (flat 76683) = 29145 := of_decide_eq_true (by kernel_check_true)

theorem moves9 (a : ℕ) (lo : 76668 ≤ a) (hi : a < 76684) :
    CheckedAddress a := by
  have choice : a = 76668 ∨ a = 76669 ∨ a = 76670 ∨ a = 76671 ∨ a = 76672 ∨ a = 76673 ∨ a = 76674 ∨ a = 76675 ∨ a = 76676 ∨ a = 76677 ∨ a = 76678 ∨ a = 76679 ∨ a = 76680 ∨ a = 76681 ∨ a = 76682 ∨ a = 76683 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76668]
    exact ⟨move76668, price29165⟩
  · unfold CheckedAddress
    rw [target76669]
    exact ⟨move76669, price29127⟩
  · unfold CheckedAddress
    rw [target76670]
    exact ⟨move76670, price29162⟩
  · unfold CheckedAddress
    rw [target76671]
    exact ⟨move76671, price29072⟩
  · unfold CheckedAddress
    rw [target76672]
    exact ⟨move76672, price29075⟩
  · unfold CheckedAddress
    rw [target76673]
    exact ⟨move76673, price29082⟩
  · unfold CheckedAddress
    rw [target76674]
    exact ⟨move76674, price29084⟩
  · unfold CheckedAddress
    rw [target76675]
    exact ⟨move76675, price29083⟩
  · unfold CheckedAddress
    rw [target76676]
    exact ⟨move76676, price29085⟩
  · unfold CheckedAddress
    rw [target76677]
    exact ⟨move76677, price29073⟩
  · unfold CheckedAddress
    rw [target76678]
    exact ⟨move76678, price29060⟩
  · unfold CheckedAddress
    rw [target76679]
    exact ⟨move76679, price29116⟩
  · unfold CheckedAddress
    rw [target76680]
    exact ⟨move76680, price29117⟩
  · unfold CheckedAddress
    rw [target76681]
    exact ⟨move76681, price29076⟩
  · unfold CheckedAddress
    rw [target76682]
    exact ⟨move76682, price29062⟩
  · unfold CheckedAddress
    rw [target76683]
    exact ⟨move76683, price29145⟩

private theorem move76684 : moveTest 76684 = true := by kernel_check_true
private theorem target76684 : target (flat 76684) = 29120 := of_decide_eq_true (by kernel_check_true)

private theorem move76685 : moveTest 76685 = true := by kernel_check_true
private theorem target76685 : target (flat 76685) = 29080 := of_decide_eq_true (by kernel_check_true)

private theorem move76686 : moveTest 76686 = true := by kernel_check_true
private theorem target76686 : target (flat 76686) = 29081 := of_decide_eq_true (by kernel_check_true)

private theorem move76687 : moveTest 76687 = true := by kernel_check_true
private theorem target76687 : target (flat 76687) = 29101 := of_decide_eq_true (by kernel_check_true)

private theorem move76688 : moveTest 76688 = true := by kernel_check_true
private theorem target76688 : target (flat 76688) = 29084 := of_decide_eq_true (by kernel_check_true)

private theorem move76689 : moveTest 76689 = true := by kernel_check_true
private theorem target76689 : target (flat 76689) = 29103 := of_decide_eq_true (by kernel_check_true)

private theorem move76690 : moveTest 76690 = true := by kernel_check_true
private theorem target76690 : target (flat 76690) = 29153 := of_decide_eq_true (by kernel_check_true)

private theorem move76691 : moveTest 76691 = true := by kernel_check_true
private theorem target76691 : target (flat 76691) = 29160 := of_decide_eq_true (by kernel_check_true)

private theorem move76692 : moveTest 76692 = true := by kernel_check_true
private theorem target76692 : target (flat 76692) = 29167 := of_decide_eq_true (by kernel_check_true)

private theorem move76693 : moveTest 76693 = true := by kernel_check_true
private theorem target76693 : target (flat 76693) = 29169 := of_decide_eq_true (by kernel_check_true)

private theorem move76694 : moveTest 76694 = true := by kernel_check_true
private theorem target76694 : target (flat 76694) = 29131 := of_decide_eq_true (by kernel_check_true)

private theorem move76695 : moveTest 76695 = true := by kernel_check_true
private theorem target76695 : target (flat 76695) = 29157 := of_decide_eq_true (by kernel_check_true)

private theorem move76696 : moveTest 76696 = true := by kernel_check_true
private theorem target76696 : target (flat 76696) = 29123 := of_decide_eq_true (by kernel_check_true)

private theorem move76697 : moveTest 76697 = true := by kernel_check_true
private theorem target76697 : target (flat 76697) = 29154 := of_decide_eq_true (by kernel_check_true)

private theorem move76698 : moveTest 76698 = true := by kernel_check_true
private theorem target76698 : target (flat 76698) = 29132 := of_decide_eq_true (by kernel_check_true)

private theorem move76699 : moveTest 76699 = true := by kernel_check_true
private theorem target76699 : target (flat 76699) = 29165 := of_decide_eq_true (by kernel_check_true)

theorem moves10 (a : ℕ) (lo : 76684 ≤ a) (hi : a < 76700) :
    CheckedAddress a := by
  have choice : a = 76684 ∨ a = 76685 ∨ a = 76686 ∨ a = 76687 ∨ a = 76688 ∨ a = 76689 ∨ a = 76690 ∨ a = 76691 ∨ a = 76692 ∨ a = 76693 ∨ a = 76694 ∨ a = 76695 ∨ a = 76696 ∨ a = 76697 ∨ a = 76698 ∨ a = 76699 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76684]
    exact ⟨move76684, price29120⟩
  · unfold CheckedAddress
    rw [target76685]
    exact ⟨move76685, price29080⟩
  · unfold CheckedAddress
    rw [target76686]
    exact ⟨move76686, price29081⟩
  · unfold CheckedAddress
    rw [target76687]
    exact ⟨move76687, price29101⟩
  · unfold CheckedAddress
    rw [target76688]
    exact ⟨move76688, price29084⟩
  · unfold CheckedAddress
    rw [target76689]
    exact ⟨move76689, price29103⟩
  · unfold CheckedAddress
    rw [target76690]
    exact ⟨move76690, price29153⟩
  · unfold CheckedAddress
    rw [target76691]
    exact ⟨move76691, price29160⟩
  · unfold CheckedAddress
    rw [target76692]
    exact ⟨move76692, price29167⟩
  · unfold CheckedAddress
    rw [target76693]
    exact ⟨move76693, price29169⟩
  · unfold CheckedAddress
    rw [target76694]
    exact ⟨move76694, price29131⟩
  · unfold CheckedAddress
    rw [target76695]
    exact ⟨move76695, price29157⟩
  · unfold CheckedAddress
    rw [target76696]
    exact ⟨move76696, price29123⟩
  · unfold CheckedAddress
    rw [target76697]
    exact ⟨move76697, price29154⟩
  · unfold CheckedAddress
    rw [target76698]
    exact ⟨move76698, price29132⟩
  · unfold CheckedAddress
    rw [target76699]
    exact ⟨move76699, price29165⟩

private theorem move76700 : moveTest 76700 = true := by kernel_check_true
private theorem target76700 : target (flat 76700) = 29127 := of_decide_eq_true (by kernel_check_true)

private theorem move76701 : moveTest 76701 = true := by kernel_check_true
private theorem target76701 : target (flat 76701) = 29162 := of_decide_eq_true (by kernel_check_true)

private theorem move76702 : moveTest 76702 = true := by kernel_check_true
private theorem target76702 : target (flat 76702) = 29116 := of_decide_eq_true (by kernel_check_true)

private theorem move76703 : moveTest 76703 = true := by kernel_check_true
private theorem target76703 : target (flat 76703) = 29120 := of_decide_eq_true (by kernel_check_true)

private theorem move76704 : moveTest 76704 = true := by kernel_check_true
private theorem target76704 : target (flat 76704) = 29100 := of_decide_eq_true (by kernel_check_true)

private theorem move76705 : moveTest 76705 = true := by kernel_check_true
private theorem target76705 : target (flat 76705) = 29082 := of_decide_eq_true (by kernel_check_true)

private theorem move76706 : moveTest 76706 = true := by kernel_check_true
private theorem target76706 : target (flat 76706) = 29102 := of_decide_eq_true (by kernel_check_true)

theorem moves11 (a : ℕ) (lo : 76700 ≤ a) (hi : a < 76707) :
    CheckedAddress a := by
  have choice : a = 76700 ∨ a = 76701 ∨ a = 76702 ∨ a = 76703 ∨ a = 76704 ∨ a = 76705 ∨ a = 76706 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76700]
    exact ⟨move76700, price29127⟩
  · unfold CheckedAddress
    rw [target76701]
    exact ⟨move76701, price29162⟩
  · unfold CheckedAddress
    rw [target76702]
    exact ⟨move76702, price29116⟩
  · unfold CheckedAddress
    rw [target76703]
    exact ⟨move76703, price29120⟩
  · unfold CheckedAddress
    rw [target76704]
    exact ⟨move76704, price29100⟩
  · unfold CheckedAddress
    rw [target76705]
    exact ⟨move76705, price29082⟩
  · unfold CheckedAddress
    rw [target76706]
    exact ⟨move76706, price29102⟩

end Levine.RankThreeLowCharts.Chart476
