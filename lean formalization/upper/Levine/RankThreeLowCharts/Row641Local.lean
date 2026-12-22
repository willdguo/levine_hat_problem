import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0641

namespace Levine.RankThreeLowCharts.Chart641
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price36219 : RankThreeLowModel.test 36219 = true := by kernel_check_true

private theorem capChecks36219 :
    let q := RankThreeLowModel.row 36219
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36219 :
    let q := RankThreeLowModel.row 36219
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36219 x (List.mem_finRange x)

private theorem price36220 : RankThreeLowModel.test 36220 = true := by kernel_check_true

private theorem capChecks36220 :
    let q := RankThreeLowModel.row 36220
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36220 :
    let q := RankThreeLowModel.row 36220
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36220 x (List.mem_finRange x)

private theorem price36221 : RankThreeLowModel.test 36221 = true := by kernel_check_true

private theorem capChecks36221 :
    let q := RankThreeLowModel.row 36221
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36221 :
    let q := RankThreeLowModel.row 36221
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36221 x (List.mem_finRange x)

private theorem price36222 : RankThreeLowModel.test 36222 = true := by kernel_check_true

private theorem capChecks36222 :
    let q := RankThreeLowModel.row 36222
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36222 :
    let q := RankThreeLowModel.row 36222
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36222 x (List.mem_finRange x)

private theorem price36223 : RankThreeLowModel.test 36223 = true := by kernel_check_true

private theorem capChecks36223 :
    let q := RankThreeLowModel.row 36223
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36223 :
    let q := RankThreeLowModel.row 36223
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36223 x (List.mem_finRange x)

private theorem price36224 : RankThreeLowModel.test 36224 = true := by kernel_check_true

private theorem capChecks36224 :
    let q := RankThreeLowModel.row 36224
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36224 :
    let q := RankThreeLowModel.row 36224
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36224 x (List.mem_finRange x)

private theorem price36225 : RankThreeLowModel.test 36225 = true := by kernel_check_true

private theorem capChecks36225 :
    let q := RankThreeLowModel.row 36225
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36225 :
    let q := RankThreeLowModel.row 36225
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36225 x (List.mem_finRange x)

private theorem price36226 : RankThreeLowModel.test 36226 = true := by kernel_check_true

private theorem capChecks36226 :
    let q := RankThreeLowModel.row 36226
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36226 :
    let q := RankThreeLowModel.row 36226
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36226 x (List.mem_finRange x)

private theorem price36227 : RankThreeLowModel.test 36227 = true := by kernel_check_true

private theorem capChecks36227 :
    let q := RankThreeLowModel.row 36227
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36227 :
    let q := RankThreeLowModel.row 36227
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36227 x (List.mem_finRange x)

private theorem price36228 : RankThreeLowModel.test 36228 = true := by kernel_check_true

private theorem capChecks36228 :
    let q := RankThreeLowModel.row 36228
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36228 :
    let q := RankThreeLowModel.row 36228
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36228 x (List.mem_finRange x)

private theorem price36229 : RankThreeLowModel.test 36229 = true := by kernel_check_true

private theorem capChecks36229 :
    let q := RankThreeLowModel.row 36229
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps36229 :
    let q := RankThreeLowModel.row 36229
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks36229 x (List.mem_finRange x)
private theorem move88823 : moveTest 88823 = true := by kernel_check_true
private theorem target88823 : target (flat 88823) = 36226 := of_decide_eq_true (by kernel_check_true)
private theorem move88824 : moveTest 88824 = true := by kernel_check_true
private theorem target88824 : target (flat 88824) = 36226 := of_decide_eq_true (by kernel_check_true)
private theorem move88825 : moveTest 88825 = true := by kernel_check_true
private theorem target88825 : target (flat 88825) = 36219 := of_decide_eq_true (by kernel_check_true)
private theorem move88826 : moveTest 88826 = true := by kernel_check_true
private theorem target88826 : target (flat 88826) = 36223 := of_decide_eq_true (by kernel_check_true)
private theorem move88827 : moveTest 88827 = true := by kernel_check_true
private theorem target88827 : target (flat 88827) = 36219 := of_decide_eq_true (by kernel_check_true)
private theorem move88828 : moveTest 88828 = true := by kernel_check_true
private theorem target88828 : target (flat 88828) = 36223 := of_decide_eq_true (by kernel_check_true)
private theorem move88829 : moveTest 88829 = true := by kernel_check_true
private theorem target88829 : target (flat 88829) = 36224 := of_decide_eq_true (by kernel_check_true)
private theorem move88830 : moveTest 88830 = true := by kernel_check_true
private theorem target88830 : target (flat 88830) = 36227 := of_decide_eq_true (by kernel_check_true)
private theorem move88831 : moveTest 88831 = true := by kernel_check_true
private theorem target88831 : target (flat 88831) = 36224 := of_decide_eq_true (by kernel_check_true)
private theorem move88832 : moveTest 88832 = true := by kernel_check_true
private theorem target88832 : target (flat 88832) = 36225 := of_decide_eq_true (by kernel_check_true)
private theorem move88833 : moveTest 88833 = true := by kernel_check_true
private theorem target88833 : target (flat 88833) = 36227 := of_decide_eq_true (by kernel_check_true)
private theorem move88834 : moveTest 88834 = true := by kernel_check_true
private theorem target88834 : target (flat 88834) = 36225 := of_decide_eq_true (by kernel_check_true)
private theorem move88835 : moveTest 88835 = true := by kernel_check_true
private theorem target88835 : target (flat 88835) = 36223 := of_decide_eq_true (by kernel_check_true)
private theorem move88836 : moveTest 88836 = true := by kernel_check_true
private theorem target88836 : target (flat 88836) = 36223 := of_decide_eq_true (by kernel_check_true)
private theorem move88837 : moveTest 88837 = true := by kernel_check_true
private theorem target88837 : target (flat 88837) = 36220 := of_decide_eq_true (by kernel_check_true)
private theorem move88838 : moveTest 88838 = true := by kernel_check_true
private theorem target88838 : target (flat 88838) = 36221 := of_decide_eq_true (by kernel_check_true)
private theorem move88839 : moveTest 88839 = true := by kernel_check_true
private theorem target88839 : target (flat 88839) = 36222 := of_decide_eq_true (by kernel_check_true)
private theorem move88840 : moveTest 88840 = true := by kernel_check_true
private theorem target88840 : target (flat 88840) = 36221 := of_decide_eq_true (by kernel_check_true)
private theorem move88841 : moveTest 88841 = true := by kernel_check_true
private theorem target88841 : target (flat 88841) = 36228 := of_decide_eq_true (by kernel_check_true)
private theorem move88842 : moveTest 88842 = true := by kernel_check_true
private theorem target88842 : target (flat 88842) = 36229 := of_decide_eq_true (by kernel_check_true)
private theorem move88843 : moveTest 88843 = true := by kernel_check_true
private theorem target88843 : target (flat 88843) = 36220 := of_decide_eq_true (by kernel_check_true)
private theorem move88844 : moveTest 88844 = true := by kernel_check_true
private theorem target88844 : target (flat 88844) = 36221 := of_decide_eq_true (by kernel_check_true)
private theorem move88845 : moveTest 88845 = true := by kernel_check_true
private theorem target88845 : target (flat 88845) = 36222 := of_decide_eq_true (by kernel_check_true)
private theorem move88846 : moveTest 88846 = true := by kernel_check_true
private theorem target88846 : target (flat 88846) = 36221 := of_decide_eq_true (by kernel_check_true)
private theorem move88847 : moveTest 88847 = true := by kernel_check_true
private theorem target88847 : target (flat 88847) = 36228 := of_decide_eq_true (by kernel_check_true)
private theorem move88848 : moveTest 88848 = true := by kernel_check_true
private theorem target88848 : target (flat 88848) = 36229 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 641 0 = 88823 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 641 = 88849 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 641 id < 116067)
    (h : address 641 id < RankThreeLowData.upper 641) :
    moveTest (address 641 id) = true ∧
    let t := target (flat (address 641 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 641 id = address 641 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 88823 = true ∧ _
    rw [target88823]
    exact ⟨move88823, price36226, caps36226⟩
  · change moveTest 88824 = true ∧ _
    rw [target88824]
    exact ⟨move88824, price36226, caps36226⟩
  · change moveTest 88825 = true ∧ _
    rw [target88825]
    exact ⟨move88825, price36219, caps36219⟩
  · change moveTest 88826 = true ∧ _
    rw [target88826]
    exact ⟨move88826, price36223, caps36223⟩
  · change moveTest 88827 = true ∧ _
    rw [target88827]
    exact ⟨move88827, price36219, caps36219⟩
  · change moveTest 88828 = true ∧ _
    rw [target88828]
    exact ⟨move88828, price36223, caps36223⟩
  · change moveTest 88829 = true ∧ _
    rw [target88829]
    exact ⟨move88829, price36224, caps36224⟩
  · change moveTest 88830 = true ∧ _
    rw [target88830]
    exact ⟨move88830, price36227, caps36227⟩
  · change moveTest 88831 = true ∧ _
    rw [target88831]
    exact ⟨move88831, price36224, caps36224⟩
  · change moveTest 88832 = true ∧ _
    rw [target88832]
    exact ⟨move88832, price36225, caps36225⟩
  · change moveTest 88833 = true ∧ _
    rw [target88833]
    exact ⟨move88833, price36227, caps36227⟩
  · change moveTest 88834 = true ∧ _
    rw [target88834]
    exact ⟨move88834, price36225, caps36225⟩
  · change moveTest 88835 = true ∧ _
    rw [target88835]
    exact ⟨move88835, price36223, caps36223⟩
  · change moveTest 88836 = true ∧ _
    rw [target88836]
    exact ⟨move88836, price36223, caps36223⟩
  · change moveTest 88837 = true ∧ _
    rw [target88837]
    exact ⟨move88837, price36220, caps36220⟩
  · change moveTest 88838 = true ∧ _
    rw [target88838]
    exact ⟨move88838, price36221, caps36221⟩
  · change moveTest 88839 = true ∧ _
    rw [target88839]
    exact ⟨move88839, price36222, caps36222⟩
  · change moveTest 88840 = true ∧ _
    rw [target88840]
    exact ⟨move88840, price36221, caps36221⟩
  · change moveTest 88841 = true ∧ _
    rw [target88841]
    exact ⟨move88841, price36228, caps36228⟩
  · change moveTest 88842 = true ∧ _
    rw [target88842]
    exact ⟨move88842, price36229, caps36229⟩
  · change moveTest 88843 = true ∧ _
    rw [target88843]
    exact ⟨move88843, price36220, caps36220⟩
  · change moveTest 88844 = true ∧ _
    rw [target88844]
    exact ⟨move88844, price36221, caps36221⟩
  · change moveTest 88845 = true ∧ _
    rw [target88845]
    exact ⟨move88845, price36222, caps36222⟩
  · change moveTest 88846 = true ∧ _
    rw [target88846]
    exact ⟨move88846, price36221, caps36221⟩
  · change moveTest 88847 = true ∧ _
    rw [target88847]
    exact ⟨move88847, price36228, caps36228⟩
  · change moveTest 88848 = true ∧ _
    rw [target88848]
    exact ⟨move88848, price36229, caps36229⟩

theorem checked641Local : Checked (Archive.basis 3 641) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row641.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 641 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal641
    (row641.sound (by decide) tags641 terminal641 replay641) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index641.hits (RankThreeLowData.stars 641) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index641.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 641 localChecks id ordered f high


#print axioms checked641Local

end Levine.RankThreeLowCharts.Chart641
