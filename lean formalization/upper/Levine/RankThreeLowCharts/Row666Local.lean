import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0666

namespace Levine.RankThreeLowCharts.Chart666
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price36750 : RankThreeLowModel.test 36750 = true := by kernel_check_true

private theorem capChecks36750 :
    let q := RankThreeLowModel.row 36750
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36750 :
    let q := RankThreeLowModel.row 36750
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36750 x (List.mem_finRange x)

private theorem price36751 : RankThreeLowModel.test 36751 = true := by kernel_check_true

private theorem capChecks36751 :
    let q := RankThreeLowModel.row 36751
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36751 :
    let q := RankThreeLowModel.row 36751
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36751 x (List.mem_finRange x)

private theorem price36752 : RankThreeLowModel.test 36752 = true := by kernel_check_true

private theorem capChecks36752 :
    let q := RankThreeLowModel.row 36752
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36752 :
    let q := RankThreeLowModel.row 36752
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36752 x (List.mem_finRange x)

private theorem price36753 : RankThreeLowModel.test 36753 = true := by kernel_check_true

private theorem capChecks36753 :
    let q := RankThreeLowModel.row 36753
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36753 :
    let q := RankThreeLowModel.row 36753
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36753 x (List.mem_finRange x)

private theorem price36754 : RankThreeLowModel.test 36754 = true := by kernel_check_true

private theorem capChecks36754 :
    let q := RankThreeLowModel.row 36754
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36754 :
    let q := RankThreeLowModel.row 36754
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36754 x (List.mem_finRange x)

private theorem price36755 : RankThreeLowModel.test 36755 = true := by kernel_check_true

private theorem capChecks36755 :
    let q := RankThreeLowModel.row 36755
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36755 :
    let q := RankThreeLowModel.row 36755
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36755 x (List.mem_finRange x)
private theorem move89759 : moveTest 89759 = true := by kernel_check_true
private theorem target89759 : target (flat 89759) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89760 : moveTest 89760 = true := by kernel_check_true
private theorem target89760 : target (flat 89760) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89761 : moveTest 89761 = true := by kernel_check_true
private theorem target89761 : target (flat 89761) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89762 : moveTest 89762 = true := by kernel_check_true
private theorem target89762 : target (flat 89762) = 36750 := of_decide_eq_true (by kernel_check_true)
private theorem move89763 : moveTest 89763 = true := by kernel_check_true
private theorem target89763 : target (flat 89763) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89764 : moveTest 89764 = true := by kernel_check_true
private theorem target89764 : target (flat 89764) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89765 : moveTest 89765 = true := by kernel_check_true
private theorem target89765 : target (flat 89765) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89766 : moveTest 89766 = true := by kernel_check_true
private theorem target89766 : target (flat 89766) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89767 : moveTest 89767 = true := by kernel_check_true
private theorem target89767 : target (flat 89767) = 36750 := of_decide_eq_true (by kernel_check_true)
private theorem move89768 : moveTest 89768 = true := by kernel_check_true
private theorem target89768 : target (flat 89768) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89769 : moveTest 89769 = true := by kernel_check_true
private theorem target89769 : target (flat 89769) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89770 : moveTest 89770 = true := by kernel_check_true
private theorem target89770 : target (flat 89770) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89771 : moveTest 89771 = true := by kernel_check_true
private theorem target89771 : target (flat 89771) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89772 : moveTest 89772 = true := by kernel_check_true
private theorem target89772 : target (flat 89772) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89773 : moveTest 89773 = true := by kernel_check_true
private theorem target89773 : target (flat 89773) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89774 : moveTest 89774 = true := by kernel_check_true
private theorem target89774 : target (flat 89774) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89775 : moveTest 89775 = true := by kernel_check_true
private theorem target89775 : target (flat 89775) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89776 : moveTest 89776 = true := by kernel_check_true
private theorem target89776 : target (flat 89776) = 36754 := of_decide_eq_true (by kernel_check_true)
private theorem move89777 : moveTest 89777 = true := by kernel_check_true
private theorem target89777 : target (flat 89777) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89778 : moveTest 89778 = true := by kernel_check_true
private theorem target89778 : target (flat 89778) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89779 : moveTest 89779 = true := by kernel_check_true
private theorem target89779 : target (flat 89779) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89780 : moveTest 89780 = true := by kernel_check_true
private theorem target89780 : target (flat 89780) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89781 : moveTest 89781 = true := by kernel_check_true
private theorem target89781 : target (flat 89781) = 36754 := of_decide_eq_true (by kernel_check_true)
private theorem move89782 : moveTest 89782 = true := by kernel_check_true
private theorem target89782 : target (flat 89782) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89783 : moveTest 89783 = true := by kernel_check_true
private theorem target89783 : target (flat 89783) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89784 : moveTest 89784 = true := by kernel_check_true
private theorem target89784 : target (flat 89784) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89785 : moveTest 89785 = true := by kernel_check_true
private theorem target89785 : target (flat 89785) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89786 : moveTest 89786 = true := by kernel_check_true
private theorem target89786 : target (flat 89786) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89787 : moveTest 89787 = true := by kernel_check_true
private theorem target89787 : target (flat 89787) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89788 : moveTest 89788 = true := by kernel_check_true
private theorem target89788 : target (flat 89788) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89789 : moveTest 89789 = true := by kernel_check_true
private theorem target89789 : target (flat 89789) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89790 : moveTest 89790 = true := by kernel_check_true
private theorem target89790 : target (flat 89790) = 36754 := of_decide_eq_true (by kernel_check_true)
private theorem move89791 : moveTest 89791 = true := by kernel_check_true
private theorem target89791 : target (flat 89791) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89792 : moveTest 89792 = true := by kernel_check_true
private theorem target89792 : target (flat 89792) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89793 : moveTest 89793 = true := by kernel_check_true
private theorem target89793 : target (flat 89793) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89794 : moveTest 89794 = true := by kernel_check_true
private theorem target89794 : target (flat 89794) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89795 : moveTest 89795 = true := by kernel_check_true
private theorem target89795 : target (flat 89795) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89796 : moveTest 89796 = true := by kernel_check_true
private theorem target89796 : target (flat 89796) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89797 : moveTest 89797 = true := by kernel_check_true
private theorem target89797 : target (flat 89797) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89798 : moveTest 89798 = true := by kernel_check_true
private theorem target89798 : target (flat 89798) = 36755 := of_decide_eq_true (by kernel_check_true)
private theorem move89799 : moveTest 89799 = true := by kernel_check_true
private theorem target89799 : target (flat 89799) = 36754 := of_decide_eq_true (by kernel_check_true)
private theorem move89800 : moveTest 89800 = true := by kernel_check_true
private theorem target89800 : target (flat 89800) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89801 : moveTest 89801 = true := by kernel_check_true
private theorem target89801 : target (flat 89801) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89802 : moveTest 89802 = true := by kernel_check_true
private theorem target89802 : target (flat 89802) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89803 : moveTest 89803 = true := by kernel_check_true
private theorem target89803 : target (flat 89803) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89804 : moveTest 89804 = true := by kernel_check_true
private theorem target89804 : target (flat 89804) = 36750 := of_decide_eq_true (by kernel_check_true)
private theorem move89805 : moveTest 89805 = true := by kernel_check_true
private theorem target89805 : target (flat 89805) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89806 : moveTest 89806 = true := by kernel_check_true
private theorem target89806 : target (flat 89806) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89807 : moveTest 89807 = true := by kernel_check_true
private theorem target89807 : target (flat 89807) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89808 : moveTest 89808 = true := by kernel_check_true
private theorem target89808 : target (flat 89808) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89809 : moveTest 89809 = true := by kernel_check_true
private theorem target89809 : target (flat 89809) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89810 : moveTest 89810 = true := by kernel_check_true
private theorem target89810 : target (flat 89810) = 36753 := of_decide_eq_true (by kernel_check_true)
private theorem move89811 : moveTest 89811 = true := by kernel_check_true
private theorem target89811 : target (flat 89811) = 36752 := of_decide_eq_true (by kernel_check_true)
private theorem move89812 : moveTest 89812 = true := by kernel_check_true
private theorem target89812 : target (flat 89812) = 36751 := of_decide_eq_true (by kernel_check_true)
private theorem move89813 : moveTest 89813 = true := by kernel_check_true
private theorem target89813 : target (flat 89813) = 36750 := of_decide_eq_true (by kernel_check_true)
private theorem move89814 : moveTest 89814 = true := by kernel_check_true
private theorem target89814 : target (flat 89814) = 36752 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 666 0 = 89759 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 666 = 89815 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 666 id < 116067)
    (h : address 666 id < RankThreeLowData.upper 666) :
    moveTest (address 666 id) = true ∧
    let t := target (flat (address 666 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 666 id = address 666 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 89759 = true ∧ _
    rw [target89759]
    exact ⟨move89759, price36752, caps36752⟩
  · change moveTest 89760 = true ∧ _
    rw [target89760]
    exact ⟨move89760, price36753, caps36753⟩
  · change moveTest 89761 = true ∧ _
    rw [target89761]
    exact ⟨move89761, price36752, caps36752⟩
  · change moveTest 89762 = true ∧ _
    rw [target89762]
    exact ⟨move89762, price36750, caps36750⟩
  · change moveTest 89763 = true ∧ _
    rw [target89763]
    exact ⟨move89763, price36753, caps36753⟩
  · change moveTest 89764 = true ∧ _
    rw [target89764]
    exact ⟨move89764, price36751, caps36751⟩
  · change moveTest 89765 = true ∧ _
    rw [target89765]
    exact ⟨move89765, price36751, caps36751⟩
  · change moveTest 89766 = true ∧ _
    rw [target89766]
    exact ⟨move89766, price36752, caps36752⟩
  · change moveTest 89767 = true ∧ _
    rw [target89767]
    exact ⟨move89767, price36750, caps36750⟩
  · change moveTest 89768 = true ∧ _
    rw [target89768]
    exact ⟨move89768, price36751, caps36751⟩
  · change moveTest 89769 = true ∧ _
    rw [target89769]
    exact ⟨move89769, price36752, caps36752⟩
  · change moveTest 89770 = true ∧ _
    rw [target89770]
    exact ⟨move89770, price36753, caps36753⟩
  · change moveTest 89771 = true ∧ _
    rw [target89771]
    exact ⟨move89771, price36753, caps36753⟩
  · change moveTest 89772 = true ∧ _
    rw [target89772]
    exact ⟨move89772, price36751, caps36751⟩
  · change moveTest 89773 = true ∧ _
    rw [target89773]
    exact ⟨move89773, price36755, caps36755⟩
  · change moveTest 89774 = true ∧ _
    rw [target89774]
    exact ⟨move89774, price36751, caps36751⟩
  · change moveTest 89775 = true ∧ _
    rw [target89775]
    exact ⟨move89775, price36752, caps36752⟩
  · change moveTest 89776 = true ∧ _
    rw [target89776]
    exact ⟨move89776, price36754, caps36754⟩
  · change moveTest 89777 = true ∧ _
    rw [target89777]
    exact ⟨move89777, price36751, caps36751⟩
  · change moveTest 89778 = true ∧ _
    rw [target89778]
    exact ⟨move89778, price36752, caps36752⟩
  · change moveTest 89779 = true ∧ _
    rw [target89779]
    exact ⟨move89779, price36755, caps36755⟩
  · change moveTest 89780 = true ∧ _
    rw [target89780]
    exact ⟨move89780, price36752, caps36752⟩
  · change moveTest 89781 = true ∧ _
    rw [target89781]
    exact ⟨move89781, price36754, caps36754⟩
  · change moveTest 89782 = true ∧ _
    rw [target89782]
    exact ⟨move89782, price36755, caps36755⟩
  · change moveTest 89783 = true ∧ _
    rw [target89783]
    exact ⟨move89783, price36751, caps36751⟩
  · change moveTest 89784 = true ∧ _
    rw [target89784]
    exact ⟨move89784, price36751, caps36751⟩
  · change moveTest 89785 = true ∧ _
    rw [target89785]
    exact ⟨move89785, price36752, caps36752⟩
  · change moveTest 89786 = true ∧ _
    rw [target89786]
    exact ⟨move89786, price36755, caps36755⟩
  · change moveTest 89787 = true ∧ _
    rw [target89787]
    exact ⟨move89787, price36755, caps36755⟩
  · change moveTest 89788 = true ∧ _
    rw [target89788]
    exact ⟨move89788, price36752, caps36752⟩
  · change moveTest 89789 = true ∧ _
    rw [target89789]
    exact ⟨move89789, price36751, caps36751⟩
  · change moveTest 89790 = true ∧ _
    rw [target89790]
    exact ⟨move89790, price36754, caps36754⟩
  · change moveTest 89791 = true ∧ _
    rw [target89791]
    exact ⟨move89791, price36752, caps36752⟩
  · change moveTest 89792 = true ∧ _
    rw [target89792]
    exact ⟨move89792, price36751, caps36751⟩
  · change moveTest 89793 = true ∧ _
    rw [target89793]
    exact ⟨move89793, price36755, caps36755⟩
  · change moveTest 89794 = true ∧ _
    rw [target89794]
    exact ⟨move89794, price36755, caps36755⟩
  · change moveTest 89795 = true ∧ _
    rw [target89795]
    exact ⟨move89795, price36752, caps36752⟩
  · change moveTest 89796 = true ∧ _
    rw [target89796]
    exact ⟨move89796, price36751, caps36751⟩
  · change moveTest 89797 = true ∧ _
    rw [target89797]
    exact ⟨move89797, price36751, caps36751⟩
  · change moveTest 89798 = true ∧ _
    rw [target89798]
    exact ⟨move89798, price36755, caps36755⟩
  · change moveTest 89799 = true ∧ _
    rw [target89799]
    exact ⟨move89799, price36754, caps36754⟩
  · change moveTest 89800 = true ∧ _
    rw [target89800]
    exact ⟨move89800, price36752, caps36752⟩
  · change moveTest 89801 = true ∧ _
    rw [target89801]
    exact ⟨move89801, price36751, caps36751⟩
  · change moveTest 89802 = true ∧ _
    rw [target89802]
    exact ⟨move89802, price36751, caps36751⟩
  · change moveTest 89803 = true ∧ _
    rw [target89803]
    exact ⟨move89803, price36753, caps36753⟩
  · change moveTest 89804 = true ∧ _
    rw [target89804]
    exact ⟨move89804, price36750, caps36750⟩
  · change moveTest 89805 = true ∧ _
    rw [target89805]
    exact ⟨move89805, price36752, caps36752⟩
  · change moveTest 89806 = true ∧ _
    rw [target89806]
    exact ⟨move89806, price36753, caps36753⟩
  · change moveTest 89807 = true ∧ _
    rw [target89807]
    exact ⟨move89807, price36752, caps36752⟩
  · change moveTest 89808 = true ∧ _
    rw [target89808]
    exact ⟨move89808, price36751, caps36751⟩
  · change moveTest 89809 = true ∧ _
    rw [target89809]
    exact ⟨move89809, price36753, caps36753⟩
  · change moveTest 89810 = true ∧ _
    rw [target89810]
    exact ⟨move89810, price36753, caps36753⟩
  · change moveTest 89811 = true ∧ _
    rw [target89811]
    exact ⟨move89811, price36752, caps36752⟩
  · change moveTest 89812 = true ∧ _
    rw [target89812]
    exact ⟨move89812, price36751, caps36751⟩
  · change moveTest 89813 = true ∧ _
    rw [target89813]
    exact ⟨move89813, price36750, caps36750⟩
  · change moveTest 89814 = true ∧ _
    rw [target89814]
    exact ⟨move89814, price36752, caps36752⟩

theorem checked666Local : Checked (Archive.basis 3 666) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row666.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 666 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal666
    (row666.sound (by decide) tags666 terminal666 replay666) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index666.hits (RankThreeLowData.stars 666) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index666.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 666 localChecks id ordered f high


#print axioms checked666Local

end Levine.RankThreeLowCharts.Chart666
