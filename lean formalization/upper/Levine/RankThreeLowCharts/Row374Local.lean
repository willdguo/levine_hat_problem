import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0374

namespace Levine.RankThreeLowCharts.Chart374
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price22657 : RankThreeLowModel.test 22657 = true := by kernel_check_true

private theorem capChecks22657 :
    let q := RankThreeLowModel.row 22657
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22657 :
    let q := RankThreeLowModel.row 22657
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22657 x (List.mem_finRange x)

private theorem price22658 : RankThreeLowModel.test 22658 = true := by kernel_check_true

private theorem capChecks22658 :
    let q := RankThreeLowModel.row 22658
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22658 :
    let q := RankThreeLowModel.row 22658
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22658 x (List.mem_finRange x)

private theorem price22659 : RankThreeLowModel.test 22659 = true := by kernel_check_true

private theorem capChecks22659 :
    let q := RankThreeLowModel.row 22659
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22659 :
    let q := RankThreeLowModel.row 22659
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22659 x (List.mem_finRange x)

private theorem price22660 : RankThreeLowModel.test 22660 = true := by kernel_check_true

private theorem capChecks22660 :
    let q := RankThreeLowModel.row 22660
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22660 :
    let q := RankThreeLowModel.row 22660
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22660 x (List.mem_finRange x)

private theorem price22661 : RankThreeLowModel.test 22661 = true := by kernel_check_true

private theorem capChecks22661 :
    let q := RankThreeLowModel.row 22661
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22661 :
    let q := RankThreeLowModel.row 22661
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22661 x (List.mem_finRange x)

private theorem price22662 : RankThreeLowModel.test 22662 = true := by kernel_check_true

private theorem capChecks22662 :
    let q := RankThreeLowModel.row 22662
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22662 :
    let q := RankThreeLowModel.row 22662
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22662 x (List.mem_finRange x)

private theorem price22663 : RankThreeLowModel.test 22663 = true := by kernel_check_true

private theorem capChecks22663 :
    let q := RankThreeLowModel.row 22663
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22663 :
    let q := RankThreeLowModel.row 22663
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22663 x (List.mem_finRange x)

private theorem price22664 : RankThreeLowModel.test 22664 = true := by kernel_check_true

private theorem capChecks22664 :
    let q := RankThreeLowModel.row 22664
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22664 :
    let q := RankThreeLowModel.row 22664
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22664 x (List.mem_finRange x)

private theorem price22665 : RankThreeLowModel.test 22665 = true := by kernel_check_true

private theorem capChecks22665 :
    let q := RankThreeLowModel.row 22665
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22665 :
    let q := RankThreeLowModel.row 22665
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22665 x (List.mem_finRange x)

private theorem price22666 : RankThreeLowModel.test 22666 = true := by kernel_check_true

private theorem capChecks22666 :
    let q := RankThreeLowModel.row 22666
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22666 :
    let q := RankThreeLowModel.row 22666
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22666 x (List.mem_finRange x)

private theorem price22667 : RankThreeLowModel.test 22667 = true := by kernel_check_true

private theorem capChecks22667 :
    let q := RankThreeLowModel.row 22667
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22667 :
    let q := RankThreeLowModel.row 22667
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22667 x (List.mem_finRange x)

private theorem price22668 : RankThreeLowModel.test 22668 = true := by kernel_check_true

private theorem capChecks22668 :
    let q := RankThreeLowModel.row 22668
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22668 :
    let q := RankThreeLowModel.row 22668
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22668 x (List.mem_finRange x)

private theorem price22669 : RankThreeLowModel.test 22669 = true := by kernel_check_true

private theorem capChecks22669 :
    let q := RankThreeLowModel.row 22669
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22669 :
    let q := RankThreeLowModel.row 22669
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22669 x (List.mem_finRange x)

private theorem price22670 : RankThreeLowModel.test 22670 = true := by kernel_check_true

private theorem capChecks22670 :
    let q := RankThreeLowModel.row 22670
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22670 :
    let q := RankThreeLowModel.row 22670
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22670 x (List.mem_finRange x)

private theorem price22671 : RankThreeLowModel.test 22671 = true := by kernel_check_true

private theorem capChecks22671 :
    let q := RankThreeLowModel.row 22671
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps22671 :
    let q := RankThreeLowModel.row 22671
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks22671 x (List.mem_finRange x)
private theorem move65643 : moveTest 65643 = true := by kernel_check_true
private theorem target65643 : target (flat 65643) = 22659 := of_decide_eq_true (by kernel_check_true)
private theorem move65644 : moveTest 65644 = true := by kernel_check_true
private theorem target65644 : target (flat 65644) = 22659 := of_decide_eq_true (by kernel_check_true)
private theorem move65645 : moveTest 65645 = true := by kernel_check_true
private theorem target65645 : target (flat 65645) = 22659 := of_decide_eq_true (by kernel_check_true)
private theorem move65646 : moveTest 65646 = true := by kernel_check_true
private theorem target65646 : target (flat 65646) = 22659 := of_decide_eq_true (by kernel_check_true)
private theorem move65647 : moveTest 65647 = true := by kernel_check_true
private theorem target65647 : target (flat 65647) = 22660 := of_decide_eq_true (by kernel_check_true)
private theorem move65648 : moveTest 65648 = true := by kernel_check_true
private theorem target65648 : target (flat 65648) = 22660 := of_decide_eq_true (by kernel_check_true)
private theorem move65649 : moveTest 65649 = true := by kernel_check_true
private theorem target65649 : target (flat 65649) = 22657 := of_decide_eq_true (by kernel_check_true)
private theorem move65650 : moveTest 65650 = true := by kernel_check_true
private theorem target65650 : target (flat 65650) = 22661 := of_decide_eq_true (by kernel_check_true)
private theorem move65651 : moveTest 65651 = true := by kernel_check_true
private theorem target65651 : target (flat 65651) = 22658 := of_decide_eq_true (by kernel_check_true)
private theorem move65652 : moveTest 65652 = true := by kernel_check_true
private theorem target65652 : target (flat 65652) = 22657 := of_decide_eq_true (by kernel_check_true)
private theorem move65653 : moveTest 65653 = true := by kernel_check_true
private theorem target65653 : target (flat 65653) = 22658 := of_decide_eq_true (by kernel_check_true)
private theorem move65654 : moveTest 65654 = true := by kernel_check_true
private theorem target65654 : target (flat 65654) = 22661 := of_decide_eq_true (by kernel_check_true)
private theorem move65655 : moveTest 65655 = true := by kernel_check_true
private theorem target65655 : target (flat 65655) = 22670 := of_decide_eq_true (by kernel_check_true)
private theorem move65656 : moveTest 65656 = true := by kernel_check_true
private theorem target65656 : target (flat 65656) = 22667 := of_decide_eq_true (by kernel_check_true)
private theorem move65657 : moveTest 65657 = true := by kernel_check_true
private theorem target65657 : target (flat 65657) = 22663 := of_decide_eq_true (by kernel_check_true)
private theorem move65658 : moveTest 65658 = true := by kernel_check_true
private theorem target65658 : target (flat 65658) = 22664 := of_decide_eq_true (by kernel_check_true)
private theorem move65659 : moveTest 65659 = true := by kernel_check_true
private theorem target65659 : target (flat 65659) = 22671 := of_decide_eq_true (by kernel_check_true)
private theorem move65660 : moveTest 65660 = true := by kernel_check_true
private theorem target65660 : target (flat 65660) = 22668 := of_decide_eq_true (by kernel_check_true)
private theorem move65661 : moveTest 65661 = true := by kernel_check_true
private theorem target65661 : target (flat 65661) = 22669 := of_decide_eq_true (by kernel_check_true)
private theorem move65662 : moveTest 65662 = true := by kernel_check_true
private theorem target65662 : target (flat 65662) = 22666 := of_decide_eq_true (by kernel_check_true)
private theorem move65663 : moveTest 65663 = true := by kernel_check_true
private theorem target65663 : target (flat 65663) = 22666 := of_decide_eq_true (by kernel_check_true)
private theorem move65664 : moveTest 65664 = true := by kernel_check_true
private theorem target65664 : target (flat 65664) = 22668 := of_decide_eq_true (by kernel_check_true)
private theorem move65665 : moveTest 65665 = true := by kernel_check_true
private theorem target65665 : target (flat 65665) = 22665 := of_decide_eq_true (by kernel_check_true)
private theorem move65666 : moveTest 65666 = true := by kernel_check_true
private theorem target65666 : target (flat 65666) = 22662 := of_decide_eq_true (by kernel_check_true)
private theorem move65667 : moveTest 65667 = true := by kernel_check_true
private theorem target65667 : target (flat 65667) = 22662 := of_decide_eq_true (by kernel_check_true)
private theorem move65668 : moveTest 65668 = true := by kernel_check_true
private theorem target65668 : target (flat 65668) = 22665 := of_decide_eq_true (by kernel_check_true)
private theorem move65669 : moveTest 65669 = true := by kernel_check_true
private theorem target65669 : target (flat 65669) = 22671 := of_decide_eq_true (by kernel_check_true)
private theorem move65670 : moveTest 65670 = true := by kernel_check_true
private theorem target65670 : target (flat 65670) = 22668 := of_decide_eq_true (by kernel_check_true)
private theorem move65671 : moveTest 65671 = true := by kernel_check_true
private theorem target65671 : target (flat 65671) = 22669 := of_decide_eq_true (by kernel_check_true)
private theorem move65672 : moveTest 65672 = true := by kernel_check_true
private theorem target65672 : target (flat 65672) = 22666 := of_decide_eq_true (by kernel_check_true)
private theorem move65673 : moveTest 65673 = true := by kernel_check_true
private theorem target65673 : target (flat 65673) = 22666 := of_decide_eq_true (by kernel_check_true)
private theorem move65674 : moveTest 65674 = true := by kernel_check_true
private theorem target65674 : target (flat 65674) = 22668 := of_decide_eq_true (by kernel_check_true)
private theorem move65675 : moveTest 65675 = true := by kernel_check_true
private theorem target65675 : target (flat 65675) = 22665 := of_decide_eq_true (by kernel_check_true)
private theorem move65676 : moveTest 65676 = true := by kernel_check_true
private theorem target65676 : target (flat 65676) = 22662 := of_decide_eq_true (by kernel_check_true)
private theorem move65677 : moveTest 65677 = true := by kernel_check_true
private theorem target65677 : target (flat 65677) = 22662 := of_decide_eq_true (by kernel_check_true)
private theorem move65678 : moveTest 65678 = true := by kernel_check_true
private theorem target65678 : target (flat 65678) = 22665 := of_decide_eq_true (by kernel_check_true)
private theorem move65679 : moveTest 65679 = true := by kernel_check_true
private theorem target65679 : target (flat 65679) = 22670 := of_decide_eq_true (by kernel_check_true)
private theorem move65680 : moveTest 65680 = true := by kernel_check_true
private theorem target65680 : target (flat 65680) = 22667 := of_decide_eq_true (by kernel_check_true)
private theorem move65681 : moveTest 65681 = true := by kernel_check_true
private theorem target65681 : target (flat 65681) = 22664 := of_decide_eq_true (by kernel_check_true)
private theorem move65682 : moveTest 65682 = true := by kernel_check_true
private theorem target65682 : target (flat 65682) = 22663 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 374 0 = 65643 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 374 = 65683 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 374 id < 116067)
    (h : address 374 id < RankThreeLowData.upper 374) :
    moveTest (address 374 id) = true ∧
    let t := target (flat (address 374 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 374 id = address 374 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 65643 = true ∧ _
    rw [target65643]
    exact ⟨move65643, price22659, caps22659⟩
  · change moveTest 65644 = true ∧ _
    rw [target65644]
    exact ⟨move65644, price22659, caps22659⟩
  · change moveTest 65645 = true ∧ _
    rw [target65645]
    exact ⟨move65645, price22659, caps22659⟩
  · change moveTest 65646 = true ∧ _
    rw [target65646]
    exact ⟨move65646, price22659, caps22659⟩
  · change moveTest 65647 = true ∧ _
    rw [target65647]
    exact ⟨move65647, price22660, caps22660⟩
  · change moveTest 65648 = true ∧ _
    rw [target65648]
    exact ⟨move65648, price22660, caps22660⟩
  · change moveTest 65649 = true ∧ _
    rw [target65649]
    exact ⟨move65649, price22657, caps22657⟩
  · change moveTest 65650 = true ∧ _
    rw [target65650]
    exact ⟨move65650, price22661, caps22661⟩
  · change moveTest 65651 = true ∧ _
    rw [target65651]
    exact ⟨move65651, price22658, caps22658⟩
  · change moveTest 65652 = true ∧ _
    rw [target65652]
    exact ⟨move65652, price22657, caps22657⟩
  · change moveTest 65653 = true ∧ _
    rw [target65653]
    exact ⟨move65653, price22658, caps22658⟩
  · change moveTest 65654 = true ∧ _
    rw [target65654]
    exact ⟨move65654, price22661, caps22661⟩
  · change moveTest 65655 = true ∧ _
    rw [target65655]
    exact ⟨move65655, price22670, caps22670⟩
  · change moveTest 65656 = true ∧ _
    rw [target65656]
    exact ⟨move65656, price22667, caps22667⟩
  · change moveTest 65657 = true ∧ _
    rw [target65657]
    exact ⟨move65657, price22663, caps22663⟩
  · change moveTest 65658 = true ∧ _
    rw [target65658]
    exact ⟨move65658, price22664, caps22664⟩
  · change moveTest 65659 = true ∧ _
    rw [target65659]
    exact ⟨move65659, price22671, caps22671⟩
  · change moveTest 65660 = true ∧ _
    rw [target65660]
    exact ⟨move65660, price22668, caps22668⟩
  · change moveTest 65661 = true ∧ _
    rw [target65661]
    exact ⟨move65661, price22669, caps22669⟩
  · change moveTest 65662 = true ∧ _
    rw [target65662]
    exact ⟨move65662, price22666, caps22666⟩
  · change moveTest 65663 = true ∧ _
    rw [target65663]
    exact ⟨move65663, price22666, caps22666⟩
  · change moveTest 65664 = true ∧ _
    rw [target65664]
    exact ⟨move65664, price22668, caps22668⟩
  · change moveTest 65665 = true ∧ _
    rw [target65665]
    exact ⟨move65665, price22665, caps22665⟩
  · change moveTest 65666 = true ∧ _
    rw [target65666]
    exact ⟨move65666, price22662, caps22662⟩
  · change moveTest 65667 = true ∧ _
    rw [target65667]
    exact ⟨move65667, price22662, caps22662⟩
  · change moveTest 65668 = true ∧ _
    rw [target65668]
    exact ⟨move65668, price22665, caps22665⟩
  · change moveTest 65669 = true ∧ _
    rw [target65669]
    exact ⟨move65669, price22671, caps22671⟩
  · change moveTest 65670 = true ∧ _
    rw [target65670]
    exact ⟨move65670, price22668, caps22668⟩
  · change moveTest 65671 = true ∧ _
    rw [target65671]
    exact ⟨move65671, price22669, caps22669⟩
  · change moveTest 65672 = true ∧ _
    rw [target65672]
    exact ⟨move65672, price22666, caps22666⟩
  · change moveTest 65673 = true ∧ _
    rw [target65673]
    exact ⟨move65673, price22666, caps22666⟩
  · change moveTest 65674 = true ∧ _
    rw [target65674]
    exact ⟨move65674, price22668, caps22668⟩
  · change moveTest 65675 = true ∧ _
    rw [target65675]
    exact ⟨move65675, price22665, caps22665⟩
  · change moveTest 65676 = true ∧ _
    rw [target65676]
    exact ⟨move65676, price22662, caps22662⟩
  · change moveTest 65677 = true ∧ _
    rw [target65677]
    exact ⟨move65677, price22662, caps22662⟩
  · change moveTest 65678 = true ∧ _
    rw [target65678]
    exact ⟨move65678, price22665, caps22665⟩
  · change moveTest 65679 = true ∧ _
    rw [target65679]
    exact ⟨move65679, price22670, caps22670⟩
  · change moveTest 65680 = true ∧ _
    rw [target65680]
    exact ⟨move65680, price22667, caps22667⟩
  · change moveTest 65681 = true ∧ _
    rw [target65681]
    exact ⟨move65681, price22664, caps22664⟩
  · change moveTest 65682 = true ∧ _
    rw [target65682]
    exact ⟨move65682, price22663, caps22663⟩

theorem checked374Local : Checked (Archive.basis 3 374) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row374.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 374 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal374
    (row374.sound (by decide) tags374 terminal374 replay374) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index374.hits (RankThreeLowData.stars 374) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index374.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 374 localChecks id ordered f high


#print axioms checked374Local

end Levine.RankThreeLowCharts.Chart374
