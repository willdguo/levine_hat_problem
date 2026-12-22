import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0274

namespace Levine.RankThreeLowCharts.Chart274
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price18685 : RankThreeLowModel.test 18685 = true := by kernel_check_true

private theorem capChecks18685 :
    let q := RankThreeLowModel.row 18685
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18685 :
    let q := RankThreeLowModel.row 18685
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18685 x (List.mem_finRange x)

private theorem price18686 : RankThreeLowModel.test 18686 = true := by kernel_check_true

private theorem capChecks18686 :
    let q := RankThreeLowModel.row 18686
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18686 :
    let q := RankThreeLowModel.row 18686
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18686 x (List.mem_finRange x)

private theorem price18687 : RankThreeLowModel.test 18687 = true := by kernel_check_true

private theorem capChecks18687 :
    let q := RankThreeLowModel.row 18687
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18687 :
    let q := RankThreeLowModel.row 18687
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18687 x (List.mem_finRange x)

private theorem price18688 : RankThreeLowModel.test 18688 = true := by kernel_check_true

private theorem capChecks18688 :
    let q := RankThreeLowModel.row 18688
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18688 :
    let q := RankThreeLowModel.row 18688
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18688 x (List.mem_finRange x)

private theorem price18689 : RankThreeLowModel.test 18689 = true := by kernel_check_true

private theorem capChecks18689 :
    let q := RankThreeLowModel.row 18689
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18689 :
    let q := RankThreeLowModel.row 18689
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18689 x (List.mem_finRange x)

private theorem price18690 : RankThreeLowModel.test 18690 = true := by kernel_check_true

private theorem capChecks18690 :
    let q := RankThreeLowModel.row 18690
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18690 :
    let q := RankThreeLowModel.row 18690
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18690 x (List.mem_finRange x)

private theorem price18691 : RankThreeLowModel.test 18691 = true := by kernel_check_true

private theorem capChecks18691 :
    let q := RankThreeLowModel.row 18691
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18691 :
    let q := RankThreeLowModel.row 18691
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18691 x (List.mem_finRange x)

private theorem price18692 : RankThreeLowModel.test 18692 = true := by kernel_check_true

private theorem capChecks18692 :
    let q := RankThreeLowModel.row 18692
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18692 :
    let q := RankThreeLowModel.row 18692
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18692 x (List.mem_finRange x)

private theorem price18693 : RankThreeLowModel.test 18693 = true := by kernel_check_true

private theorem capChecks18693 :
    let q := RankThreeLowModel.row 18693
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18693 :
    let q := RankThreeLowModel.row 18693
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18693 x (List.mem_finRange x)

private theorem price18694 : RankThreeLowModel.test 18694 = true := by kernel_check_true

private theorem capChecks18694 :
    let q := RankThreeLowModel.row 18694
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18694 :
    let q := RankThreeLowModel.row 18694
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18694 x (List.mem_finRange x)

private theorem price18695 : RankThreeLowModel.test 18695 = true := by kernel_check_true

private theorem capChecks18695 :
    let q := RankThreeLowModel.row 18695
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18695 :
    let q := RankThreeLowModel.row 18695
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18695 x (List.mem_finRange x)

private theorem price18696 : RankThreeLowModel.test 18696 = true := by kernel_check_true

private theorem capChecks18696 :
    let q := RankThreeLowModel.row 18696
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18696 :
    let q := RankThreeLowModel.row 18696
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18696 x (List.mem_finRange x)

private theorem price18697 : RankThreeLowModel.test 18697 = true := by kernel_check_true

private theorem capChecks18697 :
    let q := RankThreeLowModel.row 18697
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18697 :
    let q := RankThreeLowModel.row 18697
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18697 x (List.mem_finRange x)

private theorem price18698 : RankThreeLowModel.test 18698 = true := by kernel_check_true

private theorem capChecks18698 :
    let q := RankThreeLowModel.row 18698
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18698 :
    let q := RankThreeLowModel.row 18698
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18698 x (List.mem_finRange x)

private theorem price18699 : RankThreeLowModel.test 18699 = true := by kernel_check_true

private theorem capChecks18699 :
    let q := RankThreeLowModel.row 18699
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18699 :
    let q := RankThreeLowModel.row 18699
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18699 x (List.mem_finRange x)

private theorem price18700 : RankThreeLowModel.test 18700 = true := by kernel_check_true

private theorem capChecks18700 :
    let q := RankThreeLowModel.row 18700
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18700 :
    let q := RankThreeLowModel.row 18700
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18700 x (List.mem_finRange x)
private theorem move56459 : moveTest 56459 = true := by kernel_check_true
private theorem target56459 : target (flat 56459) = 18694 := of_decide_eq_true (by kernel_check_true)
private theorem move56460 : moveTest 56460 = true := by kernel_check_true
private theorem target56460 : target (flat 56460) = 18694 := of_decide_eq_true (by kernel_check_true)
private theorem move56461 : moveTest 56461 = true := by kernel_check_true
private theorem target56461 : target (flat 56461) = 18695 := of_decide_eq_true (by kernel_check_true)
private theorem move56462 : moveTest 56462 = true := by kernel_check_true
private theorem target56462 : target (flat 56462) = 18693 := of_decide_eq_true (by kernel_check_true)
private theorem move56463 : moveTest 56463 = true := by kernel_check_true
private theorem target56463 : target (flat 56463) = 18685 := of_decide_eq_true (by kernel_check_true)
private theorem move56464 : moveTest 56464 = true := by kernel_check_true
private theorem target56464 : target (flat 56464) = 18688 := of_decide_eq_true (by kernel_check_true)
private theorem move56465 : moveTest 56465 = true := by kernel_check_true
private theorem target56465 : target (flat 56465) = 18698 := of_decide_eq_true (by kernel_check_true)
private theorem move56466 : moveTest 56466 = true := by kernel_check_true
private theorem target56466 : target (flat 56466) = 18686 := of_decide_eq_true (by kernel_check_true)
private theorem move56467 : moveTest 56467 = true := by kernel_check_true
private theorem target56467 : target (flat 56467) = 18687 := of_decide_eq_true (by kernel_check_true)
private theorem move56468 : moveTest 56468 = true := by kernel_check_true
private theorem target56468 : target (flat 56468) = 18695 := of_decide_eq_true (by kernel_check_true)
private theorem move56469 : moveTest 56469 = true := by kernel_check_true
private theorem target56469 : target (flat 56469) = 18693 := of_decide_eq_true (by kernel_check_true)
private theorem move56470 : moveTest 56470 = true := by kernel_check_true
private theorem target56470 : target (flat 56470) = 18685 := of_decide_eq_true (by kernel_check_true)
private theorem move56471 : moveTest 56471 = true := by kernel_check_true
private theorem target56471 : target (flat 56471) = 18688 := of_decide_eq_true (by kernel_check_true)
private theorem move56472 : moveTest 56472 = true := by kernel_check_true
private theorem target56472 : target (flat 56472) = 18698 := of_decide_eq_true (by kernel_check_true)
private theorem move56473 : moveTest 56473 = true := by kernel_check_true
private theorem target56473 : target (flat 56473) = 18686 := of_decide_eq_true (by kernel_check_true)
private theorem move56474 : moveTest 56474 = true := by kernel_check_true
private theorem target56474 : target (flat 56474) = 18687 := of_decide_eq_true (by kernel_check_true)
private theorem move56475 : moveTest 56475 = true := by kernel_check_true
private theorem target56475 : target (flat 56475) = 18694 := of_decide_eq_true (by kernel_check_true)
private theorem move56476 : moveTest 56476 = true := by kernel_check_true
private theorem target56476 : target (flat 56476) = 18695 := of_decide_eq_true (by kernel_check_true)
private theorem move56477 : moveTest 56477 = true := by kernel_check_true
private theorem target56477 : target (flat 56477) = 18693 := of_decide_eq_true (by kernel_check_true)
private theorem move56478 : moveTest 56478 = true := by kernel_check_true
private theorem target56478 : target (flat 56478) = 18685 := of_decide_eq_true (by kernel_check_true)
private theorem move56479 : moveTest 56479 = true := by kernel_check_true
private theorem target56479 : target (flat 56479) = 18688 := of_decide_eq_true (by kernel_check_true)
private theorem move56480 : moveTest 56480 = true := by kernel_check_true
private theorem target56480 : target (flat 56480) = 18698 := of_decide_eq_true (by kernel_check_true)
private theorem move56481 : moveTest 56481 = true := by kernel_check_true
private theorem target56481 : target (flat 56481) = 18686 := of_decide_eq_true (by kernel_check_true)
private theorem move56482 : moveTest 56482 = true := by kernel_check_true
private theorem target56482 : target (flat 56482) = 18687 := of_decide_eq_true (by kernel_check_true)
private theorem move56483 : moveTest 56483 = true := by kernel_check_true
private theorem target56483 : target (flat 56483) = 18689 := of_decide_eq_true (by kernel_check_true)
private theorem move56484 : moveTest 56484 = true := by kernel_check_true
private theorem target56484 : target (flat 56484) = 18699 := of_decide_eq_true (by kernel_check_true)
private theorem move56485 : moveTest 56485 = true := by kernel_check_true
private theorem target56485 : target (flat 56485) = 18692 := of_decide_eq_true (by kernel_check_true)
private theorem move56486 : moveTest 56486 = true := by kernel_check_true
private theorem target56486 : target (flat 56486) = 18696 := of_decide_eq_true (by kernel_check_true)
private theorem move56487 : moveTest 56487 = true := by kernel_check_true
private theorem target56487 : target (flat 56487) = 18690 := of_decide_eq_true (by kernel_check_true)
private theorem move56488 : moveTest 56488 = true := by kernel_check_true
private theorem target56488 : target (flat 56488) = 18700 := of_decide_eq_true (by kernel_check_true)
private theorem move56489 : moveTest 56489 = true := by kernel_check_true
private theorem target56489 : target (flat 56489) = 18700 := of_decide_eq_true (by kernel_check_true)
private theorem move56490 : moveTest 56490 = true := by kernel_check_true
private theorem target56490 : target (flat 56490) = 18691 := of_decide_eq_true (by kernel_check_true)
private theorem move56491 : moveTest 56491 = true := by kernel_check_true
private theorem target56491 : target (flat 56491) = 18691 := of_decide_eq_true (by kernel_check_true)
private theorem move56492 : moveTest 56492 = true := by kernel_check_true
private theorem target56492 : target (flat 56492) = 18697 := of_decide_eq_true (by kernel_check_true)
private theorem move56493 : moveTest 56493 = true := by kernel_check_true
private theorem target56493 : target (flat 56493) = 18697 := of_decide_eq_true (by kernel_check_true)
private theorem move56494 : moveTest 56494 = true := by kernel_check_true
private theorem target56494 : target (flat 56494) = 18694 := of_decide_eq_true (by kernel_check_true)
private theorem move56495 : moveTest 56495 = true := by kernel_check_true
private theorem target56495 : target (flat 56495) = 18695 := of_decide_eq_true (by kernel_check_true)
private theorem move56496 : moveTest 56496 = true := by kernel_check_true
private theorem target56496 : target (flat 56496) = 18693 := of_decide_eq_true (by kernel_check_true)
private theorem move56497 : moveTest 56497 = true := by kernel_check_true
private theorem target56497 : target (flat 56497) = 18685 := of_decide_eq_true (by kernel_check_true)
private theorem move56498 : moveTest 56498 = true := by kernel_check_true
private theorem target56498 : target (flat 56498) = 18688 := of_decide_eq_true (by kernel_check_true)
private theorem move56499 : moveTest 56499 = true := by kernel_check_true
private theorem target56499 : target (flat 56499) = 18698 := of_decide_eq_true (by kernel_check_true)
private theorem move56500 : moveTest 56500 = true := by kernel_check_true
private theorem target56500 : target (flat 56500) = 18686 := of_decide_eq_true (by kernel_check_true)
private theorem move56501 : moveTest 56501 = true := by kernel_check_true
private theorem target56501 : target (flat 56501) = 18687 := of_decide_eq_true (by kernel_check_true)
private theorem move56502 : moveTest 56502 = true := by kernel_check_true
private theorem target56502 : target (flat 56502) = 18690 := of_decide_eq_true (by kernel_check_true)
private theorem move56503 : moveTest 56503 = true := by kernel_check_true
private theorem target56503 : target (flat 56503) = 18700 := of_decide_eq_true (by kernel_check_true)
private theorem move56504 : moveTest 56504 = true := by kernel_check_true
private theorem target56504 : target (flat 56504) = 18700 := of_decide_eq_true (by kernel_check_true)
private theorem move56505 : moveTest 56505 = true := by kernel_check_true
private theorem target56505 : target (flat 56505) = 18691 := of_decide_eq_true (by kernel_check_true)
private theorem move56506 : moveTest 56506 = true := by kernel_check_true
private theorem target56506 : target (flat 56506) = 18691 := of_decide_eq_true (by kernel_check_true)
private theorem move56507 : moveTest 56507 = true := by kernel_check_true
private theorem target56507 : target (flat 56507) = 18697 := of_decide_eq_true (by kernel_check_true)
private theorem move56508 : moveTest 56508 = true := by kernel_check_true
private theorem target56508 : target (flat 56508) = 18697 := of_decide_eq_true (by kernel_check_true)
private theorem move56509 : moveTest 56509 = true := by kernel_check_true
private theorem target56509 : target (flat 56509) = 18689 := of_decide_eq_true (by kernel_check_true)
private theorem move56510 : moveTest 56510 = true := by kernel_check_true
private theorem target56510 : target (flat 56510) = 18699 := of_decide_eq_true (by kernel_check_true)
private theorem move56511 : moveTest 56511 = true := by kernel_check_true
private theorem target56511 : target (flat 56511) = 18692 := of_decide_eq_true (by kernel_check_true)
private theorem move56512 : moveTest 56512 = true := by kernel_check_true
private theorem target56512 : target (flat 56512) = 18696 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 274 0 = 56459 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 274 = 56513 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 274 id < 116067)
    (h : address 274 id < RankThreeLowData.upper 274) :
    moveTest (address 274 id) = true ∧
    let t := target (flat (address 274 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 274 id = address 274 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 56459 = true ∧ _
    rw [target56459]
    exact ⟨move56459, price18694, caps18694⟩
  · change moveTest 56460 = true ∧ _
    rw [target56460]
    exact ⟨move56460, price18694, caps18694⟩
  · change moveTest 56461 = true ∧ _
    rw [target56461]
    exact ⟨move56461, price18695, caps18695⟩
  · change moveTest 56462 = true ∧ _
    rw [target56462]
    exact ⟨move56462, price18693, caps18693⟩
  · change moveTest 56463 = true ∧ _
    rw [target56463]
    exact ⟨move56463, price18685, caps18685⟩
  · change moveTest 56464 = true ∧ _
    rw [target56464]
    exact ⟨move56464, price18688, caps18688⟩
  · change moveTest 56465 = true ∧ _
    rw [target56465]
    exact ⟨move56465, price18698, caps18698⟩
  · change moveTest 56466 = true ∧ _
    rw [target56466]
    exact ⟨move56466, price18686, caps18686⟩
  · change moveTest 56467 = true ∧ _
    rw [target56467]
    exact ⟨move56467, price18687, caps18687⟩
  · change moveTest 56468 = true ∧ _
    rw [target56468]
    exact ⟨move56468, price18695, caps18695⟩
  · change moveTest 56469 = true ∧ _
    rw [target56469]
    exact ⟨move56469, price18693, caps18693⟩
  · change moveTest 56470 = true ∧ _
    rw [target56470]
    exact ⟨move56470, price18685, caps18685⟩
  · change moveTest 56471 = true ∧ _
    rw [target56471]
    exact ⟨move56471, price18688, caps18688⟩
  · change moveTest 56472 = true ∧ _
    rw [target56472]
    exact ⟨move56472, price18698, caps18698⟩
  · change moveTest 56473 = true ∧ _
    rw [target56473]
    exact ⟨move56473, price18686, caps18686⟩
  · change moveTest 56474 = true ∧ _
    rw [target56474]
    exact ⟨move56474, price18687, caps18687⟩
  · change moveTest 56475 = true ∧ _
    rw [target56475]
    exact ⟨move56475, price18694, caps18694⟩
  · change moveTest 56476 = true ∧ _
    rw [target56476]
    exact ⟨move56476, price18695, caps18695⟩
  · change moveTest 56477 = true ∧ _
    rw [target56477]
    exact ⟨move56477, price18693, caps18693⟩
  · change moveTest 56478 = true ∧ _
    rw [target56478]
    exact ⟨move56478, price18685, caps18685⟩
  · change moveTest 56479 = true ∧ _
    rw [target56479]
    exact ⟨move56479, price18688, caps18688⟩
  · change moveTest 56480 = true ∧ _
    rw [target56480]
    exact ⟨move56480, price18698, caps18698⟩
  · change moveTest 56481 = true ∧ _
    rw [target56481]
    exact ⟨move56481, price18686, caps18686⟩
  · change moveTest 56482 = true ∧ _
    rw [target56482]
    exact ⟨move56482, price18687, caps18687⟩
  · change moveTest 56483 = true ∧ _
    rw [target56483]
    exact ⟨move56483, price18689, caps18689⟩
  · change moveTest 56484 = true ∧ _
    rw [target56484]
    exact ⟨move56484, price18699, caps18699⟩
  · change moveTest 56485 = true ∧ _
    rw [target56485]
    exact ⟨move56485, price18692, caps18692⟩
  · change moveTest 56486 = true ∧ _
    rw [target56486]
    exact ⟨move56486, price18696, caps18696⟩
  · change moveTest 56487 = true ∧ _
    rw [target56487]
    exact ⟨move56487, price18690, caps18690⟩
  · change moveTest 56488 = true ∧ _
    rw [target56488]
    exact ⟨move56488, price18700, caps18700⟩
  · change moveTest 56489 = true ∧ _
    rw [target56489]
    exact ⟨move56489, price18700, caps18700⟩
  · change moveTest 56490 = true ∧ _
    rw [target56490]
    exact ⟨move56490, price18691, caps18691⟩
  · change moveTest 56491 = true ∧ _
    rw [target56491]
    exact ⟨move56491, price18691, caps18691⟩
  · change moveTest 56492 = true ∧ _
    rw [target56492]
    exact ⟨move56492, price18697, caps18697⟩
  · change moveTest 56493 = true ∧ _
    rw [target56493]
    exact ⟨move56493, price18697, caps18697⟩
  · change moveTest 56494 = true ∧ _
    rw [target56494]
    exact ⟨move56494, price18694, caps18694⟩
  · change moveTest 56495 = true ∧ _
    rw [target56495]
    exact ⟨move56495, price18695, caps18695⟩
  · change moveTest 56496 = true ∧ _
    rw [target56496]
    exact ⟨move56496, price18693, caps18693⟩
  · change moveTest 56497 = true ∧ _
    rw [target56497]
    exact ⟨move56497, price18685, caps18685⟩
  · change moveTest 56498 = true ∧ _
    rw [target56498]
    exact ⟨move56498, price18688, caps18688⟩
  · change moveTest 56499 = true ∧ _
    rw [target56499]
    exact ⟨move56499, price18698, caps18698⟩
  · change moveTest 56500 = true ∧ _
    rw [target56500]
    exact ⟨move56500, price18686, caps18686⟩
  · change moveTest 56501 = true ∧ _
    rw [target56501]
    exact ⟨move56501, price18687, caps18687⟩
  · change moveTest 56502 = true ∧ _
    rw [target56502]
    exact ⟨move56502, price18690, caps18690⟩
  · change moveTest 56503 = true ∧ _
    rw [target56503]
    exact ⟨move56503, price18700, caps18700⟩
  · change moveTest 56504 = true ∧ _
    rw [target56504]
    exact ⟨move56504, price18700, caps18700⟩
  · change moveTest 56505 = true ∧ _
    rw [target56505]
    exact ⟨move56505, price18691, caps18691⟩
  · change moveTest 56506 = true ∧ _
    rw [target56506]
    exact ⟨move56506, price18691, caps18691⟩
  · change moveTest 56507 = true ∧ _
    rw [target56507]
    exact ⟨move56507, price18697, caps18697⟩
  · change moveTest 56508 = true ∧ _
    rw [target56508]
    exact ⟨move56508, price18697, caps18697⟩
  · change moveTest 56509 = true ∧ _
    rw [target56509]
    exact ⟨move56509, price18689, caps18689⟩
  · change moveTest 56510 = true ∧ _
    rw [target56510]
    exact ⟨move56510, price18699, caps18699⟩
  · change moveTest 56511 = true ∧ _
    rw [target56511]
    exact ⟨move56511, price18692, caps18692⟩
  · change moveTest 56512 = true ∧ _
    rw [target56512]
    exact ⟨move56512, price18696, caps18696⟩

theorem checked274Local : Checked (Archive.basis 3 274) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row274.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 274 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal274
    (row274.sound (by decide) tags274 terminal274 replay274) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index274.hits (RankThreeLowData.stars 274) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index274.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 274 localChecks id ordered f high


#print axioms checked274Local

end Levine.RankThreeLowCharts.Chart274
