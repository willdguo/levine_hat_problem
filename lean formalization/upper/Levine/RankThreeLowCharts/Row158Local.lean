import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0158

namespace Levine.RankThreeLowCharts.Chart158
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price12554 : RankThreeLowModel.test 12554 = true := by kernel_check_true

private theorem capChecks12554 :
    let q := RankThreeLowModel.row 12554
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12554 :
    let q := RankThreeLowModel.row 12554
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12554 x (List.mem_finRange x)

private theorem price12555 : RankThreeLowModel.test 12555 = true := by kernel_check_true

private theorem capChecks12555 :
    let q := RankThreeLowModel.row 12555
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12555 :
    let q := RankThreeLowModel.row 12555
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12555 x (List.mem_finRange x)

private theorem price12556 : RankThreeLowModel.test 12556 = true := by kernel_check_true

private theorem capChecks12556 :
    let q := RankThreeLowModel.row 12556
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12556 :
    let q := RankThreeLowModel.row 12556
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12556 x (List.mem_finRange x)

private theorem price12557 : RankThreeLowModel.test 12557 = true := by kernel_check_true

private theorem capChecks12557 :
    let q := RankThreeLowModel.row 12557
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12557 :
    let q := RankThreeLowModel.row 12557
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12557 x (List.mem_finRange x)

private theorem price12558 : RankThreeLowModel.test 12558 = true := by kernel_check_true

private theorem capChecks12558 :
    let q := RankThreeLowModel.row 12558
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12558 :
    let q := RankThreeLowModel.row 12558
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12558 x (List.mem_finRange x)

private theorem price12559 : RankThreeLowModel.test 12559 = true := by kernel_check_true

private theorem capChecks12559 :
    let q := RankThreeLowModel.row 12559
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12559 :
    let q := RankThreeLowModel.row 12559
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12559 x (List.mem_finRange x)

private theorem price12560 : RankThreeLowModel.test 12560 = true := by kernel_check_true

private theorem capChecks12560 :
    let q := RankThreeLowModel.row 12560
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12560 :
    let q := RankThreeLowModel.row 12560
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12560 x (List.mem_finRange x)

private theorem price12561 : RankThreeLowModel.test 12561 = true := by kernel_check_true

private theorem capChecks12561 :
    let q := RankThreeLowModel.row 12561
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12561 :
    let q := RankThreeLowModel.row 12561
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12561 x (List.mem_finRange x)

private theorem price12562 : RankThreeLowModel.test 12562 = true := by kernel_check_true

private theorem capChecks12562 :
    let q := RankThreeLowModel.row 12562
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12562 :
    let q := RankThreeLowModel.row 12562
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12562 x (List.mem_finRange x)

private theorem price12563 : RankThreeLowModel.test 12563 = true := by kernel_check_true

private theorem capChecks12563 :
    let q := RankThreeLowModel.row 12563
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12563 :
    let q := RankThreeLowModel.row 12563
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12563 x (List.mem_finRange x)

private theorem price12564 : RankThreeLowModel.test 12564 = true := by kernel_check_true

private theorem capChecks12564 :
    let q := RankThreeLowModel.row 12564
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12564 :
    let q := RankThreeLowModel.row 12564
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12564 x (List.mem_finRange x)

private theorem price12565 : RankThreeLowModel.test 12565 = true := by kernel_check_true

private theorem capChecks12565 :
    let q := RankThreeLowModel.row 12565
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12565 :
    let q := RankThreeLowModel.row 12565
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12565 x (List.mem_finRange x)
private theorem move39737 : moveTest 39737 = true := by kernel_check_true
private theorem target39737 : target (flat 39737) = 12562 := of_decide_eq_true (by kernel_check_true)
private theorem move39738 : moveTest 39738 = true := by kernel_check_true
private theorem target39738 : target (flat 39738) = 12562 := of_decide_eq_true (by kernel_check_true)
private theorem move39739 : moveTest 39739 = true := by kernel_check_true
private theorem target39739 : target (flat 39739) = 12559 := of_decide_eq_true (by kernel_check_true)
private theorem move39740 : moveTest 39740 = true := by kernel_check_true
private theorem target39740 : target (flat 39740) = 12559 := of_decide_eq_true (by kernel_check_true)
private theorem move39741 : moveTest 39741 = true := by kernel_check_true
private theorem target39741 : target (flat 39741) = 12560 := of_decide_eq_true (by kernel_check_true)
private theorem move39742 : moveTest 39742 = true := by kernel_check_true
private theorem target39742 : target (flat 39742) = 12563 := of_decide_eq_true (by kernel_check_true)
private theorem move39743 : moveTest 39743 = true := by kernel_check_true
private theorem target39743 : target (flat 39743) = 12561 := of_decide_eq_true (by kernel_check_true)
private theorem move39744 : moveTest 39744 = true := by kernel_check_true
private theorem target39744 : target (flat 39744) = 12555 := of_decide_eq_true (by kernel_check_true)
private theorem move39745 : moveTest 39745 = true := by kernel_check_true
private theorem target39745 : target (flat 39745) = 12565 := of_decide_eq_true (by kernel_check_true)
private theorem move39746 : moveTest 39746 = true := by kernel_check_true
private theorem target39746 : target (flat 39746) = 12561 := of_decide_eq_true (by kernel_check_true)
private theorem move39747 : moveTest 39747 = true := by kernel_check_true
private theorem target39747 : target (flat 39747) = 12563 := of_decide_eq_true (by kernel_check_true)
private theorem move39748 : moveTest 39748 = true := by kernel_check_true
private theorem target39748 : target (flat 39748) = 12560 := of_decide_eq_true (by kernel_check_true)
private theorem move39749 : moveTest 39749 = true := by kernel_check_true
private theorem target39749 : target (flat 39749) = 12555 := of_decide_eq_true (by kernel_check_true)
private theorem move39750 : moveTest 39750 = true := by kernel_check_true
private theorem target39750 : target (flat 39750) = 12565 := of_decide_eq_true (by kernel_check_true)
private theorem move39751 : moveTest 39751 = true := by kernel_check_true
private theorem target39751 : target (flat 39751) = 12556 := of_decide_eq_true (by kernel_check_true)
private theorem move39752 : moveTest 39752 = true := by kernel_check_true
private theorem target39752 : target (flat 39752) = 12558 := of_decide_eq_true (by kernel_check_true)
private theorem move39753 : moveTest 39753 = true := by kernel_check_true
private theorem target39753 : target (flat 39753) = 12557 := of_decide_eq_true (by kernel_check_true)
private theorem move39754 : moveTest 39754 = true := by kernel_check_true
private theorem target39754 : target (flat 39754) = 12554 := of_decide_eq_true (by kernel_check_true)
private theorem move39755 : moveTest 39755 = true := by kernel_check_true
private theorem target39755 : target (flat 39755) = 12564 := of_decide_eq_true (by kernel_check_true)
private theorem move39756 : moveTest 39756 = true := by kernel_check_true
private theorem target39756 : target (flat 39756) = 12557 := of_decide_eq_true (by kernel_check_true)
private theorem move39757 : moveTest 39757 = true := by kernel_check_true
private theorem target39757 : target (flat 39757) = 12558 := of_decide_eq_true (by kernel_check_true)
private theorem move39758 : moveTest 39758 = true := by kernel_check_true
private theorem target39758 : target (flat 39758) = 12556 := of_decide_eq_true (by kernel_check_true)
private theorem move39759 : moveTest 39759 = true := by kernel_check_true
private theorem target39759 : target (flat 39759) = 12554 := of_decide_eq_true (by kernel_check_true)
private theorem move39760 : moveTest 39760 = true := by kernel_check_true
private theorem target39760 : target (flat 39760) = 12564 := of_decide_eq_true (by kernel_check_true)
private theorem move39761 : moveTest 39761 = true := by kernel_check_true
private theorem target39761 : target (flat 39761) = 12558 := of_decide_eq_true (by kernel_check_true)
private theorem move39762 : moveTest 39762 = true := by kernel_check_true
private theorem target39762 : target (flat 39762) = 12558 := of_decide_eq_true (by kernel_check_true)
private theorem move39763 : moveTest 39763 = true := by kernel_check_true
private theorem target39763 : target (flat 39763) = 12563 := of_decide_eq_true (by kernel_check_true)
private theorem move39764 : moveTest 39764 = true := by kernel_check_true
private theorem target39764 : target (flat 39764) = 12563 := of_decide_eq_true (by kernel_check_true)
private theorem move39765 : moveTest 39765 = true := by kernel_check_true
private theorem target39765 : target (flat 39765) = 12556 := of_decide_eq_true (by kernel_check_true)
private theorem move39766 : moveTest 39766 = true := by kernel_check_true
private theorem target39766 : target (flat 39766) = 12559 := of_decide_eq_true (by kernel_check_true)
private theorem move39767 : moveTest 39767 = true := by kernel_check_true
private theorem target39767 : target (flat 39767) = 12557 := of_decide_eq_true (by kernel_check_true)
private theorem move39768 : moveTest 39768 = true := by kernel_check_true
private theorem target39768 : target (flat 39768) = 12554 := of_decide_eq_true (by kernel_check_true)
private theorem move39769 : moveTest 39769 = true := by kernel_check_true
private theorem target39769 : target (flat 39769) = 12564 := of_decide_eq_true (by kernel_check_true)
private theorem move39770 : moveTest 39770 = true := by kernel_check_true
private theorem target39770 : target (flat 39770) = 12557 := of_decide_eq_true (by kernel_check_true)
private theorem move39771 : moveTest 39771 = true := by kernel_check_true
private theorem target39771 : target (flat 39771) = 12559 := of_decide_eq_true (by kernel_check_true)
private theorem move39772 : moveTest 39772 = true := by kernel_check_true
private theorem target39772 : target (flat 39772) = 12556 := of_decide_eq_true (by kernel_check_true)
private theorem move39773 : moveTest 39773 = true := by kernel_check_true
private theorem target39773 : target (flat 39773) = 12554 := of_decide_eq_true (by kernel_check_true)
private theorem move39774 : moveTest 39774 = true := by kernel_check_true
private theorem target39774 : target (flat 39774) = 12564 := of_decide_eq_true (by kernel_check_true)
private theorem move39775 : moveTest 39775 = true := by kernel_check_true
private theorem target39775 : target (flat 39775) = 12560 := of_decide_eq_true (by kernel_check_true)
private theorem move39776 : moveTest 39776 = true := by kernel_check_true
private theorem target39776 : target (flat 39776) = 12562 := of_decide_eq_true (by kernel_check_true)
private theorem move39777 : moveTest 39777 = true := by kernel_check_true
private theorem target39777 : target (flat 39777) = 12561 := of_decide_eq_true (by kernel_check_true)
private theorem move39778 : moveTest 39778 = true := by kernel_check_true
private theorem target39778 : target (flat 39778) = 12555 := of_decide_eq_true (by kernel_check_true)
private theorem move39779 : moveTest 39779 = true := by kernel_check_true
private theorem target39779 : target (flat 39779) = 12565 := of_decide_eq_true (by kernel_check_true)
private theorem move39780 : moveTest 39780 = true := by kernel_check_true
private theorem target39780 : target (flat 39780) = 12561 := of_decide_eq_true (by kernel_check_true)
private theorem move39781 : moveTest 39781 = true := by kernel_check_true
private theorem target39781 : target (flat 39781) = 12562 := of_decide_eq_true (by kernel_check_true)
private theorem move39782 : moveTest 39782 = true := by kernel_check_true
private theorem target39782 : target (flat 39782) = 12560 := of_decide_eq_true (by kernel_check_true)
private theorem move39783 : moveTest 39783 = true := by kernel_check_true
private theorem target39783 : target (flat 39783) = 12555 := of_decide_eq_true (by kernel_check_true)
private theorem move39784 : moveTest 39784 = true := by kernel_check_true
private theorem target39784 : target (flat 39784) = 12565 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 158 0 = 39737 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 158 = 39785 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 158 id < 116067)
    (h : address 158 id < RankThreeLowData.upper 158) :
    moveTest (address 158 id) = true ∧
    let t := target (flat (address 158 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 158 id = address 158 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 39737 = true ∧ _
    rw [target39737]
    exact ⟨move39737, price12562, caps12562⟩
  · change moveTest 39738 = true ∧ _
    rw [target39738]
    exact ⟨move39738, price12562, caps12562⟩
  · change moveTest 39739 = true ∧ _
    rw [target39739]
    exact ⟨move39739, price12559, caps12559⟩
  · change moveTest 39740 = true ∧ _
    rw [target39740]
    exact ⟨move39740, price12559, caps12559⟩
  · change moveTest 39741 = true ∧ _
    rw [target39741]
    exact ⟨move39741, price12560, caps12560⟩
  · change moveTest 39742 = true ∧ _
    rw [target39742]
    exact ⟨move39742, price12563, caps12563⟩
  · change moveTest 39743 = true ∧ _
    rw [target39743]
    exact ⟨move39743, price12561, caps12561⟩
  · change moveTest 39744 = true ∧ _
    rw [target39744]
    exact ⟨move39744, price12555, caps12555⟩
  · change moveTest 39745 = true ∧ _
    rw [target39745]
    exact ⟨move39745, price12565, caps12565⟩
  · change moveTest 39746 = true ∧ _
    rw [target39746]
    exact ⟨move39746, price12561, caps12561⟩
  · change moveTest 39747 = true ∧ _
    rw [target39747]
    exact ⟨move39747, price12563, caps12563⟩
  · change moveTest 39748 = true ∧ _
    rw [target39748]
    exact ⟨move39748, price12560, caps12560⟩
  · change moveTest 39749 = true ∧ _
    rw [target39749]
    exact ⟨move39749, price12555, caps12555⟩
  · change moveTest 39750 = true ∧ _
    rw [target39750]
    exact ⟨move39750, price12565, caps12565⟩
  · change moveTest 39751 = true ∧ _
    rw [target39751]
    exact ⟨move39751, price12556, caps12556⟩
  · change moveTest 39752 = true ∧ _
    rw [target39752]
    exact ⟨move39752, price12558, caps12558⟩
  · change moveTest 39753 = true ∧ _
    rw [target39753]
    exact ⟨move39753, price12557, caps12557⟩
  · change moveTest 39754 = true ∧ _
    rw [target39754]
    exact ⟨move39754, price12554, caps12554⟩
  · change moveTest 39755 = true ∧ _
    rw [target39755]
    exact ⟨move39755, price12564, caps12564⟩
  · change moveTest 39756 = true ∧ _
    rw [target39756]
    exact ⟨move39756, price12557, caps12557⟩
  · change moveTest 39757 = true ∧ _
    rw [target39757]
    exact ⟨move39757, price12558, caps12558⟩
  · change moveTest 39758 = true ∧ _
    rw [target39758]
    exact ⟨move39758, price12556, caps12556⟩
  · change moveTest 39759 = true ∧ _
    rw [target39759]
    exact ⟨move39759, price12554, caps12554⟩
  · change moveTest 39760 = true ∧ _
    rw [target39760]
    exact ⟨move39760, price12564, caps12564⟩
  · change moveTest 39761 = true ∧ _
    rw [target39761]
    exact ⟨move39761, price12558, caps12558⟩
  · change moveTest 39762 = true ∧ _
    rw [target39762]
    exact ⟨move39762, price12558, caps12558⟩
  · change moveTest 39763 = true ∧ _
    rw [target39763]
    exact ⟨move39763, price12563, caps12563⟩
  · change moveTest 39764 = true ∧ _
    rw [target39764]
    exact ⟨move39764, price12563, caps12563⟩
  · change moveTest 39765 = true ∧ _
    rw [target39765]
    exact ⟨move39765, price12556, caps12556⟩
  · change moveTest 39766 = true ∧ _
    rw [target39766]
    exact ⟨move39766, price12559, caps12559⟩
  · change moveTest 39767 = true ∧ _
    rw [target39767]
    exact ⟨move39767, price12557, caps12557⟩
  · change moveTest 39768 = true ∧ _
    rw [target39768]
    exact ⟨move39768, price12554, caps12554⟩
  · change moveTest 39769 = true ∧ _
    rw [target39769]
    exact ⟨move39769, price12564, caps12564⟩
  · change moveTest 39770 = true ∧ _
    rw [target39770]
    exact ⟨move39770, price12557, caps12557⟩
  · change moveTest 39771 = true ∧ _
    rw [target39771]
    exact ⟨move39771, price12559, caps12559⟩
  · change moveTest 39772 = true ∧ _
    rw [target39772]
    exact ⟨move39772, price12556, caps12556⟩
  · change moveTest 39773 = true ∧ _
    rw [target39773]
    exact ⟨move39773, price12554, caps12554⟩
  · change moveTest 39774 = true ∧ _
    rw [target39774]
    exact ⟨move39774, price12564, caps12564⟩
  · change moveTest 39775 = true ∧ _
    rw [target39775]
    exact ⟨move39775, price12560, caps12560⟩
  · change moveTest 39776 = true ∧ _
    rw [target39776]
    exact ⟨move39776, price12562, caps12562⟩
  · change moveTest 39777 = true ∧ _
    rw [target39777]
    exact ⟨move39777, price12561, caps12561⟩
  · change moveTest 39778 = true ∧ _
    rw [target39778]
    exact ⟨move39778, price12555, caps12555⟩
  · change moveTest 39779 = true ∧ _
    rw [target39779]
    exact ⟨move39779, price12565, caps12565⟩
  · change moveTest 39780 = true ∧ _
    rw [target39780]
    exact ⟨move39780, price12561, caps12561⟩
  · change moveTest 39781 = true ∧ _
    rw [target39781]
    exact ⟨move39781, price12562, caps12562⟩
  · change moveTest 39782 = true ∧ _
    rw [target39782]
    exact ⟨move39782, price12560, caps12560⟩
  · change moveTest 39783 = true ∧ _
    rw [target39783]
    exact ⟨move39783, price12555, caps12555⟩
  · change moveTest 39784 = true ∧ _
    rw [target39784]
    exact ⟨move39784, price12565, caps12565⟩

theorem checked158Local : Checked (Archive.basis 3 158) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row158.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 158 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal158
    (row158.sound (by decide) tags158 terminal158 replay158) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index158.hits (RankThreeLowData.stars 158) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index158.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 158 localChecks id ordered f high


#print axioms checked158Local

end Levine.RankThreeLowCharts.Chart158
