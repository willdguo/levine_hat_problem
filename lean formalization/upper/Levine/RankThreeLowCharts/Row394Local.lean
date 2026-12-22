import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0394

namespace Levine.RankThreeLowCharts.Chart394
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price23316 : RankThreeLowModel.test 23316 = true := by kernel_check_true

private theorem capChecks23316 :
    let q := RankThreeLowModel.row 23316
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23316 :
    let q := RankThreeLowModel.row 23316
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23316 x (List.mem_finRange x)

private theorem price23317 : RankThreeLowModel.test 23317 = true := by kernel_check_true

private theorem capChecks23317 :
    let q := RankThreeLowModel.row 23317
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23317 :
    let q := RankThreeLowModel.row 23317
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23317 x (List.mem_finRange x)

private theorem price23318 : RankThreeLowModel.test 23318 = true := by kernel_check_true

private theorem capChecks23318 :
    let q := RankThreeLowModel.row 23318
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23318 :
    let q := RankThreeLowModel.row 23318
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23318 x (List.mem_finRange x)

private theorem price23319 : RankThreeLowModel.test 23319 = true := by kernel_check_true

private theorem capChecks23319 :
    let q := RankThreeLowModel.row 23319
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23319 :
    let q := RankThreeLowModel.row 23319
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23319 x (List.mem_finRange x)

private theorem price23320 : RankThreeLowModel.test 23320 = true := by kernel_check_true

private theorem capChecks23320 :
    let q := RankThreeLowModel.row 23320
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23320 :
    let q := RankThreeLowModel.row 23320
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23320 x (List.mem_finRange x)

private theorem price23321 : RankThreeLowModel.test 23321 = true := by kernel_check_true

private theorem capChecks23321 :
    let q := RankThreeLowModel.row 23321
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23321 :
    let q := RankThreeLowModel.row 23321
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23321 x (List.mem_finRange x)

private theorem price23322 : RankThreeLowModel.test 23322 = true := by kernel_check_true

private theorem capChecks23322 :
    let q := RankThreeLowModel.row 23322
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23322 :
    let q := RankThreeLowModel.row 23322
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23322 x (List.mem_finRange x)

private theorem price23323 : RankThreeLowModel.test 23323 = true := by kernel_check_true

private theorem capChecks23323 :
    let q := RankThreeLowModel.row 23323
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23323 :
    let q := RankThreeLowModel.row 23323
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23323 x (List.mem_finRange x)

private theorem price23324 : RankThreeLowModel.test 23324 = true := by kernel_check_true

private theorem capChecks23324 :
    let q := RankThreeLowModel.row 23324
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23324 :
    let q := RankThreeLowModel.row 23324
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23324 x (List.mem_finRange x)

private theorem price23325 : RankThreeLowModel.test 23325 = true := by kernel_check_true

private theorem capChecks23325 :
    let q := RankThreeLowModel.row 23325
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23325 :
    let q := RankThreeLowModel.row 23325
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23325 x (List.mem_finRange x)

private theorem price23326 : RankThreeLowModel.test 23326 = true := by kernel_check_true

private theorem capChecks23326 :
    let q := RankThreeLowModel.row 23326
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23326 :
    let q := RankThreeLowModel.row 23326
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23326 x (List.mem_finRange x)

private theorem price23327 : RankThreeLowModel.test 23327 = true := by kernel_check_true

private theorem capChecks23327 :
    let q := RankThreeLowModel.row 23327
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23327 :
    let q := RankThreeLowModel.row 23327
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23327 x (List.mem_finRange x)

private theorem price23328 : RankThreeLowModel.test 23328 = true := by kernel_check_true

private theorem capChecks23328 :
    let q := RankThreeLowModel.row 23328
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23328 :
    let q := RankThreeLowModel.row 23328
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23328 x (List.mem_finRange x)

private theorem price23329 : RankThreeLowModel.test 23329 = true := by kernel_check_true

private theorem capChecks23329 :
    let q := RankThreeLowModel.row 23329
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23329 :
    let q := RankThreeLowModel.row 23329
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23329 x (List.mem_finRange x)

private theorem price23330 : RankThreeLowModel.test 23330 = true := by kernel_check_true

private theorem capChecks23330 :
    let q := RankThreeLowModel.row 23330
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23330 :
    let q := RankThreeLowModel.row 23330
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23330 x (List.mem_finRange x)

private theorem price23331 : RankThreeLowModel.test 23331 = true := by kernel_check_true

private theorem capChecks23331 :
    let q := RankThreeLowModel.row 23331
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23331 :
    let q := RankThreeLowModel.row 23331
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23331 x (List.mem_finRange x)

private theorem price23332 : RankThreeLowModel.test 23332 = true := by kernel_check_true

private theorem capChecks23332 :
    let q := RankThreeLowModel.row 23332
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23332 :
    let q := RankThreeLowModel.row 23332
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23332 x (List.mem_finRange x)

private theorem price23333 : RankThreeLowModel.test 23333 = true := by kernel_check_true

private theorem capChecks23333 :
    let q := RankThreeLowModel.row 23333
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23333 :
    let q := RankThreeLowModel.row 23333
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23333 x (List.mem_finRange x)
private theorem move66360 : moveTest 66360 = true := by kernel_check_true
private theorem target66360 : target (flat 66360) = 23328 := of_decide_eq_true (by kernel_check_true)
private theorem move66361 : moveTest 66361 = true := by kernel_check_true
private theorem target66361 : target (flat 66361) = 23316 := of_decide_eq_true (by kernel_check_true)
private theorem move66362 : moveTest 66362 = true := by kernel_check_true
private theorem target66362 : target (flat 66362) = 23318 := of_decide_eq_true (by kernel_check_true)
private theorem move66363 : moveTest 66363 = true := by kernel_check_true
private theorem target66363 : target (flat 66363) = 23322 := of_decide_eq_true (by kernel_check_true)
private theorem move66364 : moveTest 66364 = true := by kernel_check_true
private theorem target66364 : target (flat 66364) = 23327 := of_decide_eq_true (by kernel_check_true)
private theorem move66365 : moveTest 66365 = true := by kernel_check_true
private theorem target66365 : target (flat 66365) = 23324 := of_decide_eq_true (by kernel_check_true)
private theorem move66366 : moveTest 66366 = true := by kernel_check_true
private theorem target66366 : target (flat 66366) = 23329 := of_decide_eq_true (by kernel_check_true)
private theorem move66367 : moveTest 66367 = true := by kernel_check_true
private theorem target66367 : target (flat 66367) = 23317 := of_decide_eq_true (by kernel_check_true)
private theorem move66368 : moveTest 66368 = true := by kernel_check_true
private theorem target66368 : target (flat 66368) = 23325 := of_decide_eq_true (by kernel_check_true)
private theorem move66369 : moveTest 66369 = true := by kernel_check_true
private theorem target66369 : target (flat 66369) = 23326 := of_decide_eq_true (by kernel_check_true)
private theorem move66370 : moveTest 66370 = true := by kernel_check_true
private theorem target66370 : target (flat 66370) = 23319 := of_decide_eq_true (by kernel_check_true)
private theorem move66371 : moveTest 66371 = true := by kernel_check_true
private theorem target66371 : target (flat 66371) = 23333 := of_decide_eq_true (by kernel_check_true)
private theorem move66372 : moveTest 66372 = true := by kernel_check_true
private theorem target66372 : target (flat 66372) = 23330 := of_decide_eq_true (by kernel_check_true)
private theorem move66373 : moveTest 66373 = true := by kernel_check_true
private theorem target66373 : target (flat 66373) = 23332 := of_decide_eq_true (by kernel_check_true)
private theorem move66374 : moveTest 66374 = true := by kernel_check_true
private theorem target66374 : target (flat 66374) = 23323 := of_decide_eq_true (by kernel_check_true)
private theorem move66375 : moveTest 66375 = true := by kernel_check_true
private theorem target66375 : target (flat 66375) = 23331 := of_decide_eq_true (by kernel_check_true)
private theorem move66376 : moveTest 66376 = true := by kernel_check_true
private theorem target66376 : target (flat 66376) = 23320 := of_decide_eq_true (by kernel_check_true)
private theorem move66377 : moveTest 66377 = true := by kernel_check_true
private theorem target66377 : target (flat 66377) = 23321 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 394 0 = 66360 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 394 = 66378 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 394 id < 116067)
    (h : address 394 id < RankThreeLowData.upper 394) :
    moveTest (address 394 id) = true ∧
    let t := target (flat (address 394 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 394 id = address 394 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 66360 = true ∧ _
    rw [target66360]
    exact ⟨move66360, price23328, caps23328⟩
  · change moveTest 66361 = true ∧ _
    rw [target66361]
    exact ⟨move66361, price23316, caps23316⟩
  · change moveTest 66362 = true ∧ _
    rw [target66362]
    exact ⟨move66362, price23318, caps23318⟩
  · change moveTest 66363 = true ∧ _
    rw [target66363]
    exact ⟨move66363, price23322, caps23322⟩
  · change moveTest 66364 = true ∧ _
    rw [target66364]
    exact ⟨move66364, price23327, caps23327⟩
  · change moveTest 66365 = true ∧ _
    rw [target66365]
    exact ⟨move66365, price23324, caps23324⟩
  · change moveTest 66366 = true ∧ _
    rw [target66366]
    exact ⟨move66366, price23329, caps23329⟩
  · change moveTest 66367 = true ∧ _
    rw [target66367]
    exact ⟨move66367, price23317, caps23317⟩
  · change moveTest 66368 = true ∧ _
    rw [target66368]
    exact ⟨move66368, price23325, caps23325⟩
  · change moveTest 66369 = true ∧ _
    rw [target66369]
    exact ⟨move66369, price23326, caps23326⟩
  · change moveTest 66370 = true ∧ _
    rw [target66370]
    exact ⟨move66370, price23319, caps23319⟩
  · change moveTest 66371 = true ∧ _
    rw [target66371]
    exact ⟨move66371, price23333, caps23333⟩
  · change moveTest 66372 = true ∧ _
    rw [target66372]
    exact ⟨move66372, price23330, caps23330⟩
  · change moveTest 66373 = true ∧ _
    rw [target66373]
    exact ⟨move66373, price23332, caps23332⟩
  · change moveTest 66374 = true ∧ _
    rw [target66374]
    exact ⟨move66374, price23323, caps23323⟩
  · change moveTest 66375 = true ∧ _
    rw [target66375]
    exact ⟨move66375, price23331, caps23331⟩
  · change moveTest 66376 = true ∧ _
    rw [target66376]
    exact ⟨move66376, price23320, caps23320⟩
  · change moveTest 66377 = true ∧ _
    rw [target66377]
    exact ⟨move66377, price23321, caps23321⟩

theorem checked394Local : Checked (Archive.basis 3 394) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row394.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 394 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal394
    (row394.sound (by decide) tags394 terminal394 replay394) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index394.hits (RankThreeLowData.stars 394) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index394.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 394 localChecks id ordered f high


#print axioms checked394Local

end Levine.RankThreeLowCharts.Chart394
