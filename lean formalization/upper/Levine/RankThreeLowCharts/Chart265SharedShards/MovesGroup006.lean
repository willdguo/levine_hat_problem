import Levine.RankThreeLowCharts.Chart265SharedShards.Input
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup000
import Levine.RankThreeLowCharts.Chart265SharedShards.PricesGroup001

namespace Levine.RankThreeLowCharts.Chart265
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem move55581 : moveTest 55581 = true := by kernel_check_true
private theorem target55581 : target (flat 55581) = 18273 := of_decide_eq_true (by kernel_check_true)

private theorem move55582 : moveTest 55582 = true := by kernel_check_true
private theorem target55582 : target (flat 55582) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55583 : moveTest 55583 = true := by kernel_check_true
private theorem target55583 : target (flat 55583) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55584 : moveTest 55584 = true := by kernel_check_true
private theorem target55584 : target (flat 55584) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55585 : moveTest 55585 = true := by kernel_check_true
private theorem target55585 : target (flat 55585) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55586 : moveTest 55586 = true := by kernel_check_true
private theorem target55586 : target (flat 55586) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55587 : moveTest 55587 = true := by kernel_check_true
private theorem target55587 : target (flat 55587) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55588 : moveTest 55588 = true := by kernel_check_true
private theorem target55588 : target (flat 55588) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55589 : moveTest 55589 = true := by kernel_check_true
private theorem target55589 : target (flat 55589) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55590 : moveTest 55590 = true := by kernel_check_true
private theorem target55590 : target (flat 55590) = 18283 := of_decide_eq_true (by kernel_check_true)

private theorem move55591 : moveTest 55591 = true := by kernel_check_true
private theorem target55591 : target (flat 55591) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55592 : moveTest 55592 = true := by kernel_check_true
private theorem target55592 : target (flat 55592) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55593 : moveTest 55593 = true := by kernel_check_true
private theorem target55593 : target (flat 55593) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55594 : moveTest 55594 = true := by kernel_check_true
private theorem target55594 : target (flat 55594) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55595 : moveTest 55595 = true := by kernel_check_true
private theorem target55595 : target (flat 55595) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55596 : moveTest 55596 = true := by kernel_check_true
private theorem target55596 : target (flat 55596) = 18266 := of_decide_eq_true (by kernel_check_true)

theorem moves24 (a : ℕ) (lo : 55581 ≤ a) (hi : a < 55597) :
    CheckedAddress a := by
  have choice : a = 55581 ∨ a = 55582 ∨ a = 55583 ∨ a = 55584 ∨ a = 55585 ∨ a = 55586 ∨ a = 55587 ∨ a = 55588 ∨ a = 55589 ∨ a = 55590 ∨ a = 55591 ∨ a = 55592 ∨ a = 55593 ∨ a = 55594 ∨ a = 55595 ∨ a = 55596 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55581]
    exact ⟨move55581, price18273⟩
  · unfold CheckedAddress
    rw [target55582]
    exact ⟨move55582, price18277⟩
  · unfold CheckedAddress
    rw [target55583]
    exact ⟨move55583, price18266⟩
  · unfold CheckedAddress
    rw [target55584]
    exact ⟨move55584, price18275⟩
  · unfold CheckedAddress
    rw [target55585]
    exact ⟨move55585, price18269⟩
  · unfold CheckedAddress
    rw [target55586]
    exact ⟨move55586, price18272⟩
  · unfold CheckedAddress
    rw [target55587]
    exact ⟨move55587, price18274⟩
  · unfold CheckedAddress
    rw [target55588]
    exact ⟨move55588, price18263⟩
  · unfold CheckedAddress
    rw [target55589]
    exact ⟨move55589, price18263⟩
  · unfold CheckedAddress
    rw [target55590]
    exact ⟨move55590, price18283⟩
  · unfold CheckedAddress
    rw [target55591]
    exact ⟨move55591, price18274⟩
  · unfold CheckedAddress
    rw [target55592]
    exact ⟨move55592, price18275⟩
  · unfold CheckedAddress
    rw [target55593]
    exact ⟨move55593, price18269⟩
  · unfold CheckedAddress
    rw [target55594]
    exact ⟨move55594, price18272⟩
  · unfold CheckedAddress
    rw [target55595]
    exact ⟨move55595, price18277⟩
  · unfold CheckedAddress
    rw [target55596]
    exact ⟨move55596, price18266⟩

private theorem move55597 : moveTest 55597 = true := by kernel_check_true
private theorem target55597 : target (flat 55597) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55598 : moveTest 55598 = true := by kernel_check_true
private theorem target55598 : target (flat 55598) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55599 : moveTest 55599 = true := by kernel_check_true
private theorem target55599 : target (flat 55599) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55600 : moveTest 55600 = true := by kernel_check_true
private theorem target55600 : target (flat 55600) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55601 : moveTest 55601 = true := by kernel_check_true
private theorem target55601 : target (flat 55601) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55602 : moveTest 55602 = true := by kernel_check_true
private theorem target55602 : target (flat 55602) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55603 : moveTest 55603 = true := by kernel_check_true
private theorem target55603 : target (flat 55603) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55604 : moveTest 55604 = true := by kernel_check_true
private theorem target55604 : target (flat 55604) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55605 : moveTest 55605 = true := by kernel_check_true
private theorem target55605 : target (flat 55605) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55606 : moveTest 55606 = true := by kernel_check_true
private theorem target55606 : target (flat 55606) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55607 : moveTest 55607 = true := by kernel_check_true
private theorem target55607 : target (flat 55607) = 18256 := of_decide_eq_true (by kernel_check_true)

private theorem move55608 : moveTest 55608 = true := by kernel_check_true
private theorem target55608 : target (flat 55608) = 18268 := of_decide_eq_true (by kernel_check_true)

private theorem move55609 : moveTest 55609 = true := by kernel_check_true
private theorem target55609 : target (flat 55609) = 18260 := of_decide_eq_true (by kernel_check_true)

private theorem move55610 : moveTest 55610 = true := by kernel_check_true
private theorem target55610 : target (flat 55610) = 18258 := of_decide_eq_true (by kernel_check_true)

private theorem move55611 : moveTest 55611 = true := by kernel_check_true
private theorem target55611 : target (flat 55611) = 18276 := of_decide_eq_true (by kernel_check_true)

private theorem move55612 : moveTest 55612 = true := by kernel_check_true
private theorem target55612 : target (flat 55612) = 18261 := of_decide_eq_true (by kernel_check_true)

theorem moves25 (a : ℕ) (lo : 55597 ≤ a) (hi : a < 55613) :
    CheckedAddress a := by
  have choice : a = 55597 ∨ a = 55598 ∨ a = 55599 ∨ a = 55600 ∨ a = 55601 ∨ a = 55602 ∨ a = 55603 ∨ a = 55604 ∨ a = 55605 ∨ a = 55606 ∨ a = 55607 ∨ a = 55608 ∨ a = 55609 ∨ a = 55610 ∨ a = 55611 ∨ a = 55612 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55597]
    exact ⟨move55597, price18266⟩
  · unfold CheckedAddress
    rw [target55598]
    exact ⟨move55598, price18272⟩
  · unfold CheckedAddress
    rw [target55599]
    exact ⟨move55599, price18269⟩
  · unfold CheckedAddress
    rw [target55600]
    exact ⟨move55600, price18277⟩
  · unfold CheckedAddress
    rw [target55601]
    exact ⟨move55601, price18275⟩
  · unfold CheckedAddress
    rw [target55602]
    exact ⟨move55602, price18277⟩
  · unfold CheckedAddress
    rw [target55603]
    exact ⟨move55603, price18275⟩
  · unfold CheckedAddress
    rw [target55604]
    exact ⟨move55604, price18269⟩
  · unfold CheckedAddress
    rw [target55605]
    exact ⟨move55605, price18266⟩
  · unfold CheckedAddress
    rw [target55606]
    exact ⟨move55606, price18272⟩
  · unfold CheckedAddress
    rw [target55607]
    exact ⟨move55607, price18256⟩
  · unfold CheckedAddress
    rw [target55608]
    exact ⟨move55608, price18268⟩
  · unfold CheckedAddress
    rw [target55609]
    exact ⟨move55609, price18260⟩
  · unfold CheckedAddress
    rw [target55610]
    exact ⟨move55610, price18258⟩
  · unfold CheckedAddress
    rw [target55611]
    exact ⟨move55611, price18276⟩
  · unfold CheckedAddress
    rw [target55612]
    exact ⟨move55612, price18261⟩

private theorem move55613 : moveTest 55613 = true := by kernel_check_true
private theorem target55613 : target (flat 55613) = 18285 := of_decide_eq_true (by kernel_check_true)

private theorem move55614 : moveTest 55614 = true := by kernel_check_true
private theorem target55614 : target (flat 55614) = 18278 := of_decide_eq_true (by kernel_check_true)

private theorem move55615 : moveTest 55615 = true := by kernel_check_true
private theorem target55615 : target (flat 55615) = 18262 := of_decide_eq_true (by kernel_check_true)

private theorem move55616 : moveTest 55616 = true := by kernel_check_true
private theorem target55616 : target (flat 55616) = 18259 := of_decide_eq_true (by kernel_check_true)

private theorem move55617 : moveTest 55617 = true := by kernel_check_true
private theorem target55617 : target (flat 55617) = 18276 := of_decide_eq_true (by kernel_check_true)

private theorem move55618 : moveTest 55618 = true := by kernel_check_true
private theorem target55618 : target (flat 55618) = 18256 := of_decide_eq_true (by kernel_check_true)

private theorem move55619 : moveTest 55619 = true := by kernel_check_true
private theorem target55619 : target (flat 55619) = 18268 := of_decide_eq_true (by kernel_check_true)

private theorem move55620 : moveTest 55620 = true := by kernel_check_true
private theorem target55620 : target (flat 55620) = 18262 := of_decide_eq_true (by kernel_check_true)

private theorem move55621 : moveTest 55621 = true := by kernel_check_true
private theorem target55621 : target (flat 55621) = 18259 := of_decide_eq_true (by kernel_check_true)

private theorem move55622 : moveTest 55622 = true := by kernel_check_true
private theorem target55622 : target (flat 55622) = 18278 := of_decide_eq_true (by kernel_check_true)

private theorem move55623 : moveTest 55623 = true := by kernel_check_true
private theorem target55623 : target (flat 55623) = 18285 := of_decide_eq_true (by kernel_check_true)

private theorem move55624 : moveTest 55624 = true := by kernel_check_true
private theorem target55624 : target (flat 55624) = 18261 := of_decide_eq_true (by kernel_check_true)

private theorem move55625 : moveTest 55625 = true := by kernel_check_true
private theorem target55625 : target (flat 55625) = 18273 := of_decide_eq_true (by kernel_check_true)

private theorem move55626 : moveTest 55626 = true := by kernel_check_true
private theorem target55626 : target (flat 55626) = 18267 := of_decide_eq_true (by kernel_check_true)

private theorem move55627 : moveTest 55627 = true := by kernel_check_true
private theorem target55627 : target (flat 55627) = 18282 := of_decide_eq_true (by kernel_check_true)

private theorem move55628 : moveTest 55628 = true := by kernel_check_true
private theorem target55628 : target (flat 55628) = 18267 := of_decide_eq_true (by kernel_check_true)

theorem moves26 (a : ℕ) (lo : 55613 ≤ a) (hi : a < 55629) :
    CheckedAddress a := by
  have choice : a = 55613 ∨ a = 55614 ∨ a = 55615 ∨ a = 55616 ∨ a = 55617 ∨ a = 55618 ∨ a = 55619 ∨ a = 55620 ∨ a = 55621 ∨ a = 55622 ∨ a = 55623 ∨ a = 55624 ∨ a = 55625 ∨ a = 55626 ∨ a = 55627 ∨ a = 55628 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55613]
    exact ⟨move55613, price18285⟩
  · unfold CheckedAddress
    rw [target55614]
    exact ⟨move55614, price18278⟩
  · unfold CheckedAddress
    rw [target55615]
    exact ⟨move55615, price18262⟩
  · unfold CheckedAddress
    rw [target55616]
    exact ⟨move55616, price18259⟩
  · unfold CheckedAddress
    rw [target55617]
    exact ⟨move55617, price18276⟩
  · unfold CheckedAddress
    rw [target55618]
    exact ⟨move55618, price18256⟩
  · unfold CheckedAddress
    rw [target55619]
    exact ⟨move55619, price18268⟩
  · unfold CheckedAddress
    rw [target55620]
    exact ⟨move55620, price18262⟩
  · unfold CheckedAddress
    rw [target55621]
    exact ⟨move55621, price18259⟩
  · unfold CheckedAddress
    rw [target55622]
    exact ⟨move55622, price18278⟩
  · unfold CheckedAddress
    rw [target55623]
    exact ⟨move55623, price18285⟩
  · unfold CheckedAddress
    rw [target55624]
    exact ⟨move55624, price18261⟩
  · unfold CheckedAddress
    rw [target55625]
    exact ⟨move55625, price18273⟩
  · unfold CheckedAddress
    rw [target55626]
    exact ⟨move55626, price18267⟩
  · unfold CheckedAddress
    rw [target55627]
    exact ⟨move55627, price18282⟩
  · unfold CheckedAddress
    rw [target55628]
    exact ⟨move55628, price18267⟩

private theorem move55629 : moveTest 55629 = true := by kernel_check_true
private theorem target55629 : target (flat 55629) = 18273 := of_decide_eq_true (by kernel_check_true)

private theorem move55630 : moveTest 55630 = true := by kernel_check_true
private theorem target55630 : target (flat 55630) = 18284 := of_decide_eq_true (by kernel_check_true)

private theorem move55631 : moveTest 55631 = true := by kernel_check_true
private theorem target55631 : target (flat 55631) = 18257 := of_decide_eq_true (by kernel_check_true)

private theorem move55632 : moveTest 55632 = true := by kernel_check_true
private theorem target55632 : target (flat 55632) = 18282 := of_decide_eq_true (by kernel_check_true)

private theorem move55633 : moveTest 55633 = true := by kernel_check_true
private theorem target55633 : target (flat 55633) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55634 : moveTest 55634 = true := by kernel_check_true
private theorem target55634 : target (flat 55634) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55635 : moveTest 55635 = true := by kernel_check_true
private theorem target55635 : target (flat 55635) = 18263 := of_decide_eq_true (by kernel_check_true)

private theorem move55636 : moveTest 55636 = true := by kernel_check_true
private theorem target55636 : target (flat 55636) = 18274 := of_decide_eq_true (by kernel_check_true)

private theorem move55637 : moveTest 55637 = true := by kernel_check_true
private theorem target55637 : target (flat 55637) = 18283 := of_decide_eq_true (by kernel_check_true)

private theorem move55638 : moveTest 55638 = true := by kernel_check_true
private theorem target55638 : target (flat 55638) = 18275 := of_decide_eq_true (by kernel_check_true)

private theorem move55639 : moveTest 55639 = true := by kernel_check_true
private theorem target55639 : target (flat 55639) = 18269 := of_decide_eq_true (by kernel_check_true)

private theorem move55640 : moveTest 55640 = true := by kernel_check_true
private theorem target55640 : target (flat 55640) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55641 : moveTest 55641 = true := by kernel_check_true
private theorem target55641 : target (flat 55641) = 18272 := of_decide_eq_true (by kernel_check_true)

private theorem move55642 : moveTest 55642 = true := by kernel_check_true
private theorem target55642 : target (flat 55642) = 18266 := of_decide_eq_true (by kernel_check_true)

private theorem move55643 : moveTest 55643 = true := by kernel_check_true
private theorem target55643 : target (flat 55643) = 18277 := of_decide_eq_true (by kernel_check_true)

private theorem move55644 : moveTest 55644 = true := by kernel_check_true
private theorem target55644 : target (flat 55644) = 18266 := of_decide_eq_true (by kernel_check_true)

theorem moves27 (a : ℕ) (lo : 55629 ≤ a) (hi : a < 55645) :
    CheckedAddress a := by
  have choice : a = 55629 ∨ a = 55630 ∨ a = 55631 ∨ a = 55632 ∨ a = 55633 ∨ a = 55634 ∨ a = 55635 ∨ a = 55636 ∨ a = 55637 ∨ a = 55638 ∨ a = 55639 ∨ a = 55640 ∨ a = 55641 ∨ a = 55642 ∨ a = 55643 ∨ a = 55644 := by omega
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · unfold CheckedAddress
    rw [target55629]
    exact ⟨move55629, price18273⟩
  · unfold CheckedAddress
    rw [target55630]
    exact ⟨move55630, price18284⟩
  · unfold CheckedAddress
    rw [target55631]
    exact ⟨move55631, price18257⟩
  · unfold CheckedAddress
    rw [target55632]
    exact ⟨move55632, price18282⟩
  · unfold CheckedAddress
    rw [target55633]
    exact ⟨move55633, price18274⟩
  · unfold CheckedAddress
    rw [target55634]
    exact ⟨move55634, price18263⟩
  · unfold CheckedAddress
    rw [target55635]
    exact ⟨move55635, price18263⟩
  · unfold CheckedAddress
    rw [target55636]
    exact ⟨move55636, price18274⟩
  · unfold CheckedAddress
    rw [target55637]
    exact ⟨move55637, price18283⟩
  · unfold CheckedAddress
    rw [target55638]
    exact ⟨move55638, price18275⟩
  · unfold CheckedAddress
    rw [target55639]
    exact ⟨move55639, price18269⟩
  · unfold CheckedAddress
    rw [target55640]
    exact ⟨move55640, price18277⟩
  · unfold CheckedAddress
    rw [target55641]
    exact ⟨move55641, price18272⟩
  · unfold CheckedAddress
    rw [target55642]
    exact ⟨move55642, price18266⟩
  · unfold CheckedAddress
    rw [target55643]
    exact ⟨move55643, price18277⟩
  · unfold CheckedAddress
    rw [target55644]
    exact ⟨move55644, price18266⟩

end Levine.RankThreeLowCharts.Chart265
