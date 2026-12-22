import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0338

namespace Levine.RankThreeLowCharts.Chart338
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price21010 : RankThreeLowModel.test 21010 = true := by kernel_check_true

private theorem capChecks21010 :
    let q := RankThreeLowModel.row 21010
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21010 :
    let q := RankThreeLowModel.row 21010
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21010 x (List.mem_finRange x)

private theorem price21011 : RankThreeLowModel.test 21011 = true := by kernel_check_true

private theorem capChecks21011 :
    let q := RankThreeLowModel.row 21011
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21011 :
    let q := RankThreeLowModel.row 21011
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21011 x (List.mem_finRange x)

private theorem price21012 : RankThreeLowModel.test 21012 = true := by kernel_check_true

private theorem capChecks21012 :
    let q := RankThreeLowModel.row 21012
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21012 :
    let q := RankThreeLowModel.row 21012
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21012 x (List.mem_finRange x)

private theorem price21013 : RankThreeLowModel.test 21013 = true := by kernel_check_true

private theorem capChecks21013 :
    let q := RankThreeLowModel.row 21013
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21013 :
    let q := RankThreeLowModel.row 21013
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21013 x (List.mem_finRange x)

private theorem price21014 : RankThreeLowModel.test 21014 = true := by kernel_check_true

private theorem capChecks21014 :
    let q := RankThreeLowModel.row 21014
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21014 :
    let q := RankThreeLowModel.row 21014
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21014 x (List.mem_finRange x)

private theorem price21015 : RankThreeLowModel.test 21015 = true := by kernel_check_true

private theorem capChecks21015 :
    let q := RankThreeLowModel.row 21015
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21015 :
    let q := RankThreeLowModel.row 21015
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21015 x (List.mem_finRange x)

private theorem price21016 : RankThreeLowModel.test 21016 = true := by kernel_check_true

private theorem capChecks21016 :
    let q := RankThreeLowModel.row 21016
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21016 :
    let q := RankThreeLowModel.row 21016
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21016 x (List.mem_finRange x)

private theorem price21017 : RankThreeLowModel.test 21017 = true := by kernel_check_true

private theorem capChecks21017 :
    let q := RankThreeLowModel.row 21017
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21017 :
    let q := RankThreeLowModel.row 21017
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21017 x (List.mem_finRange x)

private theorem price21018 : RankThreeLowModel.test 21018 = true := by kernel_check_true

private theorem capChecks21018 :
    let q := RankThreeLowModel.row 21018
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21018 :
    let q := RankThreeLowModel.row 21018
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21018 x (List.mem_finRange x)

private theorem price21019 : RankThreeLowModel.test 21019 = true := by kernel_check_true

private theorem capChecks21019 :
    let q := RankThreeLowModel.row 21019
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21019 :
    let q := RankThreeLowModel.row 21019
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21019 x (List.mem_finRange x)
private theorem move62094 : moveTest 62094 = true := by kernel_check_true
private theorem target62094 : target (flat 62094) = 21012 := of_decide_eq_true (by kernel_check_true)
private theorem move62095 : moveTest 62095 = true := by kernel_check_true
private theorem target62095 : target (flat 62095) = 21014 := of_decide_eq_true (by kernel_check_true)
private theorem move62096 : moveTest 62096 = true := by kernel_check_true
private theorem target62096 : target (flat 62096) = 21018 := of_decide_eq_true (by kernel_check_true)
private theorem move62097 : moveTest 62097 = true := by kernel_check_true
private theorem target62097 : target (flat 62097) = 21010 := of_decide_eq_true (by kernel_check_true)
private theorem move62098 : moveTest 62098 = true := by kernel_check_true
private theorem target62098 : target (flat 62098) = 21015 := of_decide_eq_true (by kernel_check_true)
private theorem move62099 : moveTest 62099 = true := by kernel_check_true
private theorem target62099 : target (flat 62099) = 21018 := of_decide_eq_true (by kernel_check_true)
private theorem move62100 : moveTest 62100 = true := by kernel_check_true
private theorem target62100 : target (flat 62100) = 21010 := of_decide_eq_true (by kernel_check_true)
private theorem move62101 : moveTest 62101 = true := by kernel_check_true
private theorem target62101 : target (flat 62101) = 21015 := of_decide_eq_true (by kernel_check_true)
private theorem move62102 : moveTest 62102 = true := by kernel_check_true
private theorem target62102 : target (flat 62102) = 21012 := of_decide_eq_true (by kernel_check_true)
private theorem move62103 : moveTest 62103 = true := by kernel_check_true
private theorem target62103 : target (flat 62103) = 21014 := of_decide_eq_true (by kernel_check_true)
private theorem move62104 : moveTest 62104 = true := by kernel_check_true
private theorem target62104 : target (flat 62104) = 21013 := of_decide_eq_true (by kernel_check_true)
private theorem move62105 : moveTest 62105 = true := by kernel_check_true
private theorem target62105 : target (flat 62105) = 21016 := of_decide_eq_true (by kernel_check_true)
private theorem move62106 : moveTest 62106 = true := by kernel_check_true
private theorem target62106 : target (flat 62106) = 21019 := of_decide_eq_true (by kernel_check_true)
private theorem move62107 : moveTest 62107 = true := by kernel_check_true
private theorem target62107 : target (flat 62107) = 21011 := of_decide_eq_true (by kernel_check_true)
private theorem move62108 : moveTest 62108 = true := by kernel_check_true
private theorem target62108 : target (flat 62108) = 21017 := of_decide_eq_true (by kernel_check_true)
private theorem move62109 : moveTest 62109 = true := by kernel_check_true
private theorem target62109 : target (flat 62109) = 21019 := of_decide_eq_true (by kernel_check_true)
private theorem move62110 : moveTest 62110 = true := by kernel_check_true
private theorem target62110 : target (flat 62110) = 21011 := of_decide_eq_true (by kernel_check_true)
private theorem move62111 : moveTest 62111 = true := by kernel_check_true
private theorem target62111 : target (flat 62111) = 21017 := of_decide_eq_true (by kernel_check_true)
private theorem move62112 : moveTest 62112 = true := by kernel_check_true
private theorem target62112 : target (flat 62112) = 21013 := of_decide_eq_true (by kernel_check_true)
private theorem move62113 : moveTest 62113 = true := by kernel_check_true
private theorem target62113 : target (flat 62113) = 21016 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 338 0 = 62094 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 338 = 62114 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 338 id < 116067)
    (h : address 338 id < RankThreeLowData.upper 338) :
    moveTest (address 338 id) = true ∧
    let t := target (flat (address 338 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 338 id = address 338 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 62094 = true ∧ _
    rw [target62094]
    exact ⟨move62094, price21012, caps21012⟩
  · change moveTest 62095 = true ∧ _
    rw [target62095]
    exact ⟨move62095, price21014, caps21014⟩
  · change moveTest 62096 = true ∧ _
    rw [target62096]
    exact ⟨move62096, price21018, caps21018⟩
  · change moveTest 62097 = true ∧ _
    rw [target62097]
    exact ⟨move62097, price21010, caps21010⟩
  · change moveTest 62098 = true ∧ _
    rw [target62098]
    exact ⟨move62098, price21015, caps21015⟩
  · change moveTest 62099 = true ∧ _
    rw [target62099]
    exact ⟨move62099, price21018, caps21018⟩
  · change moveTest 62100 = true ∧ _
    rw [target62100]
    exact ⟨move62100, price21010, caps21010⟩
  · change moveTest 62101 = true ∧ _
    rw [target62101]
    exact ⟨move62101, price21015, caps21015⟩
  · change moveTest 62102 = true ∧ _
    rw [target62102]
    exact ⟨move62102, price21012, caps21012⟩
  · change moveTest 62103 = true ∧ _
    rw [target62103]
    exact ⟨move62103, price21014, caps21014⟩
  · change moveTest 62104 = true ∧ _
    rw [target62104]
    exact ⟨move62104, price21013, caps21013⟩
  · change moveTest 62105 = true ∧ _
    rw [target62105]
    exact ⟨move62105, price21016, caps21016⟩
  · change moveTest 62106 = true ∧ _
    rw [target62106]
    exact ⟨move62106, price21019, caps21019⟩
  · change moveTest 62107 = true ∧ _
    rw [target62107]
    exact ⟨move62107, price21011, caps21011⟩
  · change moveTest 62108 = true ∧ _
    rw [target62108]
    exact ⟨move62108, price21017, caps21017⟩
  · change moveTest 62109 = true ∧ _
    rw [target62109]
    exact ⟨move62109, price21019, caps21019⟩
  · change moveTest 62110 = true ∧ _
    rw [target62110]
    exact ⟨move62110, price21011, caps21011⟩
  · change moveTest 62111 = true ∧ _
    rw [target62111]
    exact ⟨move62111, price21017, caps21017⟩
  · change moveTest 62112 = true ∧ _
    rw [target62112]
    exact ⟨move62112, price21013, caps21013⟩
  · change moveTest 62113 = true ∧ _
    rw [target62113]
    exact ⟨move62113, price21016, caps21016⟩

theorem checked338Local : Checked (Archive.basis 3 338) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row338.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 338 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal338
    (row338.sound (by decide) tags338 terminal338 replay338) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index338.hits (RankThreeLowData.stars 338) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index338.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 338 localChecks id ordered f high


#print axioms checked338Local

end Levine.RankThreeLowCharts.Chart338
