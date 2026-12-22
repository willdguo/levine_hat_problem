import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0359

namespace Levine.RankThreeLowCharts.Chart359
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price21169 : RankThreeLowModel.test 21169 = true := by kernel_check_true

private theorem capChecks21169 :
    let q := RankThreeLowModel.row 21169
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21169 :
    let q := RankThreeLowModel.row 21169
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21169 x (List.mem_finRange x)

private theorem price21170 : RankThreeLowModel.test 21170 = true := by kernel_check_true

private theorem capChecks21170 :
    let q := RankThreeLowModel.row 21170
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21170 :
    let q := RankThreeLowModel.row 21170
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21170 x (List.mem_finRange x)

private theorem price21171 : RankThreeLowModel.test 21171 = true := by kernel_check_true

private theorem capChecks21171 :
    let q := RankThreeLowModel.row 21171
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21171 :
    let q := RankThreeLowModel.row 21171
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21171 x (List.mem_finRange x)

private theorem price21172 : RankThreeLowModel.test 21172 = true := by kernel_check_true

private theorem capChecks21172 :
    let q := RankThreeLowModel.row 21172
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21172 :
    let q := RankThreeLowModel.row 21172
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21172 x (List.mem_finRange x)

private theorem price21173 : RankThreeLowModel.test 21173 = true := by kernel_check_true

private theorem capChecks21173 :
    let q := RankThreeLowModel.row 21173
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21173 :
    let q := RankThreeLowModel.row 21173
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21173 x (List.mem_finRange x)

private theorem price21174 : RankThreeLowModel.test 21174 = true := by kernel_check_true

private theorem capChecks21174 :
    let q := RankThreeLowModel.row 21174
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21174 :
    let q := RankThreeLowModel.row 21174
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21174 x (List.mem_finRange x)

private theorem price21175 : RankThreeLowModel.test 21175 = true := by kernel_check_true

private theorem capChecks21175 :
    let q := RankThreeLowModel.row 21175
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21175 :
    let q := RankThreeLowModel.row 21175
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21175 x (List.mem_finRange x)

private theorem price21176 : RankThreeLowModel.test 21176 = true := by kernel_check_true

private theorem capChecks21176 :
    let q := RankThreeLowModel.row 21176
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21176 :
    let q := RankThreeLowModel.row 21176
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21176 x (List.mem_finRange x)

private theorem price21177 : RankThreeLowModel.test 21177 = true := by kernel_check_true

private theorem capChecks21177 :
    let q := RankThreeLowModel.row 21177
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21177 :
    let q := RankThreeLowModel.row 21177
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21177 x (List.mem_finRange x)

private theorem price21178 : RankThreeLowModel.test 21178 = true := by kernel_check_true

private theorem capChecks21178 :
    let q := RankThreeLowModel.row 21178
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21178 :
    let q := RankThreeLowModel.row 21178
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21178 x (List.mem_finRange x)

private theorem price21179 : RankThreeLowModel.test 21179 = true := by kernel_check_true

private theorem capChecks21179 :
    let q := RankThreeLowModel.row 21179
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21179 :
    let q := RankThreeLowModel.row 21179
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21179 x (List.mem_finRange x)

private theorem price21180 : RankThreeLowModel.test 21180 = true := by kernel_check_true

private theorem capChecks21180 :
    let q := RankThreeLowModel.row 21180
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21180 :
    let q := RankThreeLowModel.row 21180
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21180 x (List.mem_finRange x)

private theorem price21181 : RankThreeLowModel.test 21181 = true := by kernel_check_true

private theorem capChecks21181 :
    let q := RankThreeLowModel.row 21181
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21181 :
    let q := RankThreeLowModel.row 21181
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21181 x (List.mem_finRange x)

private theorem price21182 : RankThreeLowModel.test 21182 = true := by kernel_check_true

private theorem capChecks21182 :
    let q := RankThreeLowModel.row 21182
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21182 :
    let q := RankThreeLowModel.row 21182
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21182 x (List.mem_finRange x)

private theorem price21183 : RankThreeLowModel.test 21183 = true := by kernel_check_true

private theorem capChecks21183 :
    let q := RankThreeLowModel.row 21183
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21183 :
    let q := RankThreeLowModel.row 21183
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21183 x (List.mem_finRange x)

private theorem price21184 : RankThreeLowModel.test 21184 = true := by kernel_check_true

private theorem capChecks21184 :
    let q := RankThreeLowModel.row 21184
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21184 :
    let q := RankThreeLowModel.row 21184
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21184 x (List.mem_finRange x)

private theorem price21185 : RankThreeLowModel.test 21185 = true := by kernel_check_true

private theorem capChecks21185 :
    let q := RankThreeLowModel.row 21185
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21185 :
    let q := RankThreeLowModel.row 21185
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21185 x (List.mem_finRange x)
private theorem move62467 : moveTest 62467 = true := by kernel_check_true
private theorem target62467 : target (flat 62467) = 21185 := of_decide_eq_true (by kernel_check_true)
private theorem move62468 : moveTest 62468 = true := by kernel_check_true
private theorem target62468 : target (flat 62468) = 21185 := of_decide_eq_true (by kernel_check_true)
private theorem move62469 : moveTest 62469 = true := by kernel_check_true
private theorem target62469 : target (flat 62469) = 21183 := of_decide_eq_true (by kernel_check_true)
private theorem move62470 : moveTest 62470 = true := by kernel_check_true
private theorem target62470 : target (flat 62470) = 21172 := of_decide_eq_true (by kernel_check_true)
private theorem move62471 : moveTest 62471 = true := by kernel_check_true
private theorem target62471 : target (flat 62471) = 21182 := of_decide_eq_true (by kernel_check_true)
private theorem move62472 : moveTest 62472 = true := by kernel_check_true
private theorem target62472 : target (flat 62472) = 21183 := of_decide_eq_true (by kernel_check_true)
private theorem move62473 : moveTest 62473 = true := by kernel_check_true
private theorem target62473 : target (flat 62473) = 21172 := of_decide_eq_true (by kernel_check_true)
private theorem move62474 : moveTest 62474 = true := by kernel_check_true
private theorem target62474 : target (flat 62474) = 21182 := of_decide_eq_true (by kernel_check_true)
private theorem move62475 : moveTest 62475 = true := by kernel_check_true
private theorem target62475 : target (flat 62475) = 21184 := of_decide_eq_true (by kernel_check_true)
private theorem move62476 : moveTest 62476 = true := by kernel_check_true
private theorem target62476 : target (flat 62476) = 21184 := of_decide_eq_true (by kernel_check_true)
private theorem move62477 : moveTest 62477 = true := by kernel_check_true
private theorem target62477 : target (flat 62477) = 21181 := of_decide_eq_true (by kernel_check_true)
private theorem move62478 : moveTest 62478 = true := by kernel_check_true
private theorem target62478 : target (flat 62478) = 21180 := of_decide_eq_true (by kernel_check_true)
private theorem move62479 : moveTest 62479 = true := by kernel_check_true
private theorem target62479 : target (flat 62479) = 21171 := of_decide_eq_true (by kernel_check_true)
private theorem move62480 : moveTest 62480 = true := by kernel_check_true
private theorem target62480 : target (flat 62480) = 21179 := of_decide_eq_true (by kernel_check_true)
private theorem move62481 : moveTest 62481 = true := by kernel_check_true
private theorem target62481 : target (flat 62481) = 21179 := of_decide_eq_true (by kernel_check_true)
private theorem move62482 : moveTest 62482 = true := by kernel_check_true
private theorem target62482 : target (flat 62482) = 21180 := of_decide_eq_true (by kernel_check_true)
private theorem move62483 : moveTest 62483 = true := by kernel_check_true
private theorem target62483 : target (flat 62483) = 21181 := of_decide_eq_true (by kernel_check_true)
private theorem move62484 : moveTest 62484 = true := by kernel_check_true
private theorem target62484 : target (flat 62484) = 21171 := of_decide_eq_true (by kernel_check_true)
private theorem move62485 : moveTest 62485 = true := by kernel_check_true
private theorem target62485 : target (flat 62485) = 21179 := of_decide_eq_true (by kernel_check_true)
private theorem move62486 : moveTest 62486 = true := by kernel_check_true
private theorem target62486 : target (flat 62486) = 21179 := of_decide_eq_true (by kernel_check_true)
private theorem move62487 : moveTest 62487 = true := by kernel_check_true
private theorem target62487 : target (flat 62487) = 21183 := of_decide_eq_true (by kernel_check_true)
private theorem move62488 : moveTest 62488 = true := by kernel_check_true
private theorem target62488 : target (flat 62488) = 21183 := of_decide_eq_true (by kernel_check_true)
private theorem move62489 : moveTest 62489 = true := by kernel_check_true
private theorem target62489 : target (flat 62489) = 21185 := of_decide_eq_true (by kernel_check_true)
private theorem move62490 : moveTest 62490 = true := by kernel_check_true
private theorem target62490 : target (flat 62490) = 21172 := of_decide_eq_true (by kernel_check_true)
private theorem move62491 : moveTest 62491 = true := by kernel_check_true
private theorem target62491 : target (flat 62491) = 21184 := of_decide_eq_true (by kernel_check_true)
private theorem move62492 : moveTest 62492 = true := by kernel_check_true
private theorem target62492 : target (flat 62492) = 21185 := of_decide_eq_true (by kernel_check_true)
private theorem move62493 : moveTest 62493 = true := by kernel_check_true
private theorem target62493 : target (flat 62493) = 21172 := of_decide_eq_true (by kernel_check_true)
private theorem move62494 : moveTest 62494 = true := by kernel_check_true
private theorem target62494 : target (flat 62494) = 21184 := of_decide_eq_true (by kernel_check_true)
private theorem move62495 : moveTest 62495 = true := by kernel_check_true
private theorem target62495 : target (flat 62495) = 21182 := of_decide_eq_true (by kernel_check_true)
private theorem move62496 : moveTest 62496 = true := by kernel_check_true
private theorem target62496 : target (flat 62496) = 21182 := of_decide_eq_true (by kernel_check_true)
private theorem move62497 : moveTest 62497 = true := by kernel_check_true
private theorem target62497 : target (flat 62497) = 21178 := of_decide_eq_true (by kernel_check_true)
private theorem move62498 : moveTest 62498 = true := by kernel_check_true
private theorem target62498 : target (flat 62498) = 21178 := of_decide_eq_true (by kernel_check_true)
private theorem move62499 : moveTest 62499 = true := by kernel_check_true
private theorem target62499 : target (flat 62499) = 21176 := of_decide_eq_true (by kernel_check_true)
private theorem move62500 : moveTest 62500 = true := by kernel_check_true
private theorem target62500 : target (flat 62500) = 21170 := of_decide_eq_true (by kernel_check_true)
private theorem move62501 : moveTest 62501 = true := by kernel_check_true
private theorem target62501 : target (flat 62501) = 21175 := of_decide_eq_true (by kernel_check_true)
private theorem move62502 : moveTest 62502 = true := by kernel_check_true
private theorem target62502 : target (flat 62502) = 21176 := of_decide_eq_true (by kernel_check_true)
private theorem move62503 : moveTest 62503 = true := by kernel_check_true
private theorem target62503 : target (flat 62503) = 21170 := of_decide_eq_true (by kernel_check_true)
private theorem move62504 : moveTest 62504 = true := by kernel_check_true
private theorem target62504 : target (flat 62504) = 21175 := of_decide_eq_true (by kernel_check_true)
private theorem move62505 : moveTest 62505 = true := by kernel_check_true
private theorem target62505 : target (flat 62505) = 21177 := of_decide_eq_true (by kernel_check_true)
private theorem move62506 : moveTest 62506 = true := by kernel_check_true
private theorem target62506 : target (flat 62506) = 21177 := of_decide_eq_true (by kernel_check_true)
private theorem move62507 : moveTest 62507 = true := by kernel_check_true
private theorem target62507 : target (flat 62507) = 21174 := of_decide_eq_true (by kernel_check_true)
private theorem move62508 : moveTest 62508 = true := by kernel_check_true
private theorem target62508 : target (flat 62508) = 21169 := of_decide_eq_true (by kernel_check_true)
private theorem move62509 : moveTest 62509 = true := by kernel_check_true
private theorem target62509 : target (flat 62509) = 21173 := of_decide_eq_true (by kernel_check_true)
private theorem move62510 : moveTest 62510 = true := by kernel_check_true
private theorem target62510 : target (flat 62510) = 21173 := of_decide_eq_true (by kernel_check_true)
private theorem move62511 : moveTest 62511 = true := by kernel_check_true
private theorem target62511 : target (flat 62511) = 21174 := of_decide_eq_true (by kernel_check_true)
private theorem move62512 : moveTest 62512 = true := by kernel_check_true
private theorem target62512 : target (flat 62512) = 21169 := of_decide_eq_true (by kernel_check_true)
private theorem move62513 : moveTest 62513 = true := by kernel_check_true
private theorem target62513 : target (flat 62513) = 21173 := of_decide_eq_true (by kernel_check_true)
private theorem move62514 : moveTest 62514 = true := by kernel_check_true
private theorem target62514 : target (flat 62514) = 21173 := of_decide_eq_true (by kernel_check_true)
private theorem move62515 : moveTest 62515 = true := by kernel_check_true
private theorem target62515 : target (flat 62515) = 21176 := of_decide_eq_true (by kernel_check_true)
private theorem move62516 : moveTest 62516 = true := by kernel_check_true
private theorem target62516 : target (flat 62516) = 21176 := of_decide_eq_true (by kernel_check_true)
private theorem move62517 : moveTest 62517 = true := by kernel_check_true
private theorem target62517 : target (flat 62517) = 21178 := of_decide_eq_true (by kernel_check_true)
private theorem move62518 : moveTest 62518 = true := by kernel_check_true
private theorem target62518 : target (flat 62518) = 21170 := of_decide_eq_true (by kernel_check_true)
private theorem move62519 : moveTest 62519 = true := by kernel_check_true
private theorem target62519 : target (flat 62519) = 21177 := of_decide_eq_true (by kernel_check_true)
private theorem move62520 : moveTest 62520 = true := by kernel_check_true
private theorem target62520 : target (flat 62520) = 21178 := of_decide_eq_true (by kernel_check_true)
private theorem move62521 : moveTest 62521 = true := by kernel_check_true
private theorem target62521 : target (flat 62521) = 21170 := of_decide_eq_true (by kernel_check_true)
private theorem move62522 : moveTest 62522 = true := by kernel_check_true
private theorem target62522 : target (flat 62522) = 21177 := of_decide_eq_true (by kernel_check_true)
private theorem move62523 : moveTest 62523 = true := by kernel_check_true
private theorem target62523 : target (flat 62523) = 21175 := of_decide_eq_true (by kernel_check_true)
private theorem move62524 : moveTest 62524 = true := by kernel_check_true
private theorem target62524 : target (flat 62524) = 21175 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 359 0 = 62467 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 359 = 62525 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 359 id < 116067)
    (h : address 359 id < RankThreeLowData.upper 359) :
    moveTest (address 359 id) = true ∧
    let t := target (flat (address 359 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 359 id = address 359 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 ∨ id = 54 ∨ id = 55 ∨ id = 56 ∨ id = 57 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 62467 = true ∧ _
    rw [target62467]
    exact ⟨move62467, price21185, caps21185⟩
  · change moveTest 62468 = true ∧ _
    rw [target62468]
    exact ⟨move62468, price21185, caps21185⟩
  · change moveTest 62469 = true ∧ _
    rw [target62469]
    exact ⟨move62469, price21183, caps21183⟩
  · change moveTest 62470 = true ∧ _
    rw [target62470]
    exact ⟨move62470, price21172, caps21172⟩
  · change moveTest 62471 = true ∧ _
    rw [target62471]
    exact ⟨move62471, price21182, caps21182⟩
  · change moveTest 62472 = true ∧ _
    rw [target62472]
    exact ⟨move62472, price21183, caps21183⟩
  · change moveTest 62473 = true ∧ _
    rw [target62473]
    exact ⟨move62473, price21172, caps21172⟩
  · change moveTest 62474 = true ∧ _
    rw [target62474]
    exact ⟨move62474, price21182, caps21182⟩
  · change moveTest 62475 = true ∧ _
    rw [target62475]
    exact ⟨move62475, price21184, caps21184⟩
  · change moveTest 62476 = true ∧ _
    rw [target62476]
    exact ⟨move62476, price21184, caps21184⟩
  · change moveTest 62477 = true ∧ _
    rw [target62477]
    exact ⟨move62477, price21181, caps21181⟩
  · change moveTest 62478 = true ∧ _
    rw [target62478]
    exact ⟨move62478, price21180, caps21180⟩
  · change moveTest 62479 = true ∧ _
    rw [target62479]
    exact ⟨move62479, price21171, caps21171⟩
  · change moveTest 62480 = true ∧ _
    rw [target62480]
    exact ⟨move62480, price21179, caps21179⟩
  · change moveTest 62481 = true ∧ _
    rw [target62481]
    exact ⟨move62481, price21179, caps21179⟩
  · change moveTest 62482 = true ∧ _
    rw [target62482]
    exact ⟨move62482, price21180, caps21180⟩
  · change moveTest 62483 = true ∧ _
    rw [target62483]
    exact ⟨move62483, price21181, caps21181⟩
  · change moveTest 62484 = true ∧ _
    rw [target62484]
    exact ⟨move62484, price21171, caps21171⟩
  · change moveTest 62485 = true ∧ _
    rw [target62485]
    exact ⟨move62485, price21179, caps21179⟩
  · change moveTest 62486 = true ∧ _
    rw [target62486]
    exact ⟨move62486, price21179, caps21179⟩
  · change moveTest 62487 = true ∧ _
    rw [target62487]
    exact ⟨move62487, price21183, caps21183⟩
  · change moveTest 62488 = true ∧ _
    rw [target62488]
    exact ⟨move62488, price21183, caps21183⟩
  · change moveTest 62489 = true ∧ _
    rw [target62489]
    exact ⟨move62489, price21185, caps21185⟩
  · change moveTest 62490 = true ∧ _
    rw [target62490]
    exact ⟨move62490, price21172, caps21172⟩
  · change moveTest 62491 = true ∧ _
    rw [target62491]
    exact ⟨move62491, price21184, caps21184⟩
  · change moveTest 62492 = true ∧ _
    rw [target62492]
    exact ⟨move62492, price21185, caps21185⟩
  · change moveTest 62493 = true ∧ _
    rw [target62493]
    exact ⟨move62493, price21172, caps21172⟩
  · change moveTest 62494 = true ∧ _
    rw [target62494]
    exact ⟨move62494, price21184, caps21184⟩
  · change moveTest 62495 = true ∧ _
    rw [target62495]
    exact ⟨move62495, price21182, caps21182⟩
  · change moveTest 62496 = true ∧ _
    rw [target62496]
    exact ⟨move62496, price21182, caps21182⟩
  · change moveTest 62497 = true ∧ _
    rw [target62497]
    exact ⟨move62497, price21178, caps21178⟩
  · change moveTest 62498 = true ∧ _
    rw [target62498]
    exact ⟨move62498, price21178, caps21178⟩
  · change moveTest 62499 = true ∧ _
    rw [target62499]
    exact ⟨move62499, price21176, caps21176⟩
  · change moveTest 62500 = true ∧ _
    rw [target62500]
    exact ⟨move62500, price21170, caps21170⟩
  · change moveTest 62501 = true ∧ _
    rw [target62501]
    exact ⟨move62501, price21175, caps21175⟩
  · change moveTest 62502 = true ∧ _
    rw [target62502]
    exact ⟨move62502, price21176, caps21176⟩
  · change moveTest 62503 = true ∧ _
    rw [target62503]
    exact ⟨move62503, price21170, caps21170⟩
  · change moveTest 62504 = true ∧ _
    rw [target62504]
    exact ⟨move62504, price21175, caps21175⟩
  · change moveTest 62505 = true ∧ _
    rw [target62505]
    exact ⟨move62505, price21177, caps21177⟩
  · change moveTest 62506 = true ∧ _
    rw [target62506]
    exact ⟨move62506, price21177, caps21177⟩
  · change moveTest 62507 = true ∧ _
    rw [target62507]
    exact ⟨move62507, price21174, caps21174⟩
  · change moveTest 62508 = true ∧ _
    rw [target62508]
    exact ⟨move62508, price21169, caps21169⟩
  · change moveTest 62509 = true ∧ _
    rw [target62509]
    exact ⟨move62509, price21173, caps21173⟩
  · change moveTest 62510 = true ∧ _
    rw [target62510]
    exact ⟨move62510, price21173, caps21173⟩
  · change moveTest 62511 = true ∧ _
    rw [target62511]
    exact ⟨move62511, price21174, caps21174⟩
  · change moveTest 62512 = true ∧ _
    rw [target62512]
    exact ⟨move62512, price21169, caps21169⟩
  · change moveTest 62513 = true ∧ _
    rw [target62513]
    exact ⟨move62513, price21173, caps21173⟩
  · change moveTest 62514 = true ∧ _
    rw [target62514]
    exact ⟨move62514, price21173, caps21173⟩
  · change moveTest 62515 = true ∧ _
    rw [target62515]
    exact ⟨move62515, price21176, caps21176⟩
  · change moveTest 62516 = true ∧ _
    rw [target62516]
    exact ⟨move62516, price21176, caps21176⟩
  · change moveTest 62517 = true ∧ _
    rw [target62517]
    exact ⟨move62517, price21178, caps21178⟩
  · change moveTest 62518 = true ∧ _
    rw [target62518]
    exact ⟨move62518, price21170, caps21170⟩
  · change moveTest 62519 = true ∧ _
    rw [target62519]
    exact ⟨move62519, price21177, caps21177⟩
  · change moveTest 62520 = true ∧ _
    rw [target62520]
    exact ⟨move62520, price21178, caps21178⟩
  · change moveTest 62521 = true ∧ _
    rw [target62521]
    exact ⟨move62521, price21170, caps21170⟩
  · change moveTest 62522 = true ∧ _
    rw [target62522]
    exact ⟨move62522, price21177, caps21177⟩
  · change moveTest 62523 = true ∧ _
    rw [target62523]
    exact ⟨move62523, price21175, caps21175⟩
  · change moveTest 62524 = true ∧ _
    rw [target62524]
    exact ⟨move62524, price21175, caps21175⟩

theorem checked359Local : Checked (Archive.basis 3 359) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row359.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 359 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal359
    (row359.sound (by decide) tags359 terminal359 replay359) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index359.hits (RankThreeLowData.stars 359) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index359.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 359 localChecks id ordered f high


#print axioms checked359Local

end Levine.RankThreeLowCharts.Chart359
