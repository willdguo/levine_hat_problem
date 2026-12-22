import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0310

namespace Levine.RankThreeLowCharts.Chart310
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price20435 : RankThreeLowModel.test 20435 = true := by kernel_check_true

private theorem capChecks20435 :
    let q := RankThreeLowModel.row 20435
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20435 :
    let q := RankThreeLowModel.row 20435
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20435 x (List.mem_finRange x)

private theorem price20436 : RankThreeLowModel.test 20436 = true := by kernel_check_true

private theorem capChecks20436 :
    let q := RankThreeLowModel.row 20436
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20436 :
    let q := RankThreeLowModel.row 20436
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20436 x (List.mem_finRange x)

private theorem price20437 : RankThreeLowModel.test 20437 = true := by kernel_check_true

private theorem capChecks20437 :
    let q := RankThreeLowModel.row 20437
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20437 :
    let q := RankThreeLowModel.row 20437
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20437 x (List.mem_finRange x)

private theorem price20438 : RankThreeLowModel.test 20438 = true := by kernel_check_true

private theorem capChecks20438 :
    let q := RankThreeLowModel.row 20438
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20438 :
    let q := RankThreeLowModel.row 20438
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20438 x (List.mem_finRange x)

private theorem price20439 : RankThreeLowModel.test 20439 = true := by kernel_check_true

private theorem capChecks20439 :
    let q := RankThreeLowModel.row 20439
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20439 :
    let q := RankThreeLowModel.row 20439
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20439 x (List.mem_finRange x)

private theorem price20440 : RankThreeLowModel.test 20440 = true := by kernel_check_true

private theorem capChecks20440 :
    let q := RankThreeLowModel.row 20440
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20440 :
    let q := RankThreeLowModel.row 20440
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20440 x (List.mem_finRange x)

private theorem price20441 : RankThreeLowModel.test 20441 = true := by kernel_check_true

private theorem capChecks20441 :
    let q := RankThreeLowModel.row 20441
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20441 :
    let q := RankThreeLowModel.row 20441
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20441 x (List.mem_finRange x)

private theorem price20442 : RankThreeLowModel.test 20442 = true := by kernel_check_true

private theorem capChecks20442 :
    let q := RankThreeLowModel.row 20442
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20442 :
    let q := RankThreeLowModel.row 20442
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20442 x (List.mem_finRange x)

private theorem price20443 : RankThreeLowModel.test 20443 = true := by kernel_check_true

private theorem capChecks20443 :
    let q := RankThreeLowModel.row 20443
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20443 :
    let q := RankThreeLowModel.row 20443
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20443 x (List.mem_finRange x)

private theorem price20444 : RankThreeLowModel.test 20444 = true := by kernel_check_true

private theorem capChecks20444 :
    let q := RankThreeLowModel.row 20444
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20444 :
    let q := RankThreeLowModel.row 20444
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20444 x (List.mem_finRange x)

private theorem price20445 : RankThreeLowModel.test 20445 = true := by kernel_check_true

private theorem capChecks20445 :
    let q := RankThreeLowModel.row 20445
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20445 :
    let q := RankThreeLowModel.row 20445
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20445 x (List.mem_finRange x)

private theorem price20446 : RankThreeLowModel.test 20446 = true := by kernel_check_true

private theorem capChecks20446 :
    let q := RankThreeLowModel.row 20446
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20446 :
    let q := RankThreeLowModel.row 20446
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20446 x (List.mem_finRange x)

private theorem price20447 : RankThreeLowModel.test 20447 = true := by kernel_check_true

private theorem capChecks20447 :
    let q := RankThreeLowModel.row 20447
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20447 :
    let q := RankThreeLowModel.row 20447
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20447 x (List.mem_finRange x)
private theorem move61399 : moveTest 61399 = true := by kernel_check_true
private theorem target61399 : target (flat 61399) = 20447 := of_decide_eq_true (by kernel_check_true)
private theorem move61400 : moveTest 61400 = true := by kernel_check_true
private theorem target61400 : target (flat 61400) = 20444 := of_decide_eq_true (by kernel_check_true)
private theorem move61401 : moveTest 61401 = true := by kernel_check_true
private theorem target61401 : target (flat 61401) = 20444 := of_decide_eq_true (by kernel_check_true)
private theorem move61402 : moveTest 61402 = true := by kernel_check_true
private theorem target61402 : target (flat 61402) = 20441 := of_decide_eq_true (by kernel_check_true)
private theorem move61403 : moveTest 61403 = true := by kernel_check_true
private theorem target61403 : target (flat 61403) = 20441 := of_decide_eq_true (by kernel_check_true)
private theorem move61404 : moveTest 61404 = true := by kernel_check_true
private theorem target61404 : target (flat 61404) = 20447 := of_decide_eq_true (by kernel_check_true)
private theorem move61405 : moveTest 61405 = true := by kernel_check_true
private theorem target61405 : target (flat 61405) = 20444 := of_decide_eq_true (by kernel_check_true)
private theorem move61406 : moveTest 61406 = true := by kernel_check_true
private theorem target61406 : target (flat 61406) = 20444 := of_decide_eq_true (by kernel_check_true)
private theorem move61407 : moveTest 61407 = true := by kernel_check_true
private theorem target61407 : target (flat 61407) = 20441 := of_decide_eq_true (by kernel_check_true)
private theorem move61408 : moveTest 61408 = true := by kernel_check_true
private theorem target61408 : target (flat 61408) = 20441 := of_decide_eq_true (by kernel_check_true)
private theorem move61409 : moveTest 61409 = true := by kernel_check_true
private theorem target61409 : target (flat 61409) = 20445 := of_decide_eq_true (by kernel_check_true)
private theorem move61410 : moveTest 61410 = true := by kernel_check_true
private theorem target61410 : target (flat 61410) = 20445 := of_decide_eq_true (by kernel_check_true)
private theorem move61411 : moveTest 61411 = true := by kernel_check_true
private theorem target61411 : target (flat 61411) = 20440 := of_decide_eq_true (by kernel_check_true)
private theorem move61412 : moveTest 61412 = true := by kernel_check_true
private theorem target61412 : target (flat 61412) = 20438 := of_decide_eq_true (by kernel_check_true)
private theorem move61413 : moveTest 61413 = true := by kernel_check_true
private theorem target61413 : target (flat 61413) = 20446 := of_decide_eq_true (by kernel_check_true)
private theorem move61414 : moveTest 61414 = true := by kernel_check_true
private theorem target61414 : target (flat 61414) = 20439 := of_decide_eq_true (by kernel_check_true)
private theorem move61415 : moveTest 61415 = true := by kernel_check_true
private theorem target61415 : target (flat 61415) = 20436 := of_decide_eq_true (by kernel_check_true)
private theorem move61416 : moveTest 61416 = true := by kernel_check_true
private theorem target61416 : target (flat 61416) = 20438 := of_decide_eq_true (by kernel_check_true)
private theorem move61417 : moveTest 61417 = true := by kernel_check_true
private theorem target61417 : target (flat 61417) = 20446 := of_decide_eq_true (by kernel_check_true)
private theorem move61418 : moveTest 61418 = true := by kernel_check_true
private theorem target61418 : target (flat 61418) = 20436 := of_decide_eq_true (by kernel_check_true)
private theorem move61419 : moveTest 61419 = true := by kernel_check_true
private theorem target61419 : target (flat 61419) = 20442 := of_decide_eq_true (by kernel_check_true)
private theorem move61420 : moveTest 61420 = true := by kernel_check_true
private theorem target61420 : target (flat 61420) = 20442 := of_decide_eq_true (by kernel_check_true)
private theorem move61421 : moveTest 61421 = true := by kernel_check_true
private theorem target61421 : target (flat 61421) = 20437 := of_decide_eq_true (by kernel_check_true)
private theorem move61422 : moveTest 61422 = true := by kernel_check_true
private theorem target61422 : target (flat 61422) = 20443 := of_decide_eq_true (by kernel_check_true)
private theorem move61423 : moveTest 61423 = true := by kernel_check_true
private theorem target61423 : target (flat 61423) = 20435 := of_decide_eq_true (by kernel_check_true)
private theorem move61424 : moveTest 61424 = true := by kernel_check_true
private theorem target61424 : target (flat 61424) = 20437 := of_decide_eq_true (by kernel_check_true)
private theorem move61425 : moveTest 61425 = true := by kernel_check_true
private theorem target61425 : target (flat 61425) = 20443 := of_decide_eq_true (by kernel_check_true)
private theorem move61426 : moveTest 61426 = true := by kernel_check_true
private theorem target61426 : target (flat 61426) = 20435 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 310 0 = 61399 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 310 = 61427 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 310 id < 116067)
    (h : address 310 id < RankThreeLowData.upper 310) :
    moveTest (address 310 id) = true ∧
    let t := target (flat (address 310 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 310 id = address 310 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 61399 = true ∧ _
    rw [target61399]
    exact ⟨move61399, price20447, caps20447⟩
  · change moveTest 61400 = true ∧ _
    rw [target61400]
    exact ⟨move61400, price20444, caps20444⟩
  · change moveTest 61401 = true ∧ _
    rw [target61401]
    exact ⟨move61401, price20444, caps20444⟩
  · change moveTest 61402 = true ∧ _
    rw [target61402]
    exact ⟨move61402, price20441, caps20441⟩
  · change moveTest 61403 = true ∧ _
    rw [target61403]
    exact ⟨move61403, price20441, caps20441⟩
  · change moveTest 61404 = true ∧ _
    rw [target61404]
    exact ⟨move61404, price20447, caps20447⟩
  · change moveTest 61405 = true ∧ _
    rw [target61405]
    exact ⟨move61405, price20444, caps20444⟩
  · change moveTest 61406 = true ∧ _
    rw [target61406]
    exact ⟨move61406, price20444, caps20444⟩
  · change moveTest 61407 = true ∧ _
    rw [target61407]
    exact ⟨move61407, price20441, caps20441⟩
  · change moveTest 61408 = true ∧ _
    rw [target61408]
    exact ⟨move61408, price20441, caps20441⟩
  · change moveTest 61409 = true ∧ _
    rw [target61409]
    exact ⟨move61409, price20445, caps20445⟩
  · change moveTest 61410 = true ∧ _
    rw [target61410]
    exact ⟨move61410, price20445, caps20445⟩
  · change moveTest 61411 = true ∧ _
    rw [target61411]
    exact ⟨move61411, price20440, caps20440⟩
  · change moveTest 61412 = true ∧ _
    rw [target61412]
    exact ⟨move61412, price20438, caps20438⟩
  · change moveTest 61413 = true ∧ _
    rw [target61413]
    exact ⟨move61413, price20446, caps20446⟩
  · change moveTest 61414 = true ∧ _
    rw [target61414]
    exact ⟨move61414, price20439, caps20439⟩
  · change moveTest 61415 = true ∧ _
    rw [target61415]
    exact ⟨move61415, price20436, caps20436⟩
  · change moveTest 61416 = true ∧ _
    rw [target61416]
    exact ⟨move61416, price20438, caps20438⟩
  · change moveTest 61417 = true ∧ _
    rw [target61417]
    exact ⟨move61417, price20446, caps20446⟩
  · change moveTest 61418 = true ∧ _
    rw [target61418]
    exact ⟨move61418, price20436, caps20436⟩
  · change moveTest 61419 = true ∧ _
    rw [target61419]
    exact ⟨move61419, price20442, caps20442⟩
  · change moveTest 61420 = true ∧ _
    rw [target61420]
    exact ⟨move61420, price20442, caps20442⟩
  · change moveTest 61421 = true ∧ _
    rw [target61421]
    exact ⟨move61421, price20437, caps20437⟩
  · change moveTest 61422 = true ∧ _
    rw [target61422]
    exact ⟨move61422, price20443, caps20443⟩
  · change moveTest 61423 = true ∧ _
    rw [target61423]
    exact ⟨move61423, price20435, caps20435⟩
  · change moveTest 61424 = true ∧ _
    rw [target61424]
    exact ⟨move61424, price20437, caps20437⟩
  · change moveTest 61425 = true ∧ _
    rw [target61425]
    exact ⟨move61425, price20443, caps20443⟩
  · change moveTest 61426 = true ∧ _
    rw [target61426]
    exact ⟨move61426, price20435, caps20435⟩

theorem checked310Local : Checked (Archive.basis 3 310) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row310.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 310 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal310
    (row310.sound (by decide) tags310 terminal310 replay310) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index310.hits (RankThreeLowData.stars 310) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index310.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 310 localChecks id ordered f high


#print axioms checked310Local

end Levine.RankThreeLowCharts.Chart310
