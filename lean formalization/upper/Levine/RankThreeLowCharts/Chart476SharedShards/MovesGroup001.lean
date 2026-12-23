import Levine.RankThreeLowCharts.Chart476SharedShards.Input
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup001
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup002
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup003
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup004
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup006
import Levine.RankThreeLowCharts.Chart476SharedShards.PricesGroup005

namespace Levine.RankThreeLowCharts.Chart476
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move76588 : moveTest 76588 = true := by kernel_check_true
private theorem target76588 : target (flat 76588) = 29183 := of_decide_eq_true (by kernel_check_true)

private theorem move76589 : moveTest 76589 = true := by kernel_check_true
private theorem target76589 : target (flat 76589) = 29138 := of_decide_eq_true (by kernel_check_true)

private theorem move76590 : moveTest 76590 = true := by kernel_check_true
private theorem target76590 : target (flat 76590) = 29179 := of_decide_eq_true (by kernel_check_true)

private theorem move76591 : moveTest 76591 = true := by kernel_check_true
private theorem target76591 : target (flat 76591) = 29074 := of_decide_eq_true (by kernel_check_true)

private theorem move76592 : moveTest 76592 = true := by kernel_check_true
private theorem target76592 : target (flat 76592) = 29077 := of_decide_eq_true (by kernel_check_true)

private theorem move76593 : moveTest 76593 = true := by kernel_check_true
private theorem target76593 : target (flat 76593) = 29102 := of_decide_eq_true (by kernel_check_true)

private theorem move76594 : moveTest 76594 = true := by kernel_check_true
private theorem target76594 : target (flat 76594) = 29103 := of_decide_eq_true (by kernel_check_true)

private theorem move76595 : moveTest 76595 = true := by kernel_check_true
private theorem target76595 : target (flat 76595) = 29078 := of_decide_eq_true (by kernel_check_true)

private theorem move76596 : moveTest 76596 = true := by kernel_check_true
private theorem target76596 : target (flat 76596) = 29061 := of_decide_eq_true (by kernel_check_true)

private theorem move76597 : moveTest 76597 = true := by kernel_check_true
private theorem target76597 : target (flat 76597) = 29144 := of_decide_eq_true (by kernel_check_true)

private theorem move76598 : moveTest 76598 = true := by kernel_check_true
private theorem target76598 : target (flat 76598) = 29118 := of_decide_eq_true (by kernel_check_true)

private theorem move76599 : moveTest 76599 = true := by kernel_check_true
private theorem target76599 : target (flat 76599) = 29119 := of_decide_eq_true (by kernel_check_true)

private theorem move76600 : moveTest 76600 = true := by kernel_check_true
private theorem target76600 : target (flat 76600) = 29079 := of_decide_eq_true (by kernel_check_true)

private theorem move76601 : moveTest 76601 = true := by kernel_check_true
private theorem target76601 : target (flat 76601) = 29063 := of_decide_eq_true (by kernel_check_true)

private theorem move76602 : moveTest 76602 = true := by kernel_check_true
private theorem target76602 : target (flat 76602) = 29146 := of_decide_eq_true (by kernel_check_true)

private theorem move76603 : moveTest 76603 = true := by kernel_check_true
private theorem target76603 : target (flat 76603) = 29121 := of_decide_eq_true (by kernel_check_true)

theorem moves4 (a : ℕ) (lo : 76588 ≤ a) (hi : a < 76604) :
    CheckedAddress a := by
  have choice : a = 76588 ∨ a = 76589 ∨ a = 76590 ∨ a = 76591 ∨ a = 76592 ∨ a = 76593 ∨ a = 76594 ∨ a = 76595 ∨ a = 76596 ∨ a = 76597 ∨ a = 76598 ∨ a = 76599 ∨ a = 76600 ∨ a = 76601 ∨ a = 76602 ∨ a = 76603 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76588]
    exact ⟨move76588, price29183⟩
  · unfold CheckedAddress
    rw [target76589]
    exact ⟨move76589, price29138⟩
  · unfold CheckedAddress
    rw [target76590]
    exact ⟨move76590, price29179⟩
  · unfold CheckedAddress
    rw [target76591]
    exact ⟨move76591, price29074⟩
  · unfold CheckedAddress
    rw [target76592]
    exact ⟨move76592, price29077⟩
  · unfold CheckedAddress
    rw [target76593]
    exact ⟨move76593, price29102⟩
  · unfold CheckedAddress
    rw [target76594]
    exact ⟨move76594, price29103⟩
  · unfold CheckedAddress
    rw [target76595]
    exact ⟨move76595, price29078⟩
  · unfold CheckedAddress
    rw [target76596]
    exact ⟨move76596, price29061⟩
  · unfold CheckedAddress
    rw [target76597]
    exact ⟨move76597, price29144⟩
  · unfold CheckedAddress
    rw [target76598]
    exact ⟨move76598, price29118⟩
  · unfold CheckedAddress
    rw [target76599]
    exact ⟨move76599, price29119⟩
  · unfold CheckedAddress
    rw [target76600]
    exact ⟨move76600, price29079⟩
  · unfold CheckedAddress
    rw [target76601]
    exact ⟨move76601, price29063⟩
  · unfold CheckedAddress
    rw [target76602]
    exact ⟨move76602, price29146⟩
  · unfold CheckedAddress
    rw [target76603]
    exact ⟨move76603, price29121⟩

private theorem move76604 : moveTest 76604 = true := by kernel_check_true
private theorem target76604 : target (flat 76604) = 29100 := of_decide_eq_true (by kernel_check_true)

private theorem move76605 : moveTest 76605 = true := by kernel_check_true
private theorem target76605 : target (flat 76605) = 29101 := of_decide_eq_true (by kernel_check_true)

private theorem move76606 : moveTest 76606 = true := by kernel_check_true
private theorem target76606 : target (flat 76606) = 29081 := of_decide_eq_true (by kernel_check_true)

private theorem move76607 : moveTest 76607 = true := by kernel_check_true
private theorem target76607 : target (flat 76607) = 29085 := of_decide_eq_true (by kernel_check_true)

private theorem move76608 : moveTest 76608 = true := by kernel_check_true
private theorem target76608 : target (flat 76608) = 29171 := of_decide_eq_true (by kernel_check_true)

private theorem move76609 : moveTest 76609 = true := by kernel_check_true
private theorem target76609 : target (flat 76609) = 29177 := of_decide_eq_true (by kernel_check_true)

private theorem move76610 : moveTest 76610 = true := by kernel_check_true
private theorem target76610 : target (flat 76610) = 29142 := of_decide_eq_true (by kernel_check_true)

private theorem move76611 : moveTest 76611 = true := by kernel_check_true
private theorem target76611 : target (flat 76611) = 29175 := of_decide_eq_true (by kernel_check_true)

private theorem move76612 : moveTest 76612 = true := by kernel_check_true
private theorem target76612 : target (flat 76612) = 29134 := of_decide_eq_true (by kernel_check_true)

private theorem move76613 : moveTest 76613 = true := by kernel_check_true
private theorem target76613 : target (flat 76613) = 29172 := of_decide_eq_true (by kernel_check_true)

private theorem move76614 : moveTest 76614 = true := by kernel_check_true
private theorem target76614 : target (flat 76614) = 29143 := of_decide_eq_true (by kernel_check_true)

private theorem move76615 : moveTest 76615 = true := by kernel_check_true
private theorem target76615 : target (flat 76615) = 29183 := of_decide_eq_true (by kernel_check_true)

private theorem move76616 : moveTest 76616 = true := by kernel_check_true
private theorem target76616 : target (flat 76616) = 29138 := of_decide_eq_true (by kernel_check_true)

private theorem move76617 : moveTest 76617 = true := by kernel_check_true
private theorem target76617 : target (flat 76617) = 29179 := of_decide_eq_true (by kernel_check_true)

private theorem move76618 : moveTest 76618 = true := by kernel_check_true
private theorem target76618 : target (flat 76618) = 29118 := of_decide_eq_true (by kernel_check_true)

private theorem move76619 : moveTest 76619 = true := by kernel_check_true
private theorem target76619 : target (flat 76619) = 29121 := of_decide_eq_true (by kernel_check_true)

theorem moves5 (a : ℕ) (lo : 76604 ≤ a) (hi : a < 76620) :
    CheckedAddress a := by
  have choice : a = 76604 ∨ a = 76605 ∨ a = 76606 ∨ a = 76607 ∨ a = 76608 ∨ a = 76609 ∨ a = 76610 ∨ a = 76611 ∨ a = 76612 ∨ a = 76613 ∨ a = 76614 ∨ a = 76615 ∨ a = 76616 ∨ a = 76617 ∨ a = 76618 ∨ a = 76619 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76604]
    exact ⟨move76604, price29100⟩
  · unfold CheckedAddress
    rw [target76605]
    exact ⟨move76605, price29101⟩
  · unfold CheckedAddress
    rw [target76606]
    exact ⟨move76606, price29081⟩
  · unfold CheckedAddress
    rw [target76607]
    exact ⟨move76607, price29085⟩
  · unfold CheckedAddress
    rw [target76608]
    exact ⟨move76608, price29171⟩
  · unfold CheckedAddress
    rw [target76609]
    exact ⟨move76609, price29177⟩
  · unfold CheckedAddress
    rw [target76610]
    exact ⟨move76610, price29142⟩
  · unfold CheckedAddress
    rw [target76611]
    exact ⟨move76611, price29175⟩
  · unfold CheckedAddress
    rw [target76612]
    exact ⟨move76612, price29134⟩
  · unfold CheckedAddress
    rw [target76613]
    exact ⟨move76613, price29172⟩
  · unfold CheckedAddress
    rw [target76614]
    exact ⟨move76614, price29143⟩
  · unfold CheckedAddress
    rw [target76615]
    exact ⟨move76615, price29183⟩
  · unfold CheckedAddress
    rw [target76616]
    exact ⟨move76616, price29138⟩
  · unfold CheckedAddress
    rw [target76617]
    exact ⟨move76617, price29179⟩
  · unfold CheckedAddress
    rw [target76618]
    exact ⟨move76618, price29118⟩
  · unfold CheckedAddress
    rw [target76619]
    exact ⟨move76619, price29121⟩

private theorem move76620 : moveTest 76620 = true := by kernel_check_true
private theorem target76620 : target (flat 76620) = 29080 := of_decide_eq_true (by kernel_check_true)

private theorem move76621 : moveTest 76621 = true := by kernel_check_true
private theorem target76621 : target (flat 76621) = 29083 := of_decide_eq_true (by kernel_check_true)

private theorem move76622 : moveTest 76622 = true := by kernel_check_true
private theorem target76622 : target (flat 76622) = 29159 := of_decide_eq_true (by kernel_check_true)

private theorem move76623 : moveTest 76623 = true := by kernel_check_true
private theorem target76623 : target (flat 76623) = 29088 := of_decide_eq_true (by kernel_check_true)

private theorem move76624 : moveTest 76624 = true := by kernel_check_true
private theorem target76624 : target (flat 76624) = 29086 := of_decide_eq_true (by kernel_check_true)

private theorem move76625 : moveTest 76625 = true := by kernel_check_true
private theorem target76625 : target (flat 76625) = 29155 := of_decide_eq_true (by kernel_check_true)

private theorem move76626 : moveTest 76626 = true := by kernel_check_true
private theorem target76626 : target (flat 76626) = 29153 := of_decide_eq_true (by kernel_check_true)

private theorem move76627 : moveTest 76627 = true := by kernel_check_true
private theorem target76627 : target (flat 76627) = 29093 := of_decide_eq_true (by kernel_check_true)

private theorem move76628 : moveTest 76628 = true := by kernel_check_true
private theorem target76628 : target (flat 76628) = 29091 := of_decide_eq_true (by kernel_check_true)

private theorem move76629 : moveTest 76629 = true := by kernel_check_true
private theorem target76629 : target (flat 76629) = 29163 := of_decide_eq_true (by kernel_check_true)

private theorem move76630 : moveTest 76630 = true := by kernel_check_true
private theorem target76630 : target (flat 76630) = 29160 := of_decide_eq_true (by kernel_check_true)

private theorem move76631 : moveTest 76631 = true := by kernel_check_true
private theorem target76631 : target (flat 76631) = 29168 := of_decide_eq_true (by kernel_check_true)

private theorem move76632 : moveTest 76632 = true := by kernel_check_true
private theorem target76632 : target (flat 76632) = 29122 := of_decide_eq_true (by kernel_check_true)

private theorem move76633 : moveTest 76633 = true := by kernel_check_true
private theorem target76633 : target (flat 76633) = 29128 := of_decide_eq_true (by kernel_check_true)

private theorem move76634 : moveTest 76634 = true := by kernel_check_true
private theorem target76634 : target (flat 76634) = 29164 := of_decide_eq_true (by kernel_check_true)

private theorem move76635 : moveTest 76635 = true := by kernel_check_true
private theorem target76635 : target (flat 76635) = 29126 := of_decide_eq_true (by kernel_check_true)

theorem moves6 (a : ℕ) (lo : 76620 ≤ a) (hi : a < 76636) :
    CheckedAddress a := by
  have choice : a = 76620 ∨ a = 76621 ∨ a = 76622 ∨ a = 76623 ∨ a = 76624 ∨ a = 76625 ∨ a = 76626 ∨ a = 76627 ∨ a = 76628 ∨ a = 76629 ∨ a = 76630 ∨ a = 76631 ∨ a = 76632 ∨ a = 76633 ∨ a = 76634 ∨ a = 76635 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76620]
    exact ⟨move76620, price29080⟩
  · unfold CheckedAddress
    rw [target76621]
    exact ⟨move76621, price29083⟩
  · unfold CheckedAddress
    rw [target76622]
    exact ⟨move76622, price29159⟩
  · unfold CheckedAddress
    rw [target76623]
    exact ⟨move76623, price29088⟩
  · unfold CheckedAddress
    rw [target76624]
    exact ⟨move76624, price29086⟩
  · unfold CheckedAddress
    rw [target76625]
    exact ⟨move76625, price29155⟩
  · unfold CheckedAddress
    rw [target76626]
    exact ⟨move76626, price29153⟩
  · unfold CheckedAddress
    rw [target76627]
    exact ⟨move76627, price29093⟩
  · unfold CheckedAddress
    rw [target76628]
    exact ⟨move76628, price29091⟩
  · unfold CheckedAddress
    rw [target76629]
    exact ⟨move76629, price29163⟩
  · unfold CheckedAddress
    rw [target76630]
    exact ⟨move76630, price29160⟩
  · unfold CheckedAddress
    rw [target76631]
    exact ⟨move76631, price29168⟩
  · unfold CheckedAddress
    rw [target76632]
    exact ⟨move76632, price29122⟩
  · unfold CheckedAddress
    rw [target76633]
    exact ⟨move76633, price29128⟩
  · unfold CheckedAddress
    rw [target76634]
    exact ⟨move76634, price29164⟩
  · unfold CheckedAddress
    rw [target76635]
    exact ⟨move76635, price29126⟩

private theorem move76636 : moveTest 76636 = true := by kernel_check_true
private theorem target76636 : target (flat 76636) = 29161 := of_decide_eq_true (by kernel_check_true)

private theorem move76637 : moveTest 76637 = true := by kernel_check_true
private theorem target76637 : target (flat 76637) = 29097 := of_decide_eq_true (by kernel_check_true)

private theorem move76638 : moveTest 76638 = true := by kernel_check_true
private theorem target76638 : target (flat 76638) = 29096 := of_decide_eq_true (by kernel_check_true)

private theorem move76639 : moveTest 76639 = true := by kernel_check_true
private theorem target76639 : target (flat 76639) = 29167 := of_decide_eq_true (by kernel_check_true)

private theorem move76640 : moveTest 76640 = true := by kernel_check_true
private theorem target76640 : target (flat 76640) = 29099 := of_decide_eq_true (by kernel_check_true)

private theorem move76641 : moveTest 76641 = true := by kernel_check_true
private theorem target76641 : target (flat 76641) = 29098 := of_decide_eq_true (by kernel_check_true)

private theorem move76642 : moveTest 76642 = true := by kernel_check_true
private theorem target76642 : target (flat 76642) = 29170 := of_decide_eq_true (by kernel_check_true)

private theorem move76643 : moveTest 76643 = true := by kernel_check_true
private theorem target76643 : target (flat 76643) = 29169 := of_decide_eq_true (by kernel_check_true)

private theorem move76644 : moveTest 76644 = true := by kernel_check_true
private theorem target76644 : target (flat 76644) = 29090 := of_decide_eq_true (by kernel_check_true)

private theorem move76645 : moveTest 76645 = true := by kernel_check_true
private theorem target76645 : target (flat 76645) = 29065 := of_decide_eq_true (by kernel_check_true)

private theorem move76646 : moveTest 76646 = true := by kernel_check_true
private theorem target76646 : target (flat 76646) = 29148 := of_decide_eq_true (by kernel_check_true)

private theorem move76647 : moveTest 76647 = true := by kernel_check_true
private theorem target76647 : target (flat 76647) = 29125 := of_decide_eq_true (by kernel_check_true)

private theorem move76648 : moveTest 76648 = true := by kernel_check_true
private theorem target76648 : target (flat 76648) = 29089 := of_decide_eq_true (by kernel_check_true)

private theorem move76649 : moveTest 76649 = true := by kernel_check_true
private theorem target76649 : target (flat 76649) = 29064 := of_decide_eq_true (by kernel_check_true)

private theorem move76650 : moveTest 76650 = true := by kernel_check_true
private theorem target76650 : target (flat 76650) = 29087 := of_decide_eq_true (by kernel_check_true)

private theorem move76651 : moveTest 76651 = true := by kernel_check_true
private theorem target76651 : target (flat 76651) = 29147 := of_decide_eq_true (by kernel_check_true)

theorem moves7 (a : ℕ) (lo : 76636 ≤ a) (hi : a < 76652) :
    CheckedAddress a := by
  have choice : a = 76636 ∨ a = 76637 ∨ a = 76638 ∨ a = 76639 ∨ a = 76640 ∨ a = 76641 ∨ a = 76642 ∨ a = 76643 ∨ a = 76644 ∨ a = 76645 ∨ a = 76646 ∨ a = 76647 ∨ a = 76648 ∨ a = 76649 ∨ a = 76650 ∨ a = 76651 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target76636]
    exact ⟨move76636, price29161⟩
  · unfold CheckedAddress
    rw [target76637]
    exact ⟨move76637, price29097⟩
  · unfold CheckedAddress
    rw [target76638]
    exact ⟨move76638, price29096⟩
  · unfold CheckedAddress
    rw [target76639]
    exact ⟨move76639, price29167⟩
  · unfold CheckedAddress
    rw [target76640]
    exact ⟨move76640, price29099⟩
  · unfold CheckedAddress
    rw [target76641]
    exact ⟨move76641, price29098⟩
  · unfold CheckedAddress
    rw [target76642]
    exact ⟨move76642, price29170⟩
  · unfold CheckedAddress
    rw [target76643]
    exact ⟨move76643, price29169⟩
  · unfold CheckedAddress
    rw [target76644]
    exact ⟨move76644, price29090⟩
  · unfold CheckedAddress
    rw [target76645]
    exact ⟨move76645, price29065⟩
  · unfold CheckedAddress
    rw [target76646]
    exact ⟨move76646, price29148⟩
  · unfold CheckedAddress
    rw [target76647]
    exact ⟨move76647, price29125⟩
  · unfold CheckedAddress
    rw [target76648]
    exact ⟨move76648, price29089⟩
  · unfold CheckedAddress
    rw [target76649]
    exact ⟨move76649, price29064⟩
  · unfold CheckedAddress
    rw [target76650]
    exact ⟨move76650, price29087⟩
  · unfold CheckedAddress
    rw [target76651]
    exact ⟨move76651, price29147⟩

end Levine.RankThreeLowCharts.Chart476
