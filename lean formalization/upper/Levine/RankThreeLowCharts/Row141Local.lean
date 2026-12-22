import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0141

namespace Levine.RankThreeLowCharts.Chart141
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price12353 : RankThreeLowModel.test 12353 = true := by kernel_check_true

private theorem capChecks12353 :
    let q := RankThreeLowModel.row 12353
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12353 :
    let q := RankThreeLowModel.row 12353
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12353 x (List.mem_finRange x)

private theorem price12354 : RankThreeLowModel.test 12354 = true := by kernel_check_true

private theorem capChecks12354 :
    let q := RankThreeLowModel.row 12354
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12354 :
    let q := RankThreeLowModel.row 12354
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12354 x (List.mem_finRange x)

private theorem price12355 : RankThreeLowModel.test 12355 = true := by kernel_check_true

private theorem capChecks12355 :
    let q := RankThreeLowModel.row 12355
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12355 :
    let q := RankThreeLowModel.row 12355
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12355 x (List.mem_finRange x)

private theorem price12356 : RankThreeLowModel.test 12356 = true := by kernel_check_true

private theorem capChecks12356 :
    let q := RankThreeLowModel.row 12356
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12356 :
    let q := RankThreeLowModel.row 12356
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12356 x (List.mem_finRange x)

private theorem price12357 : RankThreeLowModel.test 12357 = true := by kernel_check_true

private theorem capChecks12357 :
    let q := RankThreeLowModel.row 12357
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12357 :
    let q := RankThreeLowModel.row 12357
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12357 x (List.mem_finRange x)

private theorem price12358 : RankThreeLowModel.test 12358 = true := by kernel_check_true

private theorem capChecks12358 :
    let q := RankThreeLowModel.row 12358
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12358 :
    let q := RankThreeLowModel.row 12358
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12358 x (List.mem_finRange x)

private theorem price12359 : RankThreeLowModel.test 12359 = true := by kernel_check_true

private theorem capChecks12359 :
    let q := RankThreeLowModel.row 12359
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12359 :
    let q := RankThreeLowModel.row 12359
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12359 x (List.mem_finRange x)

private theorem price12360 : RankThreeLowModel.test 12360 = true := by kernel_check_true

private theorem capChecks12360 :
    let q := RankThreeLowModel.row 12360
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12360 :
    let q := RankThreeLowModel.row 12360
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12360 x (List.mem_finRange x)

private theorem price12361 : RankThreeLowModel.test 12361 = true := by kernel_check_true

private theorem capChecks12361 :
    let q := RankThreeLowModel.row 12361
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12361 :
    let q := RankThreeLowModel.row 12361
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12361 x (List.mem_finRange x)

private theorem price12362 : RankThreeLowModel.test 12362 = true := by kernel_check_true

private theorem capChecks12362 :
    let q := RankThreeLowModel.row 12362
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12362 :
    let q := RankThreeLowModel.row 12362
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12362 x (List.mem_finRange x)

private theorem price12363 : RankThreeLowModel.test 12363 = true := by kernel_check_true

private theorem capChecks12363 :
    let q := RankThreeLowModel.row 12363
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12363 :
    let q := RankThreeLowModel.row 12363
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12363 x (List.mem_finRange x)

private theorem price12364 : RankThreeLowModel.test 12364 = true := by kernel_check_true

private theorem capChecks12364 :
    let q := RankThreeLowModel.row 12364
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12364 :
    let q := RankThreeLowModel.row 12364
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12364 x (List.mem_finRange x)

private theorem price12365 : RankThreeLowModel.test 12365 = true := by kernel_check_true

private theorem capChecks12365 :
    let q := RankThreeLowModel.row 12365
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12365 :
    let q := RankThreeLowModel.row 12365
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12365 x (List.mem_finRange x)

private theorem price12366 : RankThreeLowModel.test 12366 = true := by kernel_check_true

private theorem capChecks12366 :
    let q := RankThreeLowModel.row 12366
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12366 :
    let q := RankThreeLowModel.row 12366
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12366 x (List.mem_finRange x)

private theorem price12367 : RankThreeLowModel.test 12367 = true := by kernel_check_true

private theorem capChecks12367 :
    let q := RankThreeLowModel.row 12367
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12367 :
    let q := RankThreeLowModel.row 12367
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12367 x (List.mem_finRange x)

private theorem price12368 : RankThreeLowModel.test 12368 = true := by kernel_check_true

private theorem capChecks12368 :
    let q := RankThreeLowModel.row 12368
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12368 :
    let q := RankThreeLowModel.row 12368
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12368 x (List.mem_finRange x)

private theorem price12369 : RankThreeLowModel.test 12369 = true := by kernel_check_true

private theorem capChecks12369 :
    let q := RankThreeLowModel.row 12369
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12369 :
    let q := RankThreeLowModel.row 12369
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12369 x (List.mem_finRange x)

private theorem price12370 : RankThreeLowModel.test 12370 = true := by kernel_check_true

private theorem capChecks12370 :
    let q := RankThreeLowModel.row 12370
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps12370 :
    let q := RankThreeLowModel.row 12370
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks12370 x (List.mem_finRange x)
private theorem move39411 : moveTest 39411 = true := by kernel_check_true
private theorem target39411 : target (flat 39411) = 12355 := of_decide_eq_true (by kernel_check_true)
private theorem move39412 : moveTest 39412 = true := by kernel_check_true
private theorem target39412 : target (flat 39412) = 12368 := of_decide_eq_true (by kernel_check_true)
private theorem move39413 : moveTest 39413 = true := by kernel_check_true
private theorem target39413 : target (flat 39413) = 12360 := of_decide_eq_true (by kernel_check_true)
private theorem move39414 : moveTest 39414 = true := by kernel_check_true
private theorem target39414 : target (flat 39414) = 12364 := of_decide_eq_true (by kernel_check_true)
private theorem move39415 : moveTest 39415 = true := by kernel_check_true
private theorem target39415 : target (flat 39415) = 12357 := of_decide_eq_true (by kernel_check_true)
private theorem move39416 : moveTest 39416 = true := by kernel_check_true
private theorem target39416 : target (flat 39416) = 12363 := of_decide_eq_true (by kernel_check_true)
private theorem move39417 : moveTest 39417 = true := by kernel_check_true
private theorem target39417 : target (flat 39417) = 12366 := of_decide_eq_true (by kernel_check_true)
private theorem move39418 : moveTest 39418 = true := by kernel_check_true
private theorem target39418 : target (flat 39418) = 12353 := of_decide_eq_true (by kernel_check_true)
private theorem move39419 : moveTest 39419 = true := by kernel_check_true
private theorem target39419 : target (flat 39419) = 12359 := of_decide_eq_true (by kernel_check_true)
private theorem move39420 : moveTest 39420 = true := by kernel_check_true
private theorem target39420 : target (flat 39420) = 12354 := of_decide_eq_true (by kernel_check_true)
private theorem move39421 : moveTest 39421 = true := by kernel_check_true
private theorem target39421 : target (flat 39421) = 12358 := of_decide_eq_true (by kernel_check_true)
private theorem move39422 : moveTest 39422 = true := by kernel_check_true
private theorem target39422 : target (flat 39422) = 12367 := of_decide_eq_true (by kernel_check_true)
private theorem move39423 : moveTest 39423 = true := by kernel_check_true
private theorem target39423 : target (flat 39423) = 12370 := of_decide_eq_true (by kernel_check_true)
private theorem move39424 : moveTest 39424 = true := by kernel_check_true
private theorem target39424 : target (flat 39424) = 12362 := of_decide_eq_true (by kernel_check_true)
private theorem move39425 : moveTest 39425 = true := by kernel_check_true
private theorem target39425 : target (flat 39425) = 12356 := of_decide_eq_true (by kernel_check_true)
private theorem move39426 : moveTest 39426 = true := by kernel_check_true
private theorem target39426 : target (flat 39426) = 12369 := of_decide_eq_true (by kernel_check_true)
private theorem move39427 : moveTest 39427 = true := by kernel_check_true
private theorem target39427 : target (flat 39427) = 12361 := of_decide_eq_true (by kernel_check_true)
private theorem move39428 : moveTest 39428 = true := by kernel_check_true
private theorem target39428 : target (flat 39428) = 12365 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 141 0 = 39411 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 141 = 39429 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 141 id < 116067)
    (h : address 141 id < RankThreeLowData.upper 141) :
    moveTest (address 141 id) = true ∧
    let t := target (flat (address 141 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 141 id = address 141 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 39411 = true ∧ _
    rw [target39411]
    exact ⟨move39411, price12355, caps12355⟩
  · change moveTest 39412 = true ∧ _
    rw [target39412]
    exact ⟨move39412, price12368, caps12368⟩
  · change moveTest 39413 = true ∧ _
    rw [target39413]
    exact ⟨move39413, price12360, caps12360⟩
  · change moveTest 39414 = true ∧ _
    rw [target39414]
    exact ⟨move39414, price12364, caps12364⟩
  · change moveTest 39415 = true ∧ _
    rw [target39415]
    exact ⟨move39415, price12357, caps12357⟩
  · change moveTest 39416 = true ∧ _
    rw [target39416]
    exact ⟨move39416, price12363, caps12363⟩
  · change moveTest 39417 = true ∧ _
    rw [target39417]
    exact ⟨move39417, price12366, caps12366⟩
  · change moveTest 39418 = true ∧ _
    rw [target39418]
    exact ⟨move39418, price12353, caps12353⟩
  · change moveTest 39419 = true ∧ _
    rw [target39419]
    exact ⟨move39419, price12359, caps12359⟩
  · change moveTest 39420 = true ∧ _
    rw [target39420]
    exact ⟨move39420, price12354, caps12354⟩
  · change moveTest 39421 = true ∧ _
    rw [target39421]
    exact ⟨move39421, price12358, caps12358⟩
  · change moveTest 39422 = true ∧ _
    rw [target39422]
    exact ⟨move39422, price12367, caps12367⟩
  · change moveTest 39423 = true ∧ _
    rw [target39423]
    exact ⟨move39423, price12370, caps12370⟩
  · change moveTest 39424 = true ∧ _
    rw [target39424]
    exact ⟨move39424, price12362, caps12362⟩
  · change moveTest 39425 = true ∧ _
    rw [target39425]
    exact ⟨move39425, price12356, caps12356⟩
  · change moveTest 39426 = true ∧ _
    rw [target39426]
    exact ⟨move39426, price12369, caps12369⟩
  · change moveTest 39427 = true ∧ _
    rw [target39427]
    exact ⟨move39427, price12361, caps12361⟩
  · change moveTest 39428 = true ∧ _
    rw [target39428]
    exact ⟨move39428, price12365, caps12365⟩

theorem checked141Local : Checked (Archive.basis 3 141) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row141.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 141 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal141
    (row141.sound (by decide) tags141 terminal141 replay141) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index141.hits (RankThreeLowData.stars 141) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index141.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 141 localChecks id ordered f high


#print axioms checked141Local

end Levine.RankThreeLowCharts.Chart141
