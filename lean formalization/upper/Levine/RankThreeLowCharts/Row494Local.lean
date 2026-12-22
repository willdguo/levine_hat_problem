import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0494

namespace Levine.RankThreeLowCharts.Chart494
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price30128 : RankThreeLowModel.test 30128 = true := by kernel_check_true

private theorem capChecks30128 :
    let q := RankThreeLowModel.row 30128
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30128 :
    let q := RankThreeLowModel.row 30128
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30128 x (List.mem_finRange x)

private theorem price30129 : RankThreeLowModel.test 30129 = true := by kernel_check_true

private theorem capChecks30129 :
    let q := RankThreeLowModel.row 30129
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30129 :
    let q := RankThreeLowModel.row 30129
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30129 x (List.mem_finRange x)

private theorem price30130 : RankThreeLowModel.test 30130 = true := by kernel_check_true

private theorem capChecks30130 :
    let q := RankThreeLowModel.row 30130
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30130 :
    let q := RankThreeLowModel.row 30130
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30130 x (List.mem_finRange x)

private theorem price30131 : RankThreeLowModel.test 30131 = true := by kernel_check_true

private theorem capChecks30131 :
    let q := RankThreeLowModel.row 30131
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30131 :
    let q := RankThreeLowModel.row 30131
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30131 x (List.mem_finRange x)

private theorem price30132 : RankThreeLowModel.test 30132 = true := by kernel_check_true

private theorem capChecks30132 :
    let q := RankThreeLowModel.row 30132
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30132 :
    let q := RankThreeLowModel.row 30132
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30132 x (List.mem_finRange x)

private theorem price30133 : RankThreeLowModel.test 30133 = true := by kernel_check_true

private theorem capChecks30133 :
    let q := RankThreeLowModel.row 30133
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30133 :
    let q := RankThreeLowModel.row 30133
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30133 x (List.mem_finRange x)

private theorem price30134 : RankThreeLowModel.test 30134 = true := by kernel_check_true

private theorem capChecks30134 :
    let q := RankThreeLowModel.row 30134
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30134 :
    let q := RankThreeLowModel.row 30134
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30134 x (List.mem_finRange x)

private theorem price30135 : RankThreeLowModel.test 30135 = true := by kernel_check_true

private theorem capChecks30135 :
    let q := RankThreeLowModel.row 30135
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30135 :
    let q := RankThreeLowModel.row 30135
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30135 x (List.mem_finRange x)

private theorem price30136 : RankThreeLowModel.test 30136 = true := by kernel_check_true

private theorem capChecks30136 :
    let q := RankThreeLowModel.row 30136
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30136 :
    let q := RankThreeLowModel.row 30136
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30136 x (List.mem_finRange x)

private theorem price30137 : RankThreeLowModel.test 30137 = true := by kernel_check_true

private theorem capChecks30137 :
    let q := RankThreeLowModel.row 30137
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps30137 :
    let q := RankThreeLowModel.row 30137
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks30137 x (List.mem_finRange x)
private theorem move78714 : moveTest 78714 = true := by kernel_check_true
private theorem target78714 : target (flat 78714) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78715 : moveTest 78715 = true := by kernel_check_true
private theorem target78715 : target (flat 78715) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78716 : moveTest 78716 = true := by kernel_check_true
private theorem target78716 : target (flat 78716) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78717 : moveTest 78717 = true := by kernel_check_true
private theorem target78717 : target (flat 78717) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78718 : moveTest 78718 = true := by kernel_check_true
private theorem target78718 : target (flat 78718) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78719 : moveTest 78719 = true := by kernel_check_true
private theorem target78719 : target (flat 78719) = 30131 := of_decide_eq_true (by kernel_check_true)
private theorem move78720 : moveTest 78720 = true := by kernel_check_true
private theorem target78720 : target (flat 78720) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78721 : moveTest 78721 = true := by kernel_check_true
private theorem target78721 : target (flat 78721) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78722 : moveTest 78722 = true := by kernel_check_true
private theorem target78722 : target (flat 78722) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78723 : moveTest 78723 = true := by kernel_check_true
private theorem target78723 : target (flat 78723) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78724 : moveTest 78724 = true := by kernel_check_true
private theorem target78724 : target (flat 78724) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78725 : moveTest 78725 = true := by kernel_check_true
private theorem target78725 : target (flat 78725) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78726 : moveTest 78726 = true := by kernel_check_true
private theorem target78726 : target (flat 78726) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78727 : moveTest 78727 = true := by kernel_check_true
private theorem target78727 : target (flat 78727) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78728 : moveTest 78728 = true := by kernel_check_true
private theorem target78728 : target (flat 78728) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78729 : moveTest 78729 = true := by kernel_check_true
private theorem target78729 : target (flat 78729) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78730 : moveTest 78730 = true := by kernel_check_true
private theorem target78730 : target (flat 78730) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78731 : moveTest 78731 = true := by kernel_check_true
private theorem target78731 : target (flat 78731) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78732 : moveTest 78732 = true := by kernel_check_true
private theorem target78732 : target (flat 78732) = 30131 := of_decide_eq_true (by kernel_check_true)
private theorem move78733 : moveTest 78733 = true := by kernel_check_true
private theorem target78733 : target (flat 78733) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78734 : moveTest 78734 = true := by kernel_check_true
private theorem target78734 : target (flat 78734) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78735 : moveTest 78735 = true := by kernel_check_true
private theorem target78735 : target (flat 78735) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78736 : moveTest 78736 = true := by kernel_check_true
private theorem target78736 : target (flat 78736) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78737 : moveTest 78737 = true := by kernel_check_true
private theorem target78737 : target (flat 78737) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78738 : moveTest 78738 = true := by kernel_check_true
private theorem target78738 : target (flat 78738) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78739 : moveTest 78739 = true := by kernel_check_true
private theorem target78739 : target (flat 78739) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78740 : moveTest 78740 = true := by kernel_check_true
private theorem target78740 : target (flat 78740) = 30131 := of_decide_eq_true (by kernel_check_true)
private theorem move78741 : moveTest 78741 = true := by kernel_check_true
private theorem target78741 : target (flat 78741) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78742 : moveTest 78742 = true := by kernel_check_true
private theorem target78742 : target (flat 78742) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78743 : moveTest 78743 = true := by kernel_check_true
private theorem target78743 : target (flat 78743) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78744 : moveTest 78744 = true := by kernel_check_true
private theorem target78744 : target (flat 78744) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78745 : moveTest 78745 = true := by kernel_check_true
private theorem target78745 : target (flat 78745) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78746 : moveTest 78746 = true := by kernel_check_true
private theorem target78746 : target (flat 78746) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78747 : moveTest 78747 = true := by kernel_check_true
private theorem target78747 : target (flat 78747) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78748 : moveTest 78748 = true := by kernel_check_true
private theorem target78748 : target (flat 78748) = 30131 := of_decide_eq_true (by kernel_check_true)
private theorem move78749 : moveTest 78749 = true := by kernel_check_true
private theorem target78749 : target (flat 78749) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78750 : moveTest 78750 = true := by kernel_check_true
private theorem target78750 : target (flat 78750) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78751 : moveTest 78751 = true := by kernel_check_true
private theorem target78751 : target (flat 78751) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78752 : moveTest 78752 = true := by kernel_check_true
private theorem target78752 : target (flat 78752) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78753 : moveTest 78753 = true := by kernel_check_true
private theorem target78753 : target (flat 78753) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78754 : moveTest 78754 = true := by kernel_check_true
private theorem target78754 : target (flat 78754) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78755 : moveTest 78755 = true := by kernel_check_true
private theorem target78755 : target (flat 78755) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78756 : moveTest 78756 = true := by kernel_check_true
private theorem target78756 : target (flat 78756) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78757 : moveTest 78757 = true := by kernel_check_true
private theorem target78757 : target (flat 78757) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78758 : moveTest 78758 = true := by kernel_check_true
private theorem target78758 : target (flat 78758) = 30131 := of_decide_eq_true (by kernel_check_true)
private theorem move78759 : moveTest 78759 = true := by kernel_check_true
private theorem target78759 : target (flat 78759) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78760 : moveTest 78760 = true := by kernel_check_true
private theorem target78760 : target (flat 78760) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78761 : moveTest 78761 = true := by kernel_check_true
private theorem target78761 : target (flat 78761) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78762 : moveTest 78762 = true := by kernel_check_true
private theorem target78762 : target (flat 78762) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78763 : moveTest 78763 = true := by kernel_check_true
private theorem target78763 : target (flat 78763) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78764 : moveTest 78764 = true := by kernel_check_true
private theorem target78764 : target (flat 78764) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78765 : moveTest 78765 = true := by kernel_check_true
private theorem target78765 : target (flat 78765) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78766 : moveTest 78766 = true := by kernel_check_true
private theorem target78766 : target (flat 78766) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78767 : moveTest 78767 = true := by kernel_check_true
private theorem target78767 : target (flat 78767) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78768 : moveTest 78768 = true := by kernel_check_true
private theorem target78768 : target (flat 78768) = 30131 := of_decide_eq_true (by kernel_check_true)
private theorem move78769 : moveTest 78769 = true := by kernel_check_true
private theorem target78769 : target (flat 78769) = 30131 := of_decide_eq_true (by kernel_check_true)
private theorem move78770 : moveTest 78770 = true := by kernel_check_true
private theorem target78770 : target (flat 78770) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78771 : moveTest 78771 = true := by kernel_check_true
private theorem target78771 : target (flat 78771) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78772 : moveTest 78772 = true := by kernel_check_true
private theorem target78772 : target (flat 78772) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78773 : moveTest 78773 = true := by kernel_check_true
private theorem target78773 : target (flat 78773) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78774 : moveTest 78774 = true := by kernel_check_true
private theorem target78774 : target (flat 78774) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78775 : moveTest 78775 = true := by kernel_check_true
private theorem target78775 : target (flat 78775) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78776 : moveTest 78776 = true := by kernel_check_true
private theorem target78776 : target (flat 78776) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78777 : moveTest 78777 = true := by kernel_check_true
private theorem target78777 : target (flat 78777) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78778 : moveTest 78778 = true := by kernel_check_true
private theorem target78778 : target (flat 78778) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78779 : moveTest 78779 = true := by kernel_check_true
private theorem target78779 : target (flat 78779) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78780 : moveTest 78780 = true := by kernel_check_true
private theorem target78780 : target (flat 78780) = 30128 := of_decide_eq_true (by kernel_check_true)
private theorem move78781 : moveTest 78781 = true := by kernel_check_true
private theorem target78781 : target (flat 78781) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78782 : moveTest 78782 = true := by kernel_check_true
private theorem target78782 : target (flat 78782) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78783 : moveTest 78783 = true := by kernel_check_true
private theorem target78783 : target (flat 78783) = 30129 := of_decide_eq_true (by kernel_check_true)
private theorem move78784 : moveTest 78784 = true := by kernel_check_true
private theorem target78784 : target (flat 78784) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78785 : moveTest 78785 = true := by kernel_check_true
private theorem target78785 : target (flat 78785) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78786 : moveTest 78786 = true := by kernel_check_true
private theorem target78786 : target (flat 78786) = 30134 := of_decide_eq_true (by kernel_check_true)
private theorem move78787 : moveTest 78787 = true := by kernel_check_true
private theorem target78787 : target (flat 78787) = 30135 := of_decide_eq_true (by kernel_check_true)
private theorem move78788 : moveTest 78788 = true := by kernel_check_true
private theorem target78788 : target (flat 78788) = 30136 := of_decide_eq_true (by kernel_check_true)
private theorem move78789 : moveTest 78789 = true := by kernel_check_true
private theorem target78789 : target (flat 78789) = 30137 := of_decide_eq_true (by kernel_check_true)
private theorem move78790 : moveTest 78790 = true := by kernel_check_true
private theorem target78790 : target (flat 78790) = 30132 := of_decide_eq_true (by kernel_check_true)
private theorem move78791 : moveTest 78791 = true := by kernel_check_true
private theorem target78791 : target (flat 78791) = 30130 := of_decide_eq_true (by kernel_check_true)
private theorem move78792 : moveTest 78792 = true := by kernel_check_true
private theorem target78792 : target (flat 78792) = 30133 := of_decide_eq_true (by kernel_check_true)
private theorem move78793 : moveTest 78793 = true := by kernel_check_true
private theorem target78793 : target (flat 78793) = 30131 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 494 0 = 78714 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 494 = 78794 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 494 id < 116067)
    (h : address 494 id < RankThreeLowData.upper 494) :
    moveTest (address 494 id) = true ∧
    let t := target (flat (address 494 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 494 id = address 494 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 ∨ id = 58 ∨ id = 59 ∨ id = 60 ∨ id = 61 ∨ id = 62 ∨ id = 63 ∨ id = 64 ∨ id = 65 ∨ id = 66 ∨ id = 67 ∨ id = 68 ∨ id = 69 ∨ id = 70 ∨ id = 71 ∨ id = 72 ∨ id = 73 ∨ id = 74 ∨ id = 75 ∨ id = 76 ∨ id = 77 ∨ id = 78 ∨ id = 79 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 78714 = true ∧ _
    rw [target78714]
    exact ⟨move78714, price30137, caps30137⟩
  · change moveTest 78715 = true ∧ _
    rw [target78715]
    exact ⟨move78715, price30135, caps30135⟩
  · change moveTest 78716 = true ∧ _
    rw [target78716]
    exact ⟨move78716, price30136, caps30136⟩
  · change moveTest 78717 = true ∧ _
    rw [target78717]
    exact ⟨move78717, price30134, caps30134⟩
  · change moveTest 78718 = true ∧ _
    rw [target78718]
    exact ⟨move78718, price30128, caps30128⟩
  · change moveTest 78719 = true ∧ _
    rw [target78719]
    exact ⟨move78719, price30131, caps30131⟩
  · change moveTest 78720 = true ∧ _
    rw [target78720]
    exact ⟨move78720, price30134, caps30134⟩
  · change moveTest 78721 = true ∧ _
    rw [target78721]
    exact ⟨move78721, price30135, caps30135⟩
  · change moveTest 78722 = true ∧ _
    rw [target78722]
    exact ⟨move78722, price30130, caps30130⟩
  · change moveTest 78723 = true ∧ _
    rw [target78723]
    exact ⟨move78723, price30129, caps30129⟩
  · change moveTest 78724 = true ∧ _
    rw [target78724]
    exact ⟨move78724, price30133, caps30133⟩
  · change moveTest 78725 = true ∧ _
    rw [target78725]
    exact ⟨move78725, price30136, caps30136⟩
  · change moveTest 78726 = true ∧ _
    rw [target78726]
    exact ⟨move78726, price30137, caps30137⟩
  · change moveTest 78727 = true ∧ _
    rw [target78727]
    exact ⟨move78727, price30132, caps30132⟩
  · change moveTest 78728 = true ∧ _
    rw [target78728]
    exact ⟨move78728, price30135, caps30135⟩
  · change moveTest 78729 = true ∧ _
    rw [target78729]
    exact ⟨move78729, price30137, caps30137⟩
  · change moveTest 78730 = true ∧ _
    rw [target78730]
    exact ⟨move78730, price30134, caps30134⟩
  · change moveTest 78731 = true ∧ _
    rw [target78731]
    exact ⟨move78731, price30130, caps30130⟩
  · change moveTest 78732 = true ∧ _
    rw [target78732]
    exact ⟨move78732, price30131, caps30131⟩
  · change moveTest 78733 = true ∧ _
    rw [target78733]
    exact ⟨move78733, price30132, caps30132⟩
  · change moveTest 78734 = true ∧ _
    rw [target78734]
    exact ⟨move78734, price30133, caps30133⟩
  · change moveTest 78735 = true ∧ _
    rw [target78735]
    exact ⟨move78735, price30136, caps30136⟩
  · change moveTest 78736 = true ∧ _
    rw [target78736]
    exact ⟨move78736, price30128, caps30128⟩
  · change moveTest 78737 = true ∧ _
    rw [target78737]
    exact ⟨move78737, price30130, caps30130⟩
  · change moveTest 78738 = true ∧ _
    rw [target78738]
    exact ⟨move78738, price30135, caps30135⟩
  · change moveTest 78739 = true ∧ _
    rw [target78739]
    exact ⟨move78739, price30134, caps30134⟩
  · change moveTest 78740 = true ∧ _
    rw [target78740]
    exact ⟨move78740, price30131, caps30131⟩
  · change moveTest 78741 = true ∧ _
    rw [target78741]
    exact ⟨move78741, price30129, caps30129⟩
  · change moveTest 78742 = true ∧ _
    rw [target78742]
    exact ⟨move78742, price30132, caps30132⟩
  · change moveTest 78743 = true ∧ _
    rw [target78743]
    exact ⟨move78743, price30137, caps30137⟩
  · change moveTest 78744 = true ∧ _
    rw [target78744]
    exact ⟨move78744, price30136, caps30136⟩
  · change moveTest 78745 = true ∧ _
    rw [target78745]
    exact ⟨move78745, price30133, caps30133⟩
  · change moveTest 78746 = true ∧ _
    rw [target78746]
    exact ⟨move78746, price30130, caps30130⟩
  · change moveTest 78747 = true ∧ _
    rw [target78747]
    exact ⟨move78747, price30132, caps30132⟩
  · change moveTest 78748 = true ∧ _
    rw [target78748]
    exact ⟨move78748, price30131, caps30131⟩
  · change moveTest 78749 = true ∧ _
    rw [target78749]
    exact ⟨move78749, price30135, caps30135⟩
  · change moveTest 78750 = true ∧ _
    rw [target78750]
    exact ⟨move78750, price30134, caps30134⟩
  · change moveTest 78751 = true ∧ _
    rw [target78751]
    exact ⟨move78751, price30137, caps30137⟩
  · change moveTest 78752 = true ∧ _
    rw [target78752]
    exact ⟨move78752, price30136, caps30136⟩
  · change moveTest 78753 = true ∧ _
    rw [target78753]
    exact ⟨move78753, price30133, caps30133⟩
  · change moveTest 78754 = true ∧ _
    rw [target78754]
    exact ⟨move78754, price30129, caps30129⟩
  · change moveTest 78755 = true ∧ _
    rw [target78755]
    exact ⟨move78755, price30133, caps30133⟩
  · change moveTest 78756 = true ∧ _
    rw [target78756]
    exact ⟨move78756, price30136, caps30136⟩
  · change moveTest 78757 = true ∧ _
    rw [target78757]
    exact ⟨move78757, price30128, caps30128⟩
  · change moveTest 78758 = true ∧ _
    rw [target78758]
    exact ⟨move78758, price30131, caps30131⟩
  · change moveTest 78759 = true ∧ _
    rw [target78759]
    exact ⟨move78759, price30134, caps30134⟩
  · change moveTest 78760 = true ∧ _
    rw [target78760]
    exact ⟨move78760, price30129, caps30129⟩
  · change moveTest 78761 = true ∧ _
    rw [target78761]
    exact ⟨move78761, price30132, caps30132⟩
  · change moveTest 78762 = true ∧ _
    rw [target78762]
    exact ⟨move78762, price30137, caps30137⟩
  · change moveTest 78763 = true ∧ _
    rw [target78763]
    exact ⟨move78763, price30128, caps30128⟩
  · change moveTest 78764 = true ∧ _
    rw [target78764]
    exact ⟨move78764, price30130, caps30130⟩
  · change moveTest 78765 = true ∧ _
    rw [target78765]
    exact ⟨move78765, price30135, caps30135⟩
  · change moveTest 78766 = true ∧ _
    rw [target78766]
    exact ⟨move78766, price30128, caps30128⟩
  · change moveTest 78767 = true ∧ _
    rw [target78767]
    exact ⟨move78767, price30134, caps30134⟩
  · change moveTest 78768 = true ∧ _
    rw [target78768]
    exact ⟨move78768, price30131, caps30131⟩
  · change moveTest 78769 = true ∧ _
    rw [target78769]
    exact ⟨move78769, price30131, caps30131⟩
  · change moveTest 78770 = true ∧ _
    rw [target78770]
    exact ⟨move78770, price30130, caps30130⟩
  · change moveTest 78771 = true ∧ _
    rw [target78771]
    exact ⟨move78771, price30133, caps30133⟩
  · change moveTest 78772 = true ∧ _
    rw [target78772]
    exact ⟨move78772, price30132, caps30132⟩
  · change moveTest 78773 = true ∧ _
    rw [target78773]
    exact ⟨move78773, price30129, caps30129⟩
  · change moveTest 78774 = true ∧ _
    rw [target78774]
    exact ⟨move78774, price30136, caps30136⟩
  · change moveTest 78775 = true ∧ _
    rw [target78775]
    exact ⟨move78775, price30133, caps30133⟩
  · change moveTest 78776 = true ∧ _
    rw [target78776]
    exact ⟨move78776, price30128, caps30128⟩
  · change moveTest 78777 = true ∧ _
    rw [target78777]
    exact ⟨move78777, price30135, caps30135⟩
  · change moveTest 78778 = true ∧ _
    rw [target78778]
    exact ⟨move78778, price30130, caps30130⟩
  · change moveTest 78779 = true ∧ _
    rw [target78779]
    exact ⟨move78779, price30128, caps30128⟩
  · change moveTest 78780 = true ∧ _
    rw [target78780]
    exact ⟨move78780, price30128, caps30128⟩
  · change moveTest 78781 = true ∧ _
    rw [target78781]
    exact ⟨move78781, price30129, caps30129⟩
  · change moveTest 78782 = true ∧ _
    rw [target78782]
    exact ⟨move78782, price30129, caps30129⟩
  · change moveTest 78783 = true ∧ _
    rw [target78783]
    exact ⟨move78783, price30129, caps30129⟩
  · change moveTest 78784 = true ∧ _
    rw [target78784]
    exact ⟨move78784, price30137, caps30137⟩
  · change moveTest 78785 = true ∧ _
    rw [target78785]
    exact ⟨move78785, price30132, caps30132⟩
  · change moveTest 78786 = true ∧ _
    rw [target78786]
    exact ⟨move78786, price30134, caps30134⟩
  · change moveTest 78787 = true ∧ _
    rw [target78787]
    exact ⟨move78787, price30135, caps30135⟩
  · change moveTest 78788 = true ∧ _
    rw [target78788]
    exact ⟨move78788, price30136, caps30136⟩
  · change moveTest 78789 = true ∧ _
    rw [target78789]
    exact ⟨move78789, price30137, caps30137⟩
  · change moveTest 78790 = true ∧ _
    rw [target78790]
    exact ⟨move78790, price30132, caps30132⟩
  · change moveTest 78791 = true ∧ _
    rw [target78791]
    exact ⟨move78791, price30130, caps30130⟩
  · change moveTest 78792 = true ∧ _
    rw [target78792]
    exact ⟨move78792, price30133, caps30133⟩
  · change moveTest 78793 = true ∧ _
    rw [target78793]
    exact ⟨move78793, price30131, caps30131⟩

theorem checked494Local : Checked (Archive.basis 3 494) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row494.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 494 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal494
    (row494.sound (by decide) tags494 terminal494 replay494) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index494.hits (RankThreeLowData.stars 494) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index494.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 494 localChecks id ordered f high


#print axioms checked494Local

end Levine.RankThreeLowCharts.Chart494
