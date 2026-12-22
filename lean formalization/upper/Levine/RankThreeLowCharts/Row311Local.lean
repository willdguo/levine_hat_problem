import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0311

namespace Levine.RankThreeLowCharts.Chart311
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price20448 : RankThreeLowModel.test 20448 = true := by kernel_check_true

private theorem capChecks20448 :
    let q := RankThreeLowModel.row 20448
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20448 :
    let q := RankThreeLowModel.row 20448
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20448 x (List.mem_finRange x)

private theorem price20449 : RankThreeLowModel.test 20449 = true := by kernel_check_true

private theorem capChecks20449 :
    let q := RankThreeLowModel.row 20449
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20449 :
    let q := RankThreeLowModel.row 20449
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20449 x (List.mem_finRange x)

private theorem price20450 : RankThreeLowModel.test 20450 = true := by kernel_check_true

private theorem capChecks20450 :
    let q := RankThreeLowModel.row 20450
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20450 :
    let q := RankThreeLowModel.row 20450
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20450 x (List.mem_finRange x)

private theorem price20451 : RankThreeLowModel.test 20451 = true := by kernel_check_true

private theorem capChecks20451 :
    let q := RankThreeLowModel.row 20451
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20451 :
    let q := RankThreeLowModel.row 20451
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20451 x (List.mem_finRange x)

private theorem price20452 : RankThreeLowModel.test 20452 = true := by kernel_check_true

private theorem capChecks20452 :
    let q := RankThreeLowModel.row 20452
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20452 :
    let q := RankThreeLowModel.row 20452
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20452 x (List.mem_finRange x)

private theorem price20453 : RankThreeLowModel.test 20453 = true := by kernel_check_true

private theorem capChecks20453 :
    let q := RankThreeLowModel.row 20453
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20453 :
    let q := RankThreeLowModel.row 20453
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20453 x (List.mem_finRange x)

private theorem price20454 : RankThreeLowModel.test 20454 = true := by kernel_check_true

private theorem capChecks20454 :
    let q := RankThreeLowModel.row 20454
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20454 :
    let q := RankThreeLowModel.row 20454
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20454 x (List.mem_finRange x)

private theorem price20455 : RankThreeLowModel.test 20455 = true := by kernel_check_true

private theorem capChecks20455 :
    let q := RankThreeLowModel.row 20455
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20455 :
    let q := RankThreeLowModel.row 20455
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20455 x (List.mem_finRange x)

private theorem price20456 : RankThreeLowModel.test 20456 = true := by kernel_check_true

private theorem capChecks20456 :
    let q := RankThreeLowModel.row 20456
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20456 :
    let q := RankThreeLowModel.row 20456
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20456 x (List.mem_finRange x)

private theorem price20457 : RankThreeLowModel.test 20457 = true := by kernel_check_true

private theorem capChecks20457 :
    let q := RankThreeLowModel.row 20457
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20457 :
    let q := RankThreeLowModel.row 20457
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20457 x (List.mem_finRange x)

private theorem price20458 : RankThreeLowModel.test 20458 = true := by kernel_check_true

private theorem capChecks20458 :
    let q := RankThreeLowModel.row 20458
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20458 :
    let q := RankThreeLowModel.row 20458
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20458 x (List.mem_finRange x)

private theorem price20459 : RankThreeLowModel.test 20459 = true := by kernel_check_true

private theorem capChecks20459 :
    let q := RankThreeLowModel.row 20459
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20459 :
    let q := RankThreeLowModel.row 20459
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20459 x (List.mem_finRange x)

private theorem price20460 : RankThreeLowModel.test 20460 = true := by kernel_check_true

private theorem capChecks20460 :
    let q := RankThreeLowModel.row 20460
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20460 :
    let q := RankThreeLowModel.row 20460
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20460 x (List.mem_finRange x)

private theorem price20461 : RankThreeLowModel.test 20461 = true := by kernel_check_true

private theorem capChecks20461 :
    let q := RankThreeLowModel.row 20461
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20461 :
    let q := RankThreeLowModel.row 20461
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20461 x (List.mem_finRange x)

private theorem price20462 : RankThreeLowModel.test 20462 = true := by kernel_check_true

private theorem capChecks20462 :
    let q := RankThreeLowModel.row 20462
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20462 :
    let q := RankThreeLowModel.row 20462
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20462 x (List.mem_finRange x)

private theorem price20463 : RankThreeLowModel.test 20463 = true := by kernel_check_true

private theorem capChecks20463 :
    let q := RankThreeLowModel.row 20463
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20463 :
    let q := RankThreeLowModel.row 20463
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20463 x (List.mem_finRange x)

private theorem price20464 : RankThreeLowModel.test 20464 = true := by kernel_check_true

private theorem capChecks20464 :
    let q := RankThreeLowModel.row 20464
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps20464 :
    let q := RankThreeLowModel.row 20464
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks20464 x (List.mem_finRange x)
private theorem move61427 : moveTest 61427 = true := by kernel_check_true
private theorem target61427 : target (flat 61427) = 20449 := of_decide_eq_true (by kernel_check_true)
private theorem move61428 : moveTest 61428 = true := by kernel_check_true
private theorem target61428 : target (flat 61428) = 20448 := of_decide_eq_true (by kernel_check_true)
private theorem move61429 : moveTest 61429 = true := by kernel_check_true
private theorem target61429 : target (flat 61429) = 20448 := of_decide_eq_true (by kernel_check_true)
private theorem move61430 : moveTest 61430 = true := by kernel_check_true
private theorem target61430 : target (flat 61430) = 20449 := of_decide_eq_true (by kernel_check_true)
private theorem move61431 : moveTest 61431 = true := by kernel_check_true
private theorem target61431 : target (flat 61431) = 20453 := of_decide_eq_true (by kernel_check_true)
private theorem move61432 : moveTest 61432 = true := by kernel_check_true
private theorem target61432 : target (flat 61432) = 20452 := of_decide_eq_true (by kernel_check_true)
private theorem move61433 : moveTest 61433 = true := by kernel_check_true
private theorem target61433 : target (flat 61433) = 20452 := of_decide_eq_true (by kernel_check_true)
private theorem move61434 : moveTest 61434 = true := by kernel_check_true
private theorem target61434 : target (flat 61434) = 20453 := of_decide_eq_true (by kernel_check_true)
private theorem move61435 : moveTest 61435 = true := by kernel_check_true
private theorem target61435 : target (flat 61435) = 20451 := of_decide_eq_true (by kernel_check_true)
private theorem move61436 : moveTest 61436 = true := by kernel_check_true
private theorem target61436 : target (flat 61436) = 20450 := of_decide_eq_true (by kernel_check_true)
private theorem move61437 : moveTest 61437 = true := by kernel_check_true
private theorem target61437 : target (flat 61437) = 20450 := of_decide_eq_true (by kernel_check_true)
private theorem move61438 : moveTest 61438 = true := by kernel_check_true
private theorem target61438 : target (flat 61438) = 20451 := of_decide_eq_true (by kernel_check_true)
private theorem move61439 : moveTest 61439 = true := by kernel_check_true
private theorem target61439 : target (flat 61439) = 20453 := of_decide_eq_true (by kernel_check_true)
private theorem move61440 : moveTest 61440 = true := by kernel_check_true
private theorem target61440 : target (flat 61440) = 20452 := of_decide_eq_true (by kernel_check_true)
private theorem move61441 : moveTest 61441 = true := by kernel_check_true
private theorem target61441 : target (flat 61441) = 20452 := of_decide_eq_true (by kernel_check_true)
private theorem move61442 : moveTest 61442 = true := by kernel_check_true
private theorem target61442 : target (flat 61442) = 20453 := of_decide_eq_true (by kernel_check_true)
private theorem move61443 : moveTest 61443 = true := by kernel_check_true
private theorem target61443 : target (flat 61443) = 20451 := of_decide_eq_true (by kernel_check_true)
private theorem move61444 : moveTest 61444 = true := by kernel_check_true
private theorem target61444 : target (flat 61444) = 20450 := of_decide_eq_true (by kernel_check_true)
private theorem move61445 : moveTest 61445 = true := by kernel_check_true
private theorem target61445 : target (flat 61445) = 20450 := of_decide_eq_true (by kernel_check_true)
private theorem move61446 : moveTest 61446 = true := by kernel_check_true
private theorem target61446 : target (flat 61446) = 20451 := of_decide_eq_true (by kernel_check_true)
private theorem move61447 : moveTest 61447 = true := by kernel_check_true
private theorem target61447 : target (flat 61447) = 20455 := of_decide_eq_true (by kernel_check_true)
private theorem move61448 : moveTest 61448 = true := by kernel_check_true
private theorem target61448 : target (flat 61448) = 20454 := of_decide_eq_true (by kernel_check_true)
private theorem move61449 : moveTest 61449 = true := by kernel_check_true
private theorem target61449 : target (flat 61449) = 20454 := of_decide_eq_true (by kernel_check_true)
private theorem move61450 : moveTest 61450 = true := by kernel_check_true
private theorem target61450 : target (flat 61450) = 20455 := of_decide_eq_true (by kernel_check_true)
private theorem move61451 : moveTest 61451 = true := by kernel_check_true
private theorem target61451 : target (flat 61451) = 20463 := of_decide_eq_true (by kernel_check_true)
private theorem move61452 : moveTest 61452 = true := by kernel_check_true
private theorem target61452 : target (flat 61452) = 20460 := of_decide_eq_true (by kernel_check_true)
private theorem move61453 : moveTest 61453 = true := by kernel_check_true
private theorem target61453 : target (flat 61453) = 20456 := of_decide_eq_true (by kernel_check_true)
private theorem move61454 : moveTest 61454 = true := by kernel_check_true
private theorem target61454 : target (flat 61454) = 20459 := of_decide_eq_true (by kernel_check_true)
private theorem move61455 : moveTest 61455 = true := by kernel_check_true
private theorem target61455 : target (flat 61455) = 20464 := of_decide_eq_true (by kernel_check_true)
private theorem move61456 : moveTest 61456 = true := by kernel_check_true
private theorem target61456 : target (flat 61456) = 20461 := of_decide_eq_true (by kernel_check_true)
private theorem move61457 : moveTest 61457 = true := by kernel_check_true
private theorem target61457 : target (flat 61457) = 20462 := of_decide_eq_true (by kernel_check_true)
private theorem move61458 : moveTest 61458 = true := by kernel_check_true
private theorem target61458 : target (flat 61458) = 20464 := of_decide_eq_true (by kernel_check_true)
private theorem move61459 : moveTest 61459 = true := by kernel_check_true
private theorem target61459 : target (flat 61459) = 20462 := of_decide_eq_true (by kernel_check_true)
private theorem move61460 : moveTest 61460 = true := by kernel_check_true
private theorem target61460 : target (flat 61460) = 20461 := of_decide_eq_true (by kernel_check_true)
private theorem move61461 : moveTest 61461 = true := by kernel_check_true
private theorem target61461 : target (flat 61461) = 20457 := of_decide_eq_true (by kernel_check_true)
private theorem move61462 : moveTest 61462 = true := by kernel_check_true
private theorem target61462 : target (flat 61462) = 20458 := of_decide_eq_true (by kernel_check_true)
private theorem move61463 : moveTest 61463 = true := by kernel_check_true
private theorem target61463 : target (flat 61463) = 20458 := of_decide_eq_true (by kernel_check_true)
private theorem move61464 : moveTest 61464 = true := by kernel_check_true
private theorem target61464 : target (flat 61464) = 20457 := of_decide_eq_true (by kernel_check_true)
private theorem move61465 : moveTest 61465 = true := by kernel_check_true
private theorem target61465 : target (flat 61465) = 20464 := of_decide_eq_true (by kernel_check_true)
private theorem move61466 : moveTest 61466 = true := by kernel_check_true
private theorem target61466 : target (flat 61466) = 20461 := of_decide_eq_true (by kernel_check_true)
private theorem move61467 : moveTest 61467 = true := by kernel_check_true
private theorem target61467 : target (flat 61467) = 20462 := of_decide_eq_true (by kernel_check_true)
private theorem move61468 : moveTest 61468 = true := by kernel_check_true
private theorem target61468 : target (flat 61468) = 20464 := of_decide_eq_true (by kernel_check_true)
private theorem move61469 : moveTest 61469 = true := by kernel_check_true
private theorem target61469 : target (flat 61469) = 20462 := of_decide_eq_true (by kernel_check_true)
private theorem move61470 : moveTest 61470 = true := by kernel_check_true
private theorem target61470 : target (flat 61470) = 20461 := of_decide_eq_true (by kernel_check_true)
private theorem move61471 : moveTest 61471 = true := by kernel_check_true
private theorem target61471 : target (flat 61471) = 20457 := of_decide_eq_true (by kernel_check_true)
private theorem move61472 : moveTest 61472 = true := by kernel_check_true
private theorem target61472 : target (flat 61472) = 20458 := of_decide_eq_true (by kernel_check_true)
private theorem move61473 : moveTest 61473 = true := by kernel_check_true
private theorem target61473 : target (flat 61473) = 20458 := of_decide_eq_true (by kernel_check_true)
private theorem move61474 : moveTest 61474 = true := by kernel_check_true
private theorem target61474 : target (flat 61474) = 20457 := of_decide_eq_true (by kernel_check_true)
private theorem move61475 : moveTest 61475 = true := by kernel_check_true
private theorem target61475 : target (flat 61475) = 20463 := of_decide_eq_true (by kernel_check_true)
private theorem move61476 : moveTest 61476 = true := by kernel_check_true
private theorem target61476 : target (flat 61476) = 20460 := of_decide_eq_true (by kernel_check_true)
private theorem move61477 : moveTest 61477 = true := by kernel_check_true
private theorem target61477 : target (flat 61477) = 20459 := of_decide_eq_true (by kernel_check_true)
private theorem move61478 : moveTest 61478 = true := by kernel_check_true
private theorem target61478 : target (flat 61478) = 20456 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 311 0 = 61427 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 311 = 61479 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 311 id < 116067)
    (h : address 311 id < RankThreeLowData.upper 311) :
    moveTest (address 311 id) = true ∧
    let t := target (flat (address 311 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 311 id = address 311 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 61427 = true ∧ _
    rw [target61427]
    exact ⟨move61427, price20449, caps20449⟩
  · change moveTest 61428 = true ∧ _
    rw [target61428]
    exact ⟨move61428, price20448, caps20448⟩
  · change moveTest 61429 = true ∧ _
    rw [target61429]
    exact ⟨move61429, price20448, caps20448⟩
  · change moveTest 61430 = true ∧ _
    rw [target61430]
    exact ⟨move61430, price20449, caps20449⟩
  · change moveTest 61431 = true ∧ _
    rw [target61431]
    exact ⟨move61431, price20453, caps20453⟩
  · change moveTest 61432 = true ∧ _
    rw [target61432]
    exact ⟨move61432, price20452, caps20452⟩
  · change moveTest 61433 = true ∧ _
    rw [target61433]
    exact ⟨move61433, price20452, caps20452⟩
  · change moveTest 61434 = true ∧ _
    rw [target61434]
    exact ⟨move61434, price20453, caps20453⟩
  · change moveTest 61435 = true ∧ _
    rw [target61435]
    exact ⟨move61435, price20451, caps20451⟩
  · change moveTest 61436 = true ∧ _
    rw [target61436]
    exact ⟨move61436, price20450, caps20450⟩
  · change moveTest 61437 = true ∧ _
    rw [target61437]
    exact ⟨move61437, price20450, caps20450⟩
  · change moveTest 61438 = true ∧ _
    rw [target61438]
    exact ⟨move61438, price20451, caps20451⟩
  · change moveTest 61439 = true ∧ _
    rw [target61439]
    exact ⟨move61439, price20453, caps20453⟩
  · change moveTest 61440 = true ∧ _
    rw [target61440]
    exact ⟨move61440, price20452, caps20452⟩
  · change moveTest 61441 = true ∧ _
    rw [target61441]
    exact ⟨move61441, price20452, caps20452⟩
  · change moveTest 61442 = true ∧ _
    rw [target61442]
    exact ⟨move61442, price20453, caps20453⟩
  · change moveTest 61443 = true ∧ _
    rw [target61443]
    exact ⟨move61443, price20451, caps20451⟩
  · change moveTest 61444 = true ∧ _
    rw [target61444]
    exact ⟨move61444, price20450, caps20450⟩
  · change moveTest 61445 = true ∧ _
    rw [target61445]
    exact ⟨move61445, price20450, caps20450⟩
  · change moveTest 61446 = true ∧ _
    rw [target61446]
    exact ⟨move61446, price20451, caps20451⟩
  · change moveTest 61447 = true ∧ _
    rw [target61447]
    exact ⟨move61447, price20455, caps20455⟩
  · change moveTest 61448 = true ∧ _
    rw [target61448]
    exact ⟨move61448, price20454, caps20454⟩
  · change moveTest 61449 = true ∧ _
    rw [target61449]
    exact ⟨move61449, price20454, caps20454⟩
  · change moveTest 61450 = true ∧ _
    rw [target61450]
    exact ⟨move61450, price20455, caps20455⟩
  · change moveTest 61451 = true ∧ _
    rw [target61451]
    exact ⟨move61451, price20463, caps20463⟩
  · change moveTest 61452 = true ∧ _
    rw [target61452]
    exact ⟨move61452, price20460, caps20460⟩
  · change moveTest 61453 = true ∧ _
    rw [target61453]
    exact ⟨move61453, price20456, caps20456⟩
  · change moveTest 61454 = true ∧ _
    rw [target61454]
    exact ⟨move61454, price20459, caps20459⟩
  · change moveTest 61455 = true ∧ _
    rw [target61455]
    exact ⟨move61455, price20464, caps20464⟩
  · change moveTest 61456 = true ∧ _
    rw [target61456]
    exact ⟨move61456, price20461, caps20461⟩
  · change moveTest 61457 = true ∧ _
    rw [target61457]
    exact ⟨move61457, price20462, caps20462⟩
  · change moveTest 61458 = true ∧ _
    rw [target61458]
    exact ⟨move61458, price20464, caps20464⟩
  · change moveTest 61459 = true ∧ _
    rw [target61459]
    exact ⟨move61459, price20462, caps20462⟩
  · change moveTest 61460 = true ∧ _
    rw [target61460]
    exact ⟨move61460, price20461, caps20461⟩
  · change moveTest 61461 = true ∧ _
    rw [target61461]
    exact ⟨move61461, price20457, caps20457⟩
  · change moveTest 61462 = true ∧ _
    rw [target61462]
    exact ⟨move61462, price20458, caps20458⟩
  · change moveTest 61463 = true ∧ _
    rw [target61463]
    exact ⟨move61463, price20458, caps20458⟩
  · change moveTest 61464 = true ∧ _
    rw [target61464]
    exact ⟨move61464, price20457, caps20457⟩
  · change moveTest 61465 = true ∧ _
    rw [target61465]
    exact ⟨move61465, price20464, caps20464⟩
  · change moveTest 61466 = true ∧ _
    rw [target61466]
    exact ⟨move61466, price20461, caps20461⟩
  · change moveTest 61467 = true ∧ _
    rw [target61467]
    exact ⟨move61467, price20462, caps20462⟩
  · change moveTest 61468 = true ∧ _
    rw [target61468]
    exact ⟨move61468, price20464, caps20464⟩
  · change moveTest 61469 = true ∧ _
    rw [target61469]
    exact ⟨move61469, price20462, caps20462⟩
  · change moveTest 61470 = true ∧ _
    rw [target61470]
    exact ⟨move61470, price20461, caps20461⟩
  · change moveTest 61471 = true ∧ _
    rw [target61471]
    exact ⟨move61471, price20457, caps20457⟩
  · change moveTest 61472 = true ∧ _
    rw [target61472]
    exact ⟨move61472, price20458, caps20458⟩
  · change moveTest 61473 = true ∧ _
    rw [target61473]
    exact ⟨move61473, price20458, caps20458⟩
  · change moveTest 61474 = true ∧ _
    rw [target61474]
    exact ⟨move61474, price20457, caps20457⟩
  · change moveTest 61475 = true ∧ _
    rw [target61475]
    exact ⟨move61475, price20463, caps20463⟩
  · change moveTest 61476 = true ∧ _
    rw [target61476]
    exact ⟨move61476, price20460, caps20460⟩
  · change moveTest 61477 = true ∧ _
    rw [target61477]
    exact ⟨move61477, price20459, caps20459⟩
  · change moveTest 61478 = true ∧ _
    rw [target61478]
    exact ⟨move61478, price20456, caps20456⟩

theorem checked311Local : Checked (Archive.basis 3 311) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row311.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 311 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal311
    (row311.sound (by decide) tags311 terminal311 replay311) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index311.hits (RankThreeLowData.stars 311) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index311.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 311 localChecks id ordered f high


#print axioms checked311Local

end Levine.RankThreeLowCharts.Chart311
