import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1049

namespace Levine.RankThreeLowCharts.Chart1049
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price45434 : RankThreeLowModel.test 45434 = true := by kernel_check_true

private theorem capChecks45434 :
    let q := RankThreeLowModel.row 45434
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45434 :
    let q := RankThreeLowModel.row 45434
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45434 x (List.mem_finRange x)

private theorem price45435 : RankThreeLowModel.test 45435 = true := by kernel_check_true

private theorem capChecks45435 :
    let q := RankThreeLowModel.row 45435
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45435 :
    let q := RankThreeLowModel.row 45435
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45435 x (List.mem_finRange x)

private theorem price45436 : RankThreeLowModel.test 45436 = true := by kernel_check_true

private theorem capChecks45436 :
    let q := RankThreeLowModel.row 45436
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45436 :
    let q := RankThreeLowModel.row 45436
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45436 x (List.mem_finRange x)

private theorem price45437 : RankThreeLowModel.test 45437 = true := by kernel_check_true

private theorem capChecks45437 :
    let q := RankThreeLowModel.row 45437
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45437 :
    let q := RankThreeLowModel.row 45437
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45437 x (List.mem_finRange x)

private theorem price45438 : RankThreeLowModel.test 45438 = true := by kernel_check_true

private theorem capChecks45438 :
    let q := RankThreeLowModel.row 45438
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45438 :
    let q := RankThreeLowModel.row 45438
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45438 x (List.mem_finRange x)

private theorem price45439 : RankThreeLowModel.test 45439 = true := by kernel_check_true

private theorem capChecks45439 :
    let q := RankThreeLowModel.row 45439
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45439 :
    let q := RankThreeLowModel.row 45439
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45439 x (List.mem_finRange x)

private theorem price45440 : RankThreeLowModel.test 45440 = true := by kernel_check_true

private theorem capChecks45440 :
    let q := RankThreeLowModel.row 45440
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45440 :
    let q := RankThreeLowModel.row 45440
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45440 x (List.mem_finRange x)

private theorem price45441 : RankThreeLowModel.test 45441 = true := by kernel_check_true

private theorem capChecks45441 :
    let q := RankThreeLowModel.row 45441
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45441 :
    let q := RankThreeLowModel.row 45441
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45441 x (List.mem_finRange x)

private theorem price45442 : RankThreeLowModel.test 45442 = true := by kernel_check_true

private theorem capChecks45442 :
    let q := RankThreeLowModel.row 45442
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps45442 :
    let q := RankThreeLowModel.row 45442
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks45442 x (List.mem_finRange x)
private theorem move107771 : moveTest 107771 = true := by kernel_check_true
private theorem target107771 : target (flat 107771) = 45437 := of_decide_eq_true (by kernel_check_true)
private theorem move107772 : moveTest 107772 = true := by kernel_check_true
private theorem target107772 : target (flat 107772) = 45437 := of_decide_eq_true (by kernel_check_true)
private theorem move107773 : moveTest 107773 = true := by kernel_check_true
private theorem target107773 : target (flat 107773) = 45435 := of_decide_eq_true (by kernel_check_true)
private theorem move107774 : moveTest 107774 = true := by kernel_check_true
private theorem target107774 : target (flat 107774) = 45435 := of_decide_eq_true (by kernel_check_true)
private theorem move107775 : moveTest 107775 = true := by kernel_check_true
private theorem target107775 : target (flat 107775) = 45435 := of_decide_eq_true (by kernel_check_true)
private theorem move107776 : moveTest 107776 = true := by kernel_check_true
private theorem target107776 : target (flat 107776) = 45437 := of_decide_eq_true (by kernel_check_true)
private theorem move107777 : moveTest 107777 = true := by kernel_check_true
private theorem target107777 : target (flat 107777) = 45435 := of_decide_eq_true (by kernel_check_true)
private theorem move107778 : moveTest 107778 = true := by kernel_check_true
private theorem target107778 : target (flat 107778) = 45437 := of_decide_eq_true (by kernel_check_true)
private theorem move107779 : moveTest 107779 = true := by kernel_check_true
private theorem target107779 : target (flat 107779) = 45441 := of_decide_eq_true (by kernel_check_true)
private theorem move107780 : moveTest 107780 = true := by kernel_check_true
private theorem target107780 : target (flat 107780) = 45441 := of_decide_eq_true (by kernel_check_true)
private theorem move107781 : moveTest 107781 = true := by kernel_check_true
private theorem target107781 : target (flat 107781) = 45438 := of_decide_eq_true (by kernel_check_true)
private theorem move107782 : moveTest 107782 = true := by kernel_check_true
private theorem target107782 : target (flat 107782) = 45438 := of_decide_eq_true (by kernel_check_true)
private theorem move107783 : moveTest 107783 = true := by kernel_check_true
private theorem target107783 : target (flat 107783) = 45440 := of_decide_eq_true (by kernel_check_true)
private theorem move107784 : moveTest 107784 = true := by kernel_check_true
private theorem target107784 : target (flat 107784) = 45439 := of_decide_eq_true (by kernel_check_true)
private theorem move107785 : moveTest 107785 = true := by kernel_check_true
private theorem target107785 : target (flat 107785) = 45439 := of_decide_eq_true (by kernel_check_true)
private theorem move107786 : moveTest 107786 = true := by kernel_check_true
private theorem target107786 : target (flat 107786) = 45442 := of_decide_eq_true (by kernel_check_true)
private theorem move107787 : moveTest 107787 = true := by kernel_check_true
private theorem target107787 : target (flat 107787) = 45440 := of_decide_eq_true (by kernel_check_true)
private theorem move107788 : moveTest 107788 = true := by kernel_check_true
private theorem target107788 : target (flat 107788) = 45442 := of_decide_eq_true (by kernel_check_true)
private theorem move107789 : moveTest 107789 = true := by kernel_check_true
private theorem target107789 : target (flat 107789) = 45436 := of_decide_eq_true (by kernel_check_true)
private theorem move107790 : moveTest 107790 = true := by kernel_check_true
private theorem target107790 : target (flat 107790) = 45436 := of_decide_eq_true (by kernel_check_true)
private theorem move107791 : moveTest 107791 = true := by kernel_check_true
private theorem target107791 : target (flat 107791) = 45434 := of_decide_eq_true (by kernel_check_true)
private theorem move107792 : moveTest 107792 = true := by kernel_check_true
private theorem target107792 : target (flat 107792) = 45434 := of_decide_eq_true (by kernel_check_true)
private theorem move107793 : moveTest 107793 = true := by kernel_check_true
private theorem target107793 : target (flat 107793) = 45442 := of_decide_eq_true (by kernel_check_true)
private theorem move107794 : moveTest 107794 = true := by kernel_check_true
private theorem target107794 : target (flat 107794) = 45439 := of_decide_eq_true (by kernel_check_true)
private theorem move107795 : moveTest 107795 = true := by kernel_check_true
private theorem target107795 : target (flat 107795) = 45442 := of_decide_eq_true (by kernel_check_true)
private theorem move107796 : moveTest 107796 = true := by kernel_check_true
private theorem target107796 : target (flat 107796) = 45440 := of_decide_eq_true (by kernel_check_true)
private theorem move107797 : moveTest 107797 = true := by kernel_check_true
private theorem target107797 : target (flat 107797) = 45440 := of_decide_eq_true (by kernel_check_true)
private theorem move107798 : moveTest 107798 = true := by kernel_check_true
private theorem target107798 : target (flat 107798) = 45439 := of_decide_eq_true (by kernel_check_true)
private theorem move107799 : moveTest 107799 = true := by kernel_check_true
private theorem target107799 : target (flat 107799) = 45438 := of_decide_eq_true (by kernel_check_true)
private theorem move107800 : moveTest 107800 = true := by kernel_check_true
private theorem target107800 : target (flat 107800) = 45441 := of_decide_eq_true (by kernel_check_true)
private theorem move107801 : moveTest 107801 = true := by kernel_check_true
private theorem target107801 : target (flat 107801) = 45438 := of_decide_eq_true (by kernel_check_true)
private theorem move107802 : moveTest 107802 = true := by kernel_check_true
private theorem target107802 : target (flat 107802) = 45441 := of_decide_eq_true (by kernel_check_true)
private theorem move107803 : moveTest 107803 = true := by kernel_check_true
private theorem target107803 : target (flat 107803) = 45434 := of_decide_eq_true (by kernel_check_true)
private theorem move107804 : moveTest 107804 = true := by kernel_check_true
private theorem target107804 : target (flat 107804) = 45436 := of_decide_eq_true (by kernel_check_true)
private theorem move107805 : moveTest 107805 = true := by kernel_check_true
private theorem target107805 : target (flat 107805) = 45434 := of_decide_eq_true (by kernel_check_true)
private theorem move107806 : moveTest 107806 = true := by kernel_check_true
private theorem target107806 : target (flat 107806) = 45436 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1049 0 = 107771 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1049 = 107807 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1049 id < 116067)
    (h : address 1049 id < RankThreeLowData.upper 1049) :
    moveTest (address 1049 id) = true ∧
    let t := target (flat (address 1049 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1049 id = address 1049 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 107771 = true ∧ _
    rw [target107771]
    exact ⟨move107771, price45437, caps45437⟩
  · change moveTest 107772 = true ∧ _
    rw [target107772]
    exact ⟨move107772, price45437, caps45437⟩
  · change moveTest 107773 = true ∧ _
    rw [target107773]
    exact ⟨move107773, price45435, caps45435⟩
  · change moveTest 107774 = true ∧ _
    rw [target107774]
    exact ⟨move107774, price45435, caps45435⟩
  · change moveTest 107775 = true ∧ _
    rw [target107775]
    exact ⟨move107775, price45435, caps45435⟩
  · change moveTest 107776 = true ∧ _
    rw [target107776]
    exact ⟨move107776, price45437, caps45437⟩
  · change moveTest 107777 = true ∧ _
    rw [target107777]
    exact ⟨move107777, price45435, caps45435⟩
  · change moveTest 107778 = true ∧ _
    rw [target107778]
    exact ⟨move107778, price45437, caps45437⟩
  · change moveTest 107779 = true ∧ _
    rw [target107779]
    exact ⟨move107779, price45441, caps45441⟩
  · change moveTest 107780 = true ∧ _
    rw [target107780]
    exact ⟨move107780, price45441, caps45441⟩
  · change moveTest 107781 = true ∧ _
    rw [target107781]
    exact ⟨move107781, price45438, caps45438⟩
  · change moveTest 107782 = true ∧ _
    rw [target107782]
    exact ⟨move107782, price45438, caps45438⟩
  · change moveTest 107783 = true ∧ _
    rw [target107783]
    exact ⟨move107783, price45440, caps45440⟩
  · change moveTest 107784 = true ∧ _
    rw [target107784]
    exact ⟨move107784, price45439, caps45439⟩
  · change moveTest 107785 = true ∧ _
    rw [target107785]
    exact ⟨move107785, price45439, caps45439⟩
  · change moveTest 107786 = true ∧ _
    rw [target107786]
    exact ⟨move107786, price45442, caps45442⟩
  · change moveTest 107787 = true ∧ _
    rw [target107787]
    exact ⟨move107787, price45440, caps45440⟩
  · change moveTest 107788 = true ∧ _
    rw [target107788]
    exact ⟨move107788, price45442, caps45442⟩
  · change moveTest 107789 = true ∧ _
    rw [target107789]
    exact ⟨move107789, price45436, caps45436⟩
  · change moveTest 107790 = true ∧ _
    rw [target107790]
    exact ⟨move107790, price45436, caps45436⟩
  · change moveTest 107791 = true ∧ _
    rw [target107791]
    exact ⟨move107791, price45434, caps45434⟩
  · change moveTest 107792 = true ∧ _
    rw [target107792]
    exact ⟨move107792, price45434, caps45434⟩
  · change moveTest 107793 = true ∧ _
    rw [target107793]
    exact ⟨move107793, price45442, caps45442⟩
  · change moveTest 107794 = true ∧ _
    rw [target107794]
    exact ⟨move107794, price45439, caps45439⟩
  · change moveTest 107795 = true ∧ _
    rw [target107795]
    exact ⟨move107795, price45442, caps45442⟩
  · change moveTest 107796 = true ∧ _
    rw [target107796]
    exact ⟨move107796, price45440, caps45440⟩
  · change moveTest 107797 = true ∧ _
    rw [target107797]
    exact ⟨move107797, price45440, caps45440⟩
  · change moveTest 107798 = true ∧ _
    rw [target107798]
    exact ⟨move107798, price45439, caps45439⟩
  · change moveTest 107799 = true ∧ _
    rw [target107799]
    exact ⟨move107799, price45438, caps45438⟩
  · change moveTest 107800 = true ∧ _
    rw [target107800]
    exact ⟨move107800, price45441, caps45441⟩
  · change moveTest 107801 = true ∧ _
    rw [target107801]
    exact ⟨move107801, price45438, caps45438⟩
  · change moveTest 107802 = true ∧ _
    rw [target107802]
    exact ⟨move107802, price45441, caps45441⟩
  · change moveTest 107803 = true ∧ _
    rw [target107803]
    exact ⟨move107803, price45434, caps45434⟩
  · change moveTest 107804 = true ∧ _
    rw [target107804]
    exact ⟨move107804, price45436, caps45436⟩
  · change moveTest 107805 = true ∧ _
    rw [target107805]
    exact ⟨move107805, price45434, caps45434⟩
  · change moveTest 107806 = true ∧ _
    rw [target107806]
    exact ⟨move107806, price45436, caps45436⟩

theorem checked1049Local : Checked (Archive.basis 3 1049) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1049.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1049 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1049
    (row1049.sound (by decide) tags1049 terminal1049 replay1049) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1049.hits (RankThreeLowData.stars 1049) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1049.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1049 localChecks id ordered f high


#print axioms checked1049Local

end Levine.RankThreeLowCharts.Chart1049
