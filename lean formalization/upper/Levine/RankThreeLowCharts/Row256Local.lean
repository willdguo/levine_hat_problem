import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0256

namespace Levine.RankThreeLowCharts.Chart256
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price17564 : RankThreeLowModel.test 17564 = true := by kernel_check_true

private theorem capChecks17564 :
    let q := RankThreeLowModel.row 17564
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17564 :
    let q := RankThreeLowModel.row 17564
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17564 x (List.mem_finRange x)

private theorem price17565 : RankThreeLowModel.test 17565 = true := by kernel_check_true

private theorem capChecks17565 :
    let q := RankThreeLowModel.row 17565
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17565 :
    let q := RankThreeLowModel.row 17565
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17565 x (List.mem_finRange x)

private theorem price17566 : RankThreeLowModel.test 17566 = true := by kernel_check_true

private theorem capChecks17566 :
    let q := RankThreeLowModel.row 17566
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17566 :
    let q := RankThreeLowModel.row 17566
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17566 x (List.mem_finRange x)

private theorem price17567 : RankThreeLowModel.test 17567 = true := by kernel_check_true

private theorem capChecks17567 :
    let q := RankThreeLowModel.row 17567
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17567 :
    let q := RankThreeLowModel.row 17567
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17567 x (List.mem_finRange x)

private theorem price17568 : RankThreeLowModel.test 17568 = true := by kernel_check_true

private theorem capChecks17568 :
    let q := RankThreeLowModel.row 17568
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17568 :
    let q := RankThreeLowModel.row 17568
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17568 x (List.mem_finRange x)

private theorem price17569 : RankThreeLowModel.test 17569 = true := by kernel_check_true

private theorem capChecks17569 :
    let q := RankThreeLowModel.row 17569
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17569 :
    let q := RankThreeLowModel.row 17569
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17569 x (List.mem_finRange x)

private theorem price17570 : RankThreeLowModel.test 17570 = true := by kernel_check_true

private theorem capChecks17570 :
    let q := RankThreeLowModel.row 17570
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17570 :
    let q := RankThreeLowModel.row 17570
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17570 x (List.mem_finRange x)

private theorem price17571 : RankThreeLowModel.test 17571 = true := by kernel_check_true

private theorem capChecks17571 :
    let q := RankThreeLowModel.row 17571
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17571 :
    let q := RankThreeLowModel.row 17571
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17571 x (List.mem_finRange x)

private theorem price17572 : RankThreeLowModel.test 17572 = true := by kernel_check_true

private theorem capChecks17572 :
    let q := RankThreeLowModel.row 17572
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17572 :
    let q := RankThreeLowModel.row 17572
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17572 x (List.mem_finRange x)

private theorem price17573 : RankThreeLowModel.test 17573 = true := by kernel_check_true

private theorem capChecks17573 :
    let q := RankThreeLowModel.row 17573
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17573 :
    let q := RankThreeLowModel.row 17573
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17573 x (List.mem_finRange x)

private theorem price17574 : RankThreeLowModel.test 17574 = true := by kernel_check_true

private theorem capChecks17574 :
    let q := RankThreeLowModel.row 17574
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17574 :
    let q := RankThreeLowModel.row 17574
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17574 x (List.mem_finRange x)

private theorem price17575 : RankThreeLowModel.test 17575 = true := by kernel_check_true

private theorem capChecks17575 :
    let q := RankThreeLowModel.row 17575
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17575 :
    let q := RankThreeLowModel.row 17575
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17575 x (List.mem_finRange x)

private theorem price17576 : RankThreeLowModel.test 17576 = true := by kernel_check_true

private theorem capChecks17576 :
    let q := RankThreeLowModel.row 17576
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17576 :
    let q := RankThreeLowModel.row 17576
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17576 x (List.mem_finRange x)

private theorem price17577 : RankThreeLowModel.test 17577 = true := by kernel_check_true

private theorem capChecks17577 :
    let q := RankThreeLowModel.row 17577
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17577 :
    let q := RankThreeLowModel.row 17577
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17577 x (List.mem_finRange x)

private theorem price17578 : RankThreeLowModel.test 17578 = true := by kernel_check_true

private theorem capChecks17578 :
    let q := RankThreeLowModel.row 17578
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps17578 :
    let q := RankThreeLowModel.row 17578
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks17578 x (List.mem_finRange x)
private theorem move51274 : moveTest 51274 = true := by kernel_check_true
private theorem target51274 : target (flat 51274) = 17574 := of_decide_eq_true (by kernel_check_true)
private theorem move51275 : moveTest 51275 = true := by kernel_check_true
private theorem target51275 : target (flat 51275) = 17574 := of_decide_eq_true (by kernel_check_true)
private theorem move51276 : moveTest 51276 = true := by kernel_check_true
private theorem target51276 : target (flat 51276) = 17568 := of_decide_eq_true (by kernel_check_true)
private theorem move51277 : moveTest 51277 = true := by kernel_check_true
private theorem target51277 : target (flat 51277) = 17575 := of_decide_eq_true (by kernel_check_true)
private theorem move51278 : moveTest 51278 = true := by kernel_check_true
private theorem target51278 : target (flat 51278) = 17574 := of_decide_eq_true (by kernel_check_true)
private theorem move51279 : moveTest 51279 = true := by kernel_check_true
private theorem target51279 : target (flat 51279) = 17568 := of_decide_eq_true (by kernel_check_true)
private theorem move51280 : moveTest 51280 = true := by kernel_check_true
private theorem target51280 : target (flat 51280) = 17569 := of_decide_eq_true (by kernel_check_true)
private theorem move51281 : moveTest 51281 = true := by kernel_check_true
private theorem target51281 : target (flat 51281) = 17576 := of_decide_eq_true (by kernel_check_true)
private theorem move51282 : moveTest 51282 = true := by kernel_check_true
private theorem target51282 : target (flat 51282) = 17570 := of_decide_eq_true (by kernel_check_true)
private theorem move51283 : moveTest 51283 = true := by kernel_check_true
private theorem target51283 : target (flat 51283) = 17564 := of_decide_eq_true (by kernel_check_true)
private theorem move51284 : moveTest 51284 = true := by kernel_check_true
private theorem target51284 : target (flat 51284) = 17566 := of_decide_eq_true (by kernel_check_true)
private theorem move51285 : moveTest 51285 = true := by kernel_check_true
private theorem target51285 : target (flat 51285) = 17578 := of_decide_eq_true (by kernel_check_true)
private theorem move51286 : moveTest 51286 = true := by kernel_check_true
private theorem target51286 : target (flat 51286) = 17568 := of_decide_eq_true (by kernel_check_true)
private theorem move51287 : moveTest 51287 = true := by kernel_check_true
private theorem target51287 : target (flat 51287) = 17575 := of_decide_eq_true (by kernel_check_true)
private theorem move51288 : moveTest 51288 = true := by kernel_check_true
private theorem target51288 : target (flat 51288) = 17574 := of_decide_eq_true (by kernel_check_true)
private theorem move51289 : moveTest 51289 = true := by kernel_check_true
private theorem target51289 : target (flat 51289) = 17569 := of_decide_eq_true (by kernel_check_true)
private theorem move51290 : moveTest 51290 = true := by kernel_check_true
private theorem target51290 : target (flat 51290) = 17568 := of_decide_eq_true (by kernel_check_true)
private theorem move51291 : moveTest 51291 = true := by kernel_check_true
private theorem target51291 : target (flat 51291) = 17576 := of_decide_eq_true (by kernel_check_true)
private theorem move51292 : moveTest 51292 = true := by kernel_check_true
private theorem target51292 : target (flat 51292) = 17578 := of_decide_eq_true (by kernel_check_true)
private theorem move51293 : moveTest 51293 = true := by kernel_check_true
private theorem target51293 : target (flat 51293) = 17564 := of_decide_eq_true (by kernel_check_true)
private theorem move51294 : moveTest 51294 = true := by kernel_check_true
private theorem target51294 : target (flat 51294) = 17566 := of_decide_eq_true (by kernel_check_true)
private theorem move51295 : moveTest 51295 = true := by kernel_check_true
private theorem target51295 : target (flat 51295) = 17570 := of_decide_eq_true (by kernel_check_true)
private theorem move51296 : moveTest 51296 = true := by kernel_check_true
private theorem target51296 : target (flat 51296) = 17576 := of_decide_eq_true (by kernel_check_true)
private theorem move51297 : moveTest 51297 = true := by kernel_check_true
private theorem target51297 : target (flat 51297) = 17575 := of_decide_eq_true (by kernel_check_true)
private theorem move51298 : moveTest 51298 = true := by kernel_check_true
private theorem target51298 : target (flat 51298) = 17576 := of_decide_eq_true (by kernel_check_true)
private theorem move51299 : moveTest 51299 = true := by kernel_check_true
private theorem target51299 : target (flat 51299) = 17575 := of_decide_eq_true (by kernel_check_true)
private theorem move51300 : moveTest 51300 = true := by kernel_check_true
private theorem target51300 : target (flat 51300) = 17577 := of_decide_eq_true (by kernel_check_true)
private theorem move51301 : moveTest 51301 = true := by kernel_check_true
private theorem target51301 : target (flat 51301) = 17577 := of_decide_eq_true (by kernel_check_true)
private theorem move51302 : moveTest 51302 = true := by kernel_check_true
private theorem target51302 : target (flat 51302) = 17572 := of_decide_eq_true (by kernel_check_true)
private theorem move51303 : moveTest 51303 = true := by kernel_check_true
private theorem target51303 : target (flat 51303) = 17572 := of_decide_eq_true (by kernel_check_true)
private theorem move51304 : moveTest 51304 = true := by kernel_check_true
private theorem target51304 : target (flat 51304) = 17570 := of_decide_eq_true (by kernel_check_true)
private theorem move51305 : moveTest 51305 = true := by kernel_check_true
private theorem target51305 : target (flat 51305) = 17578 := of_decide_eq_true (by kernel_check_true)
private theorem move51306 : moveTest 51306 = true := by kernel_check_true
private theorem target51306 : target (flat 51306) = 17571 := of_decide_eq_true (by kernel_check_true)
private theorem move51307 : moveTest 51307 = true := by kernel_check_true
private theorem target51307 : target (flat 51307) = 17573 := of_decide_eq_true (by kernel_check_true)
private theorem move51308 : moveTest 51308 = true := by kernel_check_true
private theorem target51308 : target (flat 51308) = 17564 := of_decide_eq_true (by kernel_check_true)
private theorem move51309 : moveTest 51309 = true := by kernel_check_true
private theorem target51309 : target (flat 51309) = 17577 := of_decide_eq_true (by kernel_check_true)
private theorem move51310 : moveTest 51310 = true := by kernel_check_true
private theorem target51310 : target (flat 51310) = 17565 := of_decide_eq_true (by kernel_check_true)
private theorem move51311 : moveTest 51311 = true := by kernel_check_true
private theorem target51311 : target (flat 51311) = 17571 := of_decide_eq_true (by kernel_check_true)
private theorem move51312 : moveTest 51312 = true := by kernel_check_true
private theorem target51312 : target (flat 51312) = 17564 := of_decide_eq_true (by kernel_check_true)
private theorem move51313 : moveTest 51313 = true := by kernel_check_true
private theorem target51313 : target (flat 51313) = 17577 := of_decide_eq_true (by kernel_check_true)
private theorem move51314 : moveTest 51314 = true := by kernel_check_true
private theorem target51314 : target (flat 51314) = 17571 := of_decide_eq_true (by kernel_check_true)
private theorem move51315 : moveTest 51315 = true := by kernel_check_true
private theorem target51315 : target (flat 51315) = 17565 := of_decide_eq_true (by kernel_check_true)
private theorem move51316 : moveTest 51316 = true := by kernel_check_true
private theorem target51316 : target (flat 51316) = 17566 := of_decide_eq_true (by kernel_check_true)
private theorem move51317 : moveTest 51317 = true := by kernel_check_true
private theorem target51317 : target (flat 51317) = 17572 := of_decide_eq_true (by kernel_check_true)
private theorem move51318 : moveTest 51318 = true := by kernel_check_true
private theorem target51318 : target (flat 51318) = 17567 := of_decide_eq_true (by kernel_check_true)
private theorem move51319 : moveTest 51319 = true := by kernel_check_true
private theorem target51319 : target (flat 51319) = 17573 := of_decide_eq_true (by kernel_check_true)
private theorem move51320 : moveTest 51320 = true := by kernel_check_true
private theorem target51320 : target (flat 51320) = 17566 := of_decide_eq_true (by kernel_check_true)
private theorem move51321 : moveTest 51321 = true := by kernel_check_true
private theorem target51321 : target (flat 51321) = 17572 := of_decide_eq_true (by kernel_check_true)
private theorem move51322 : moveTest 51322 = true := by kernel_check_true
private theorem target51322 : target (flat 51322) = 17573 := of_decide_eq_true (by kernel_check_true)
private theorem move51323 : moveTest 51323 = true := by kernel_check_true
private theorem target51323 : target (flat 51323) = 17567 := of_decide_eq_true (by kernel_check_true)
private theorem move51324 : moveTest 51324 = true := by kernel_check_true
private theorem target51324 : target (flat 51324) = 17578 := of_decide_eq_true (by kernel_check_true)
private theorem move51325 : moveTest 51325 = true := by kernel_check_true
private theorem target51325 : target (flat 51325) = 17570 := of_decide_eq_true (by kernel_check_true)
private theorem move51326 : moveTest 51326 = true := by kernel_check_true
private theorem target51326 : target (flat 51326) = 17571 := of_decide_eq_true (by kernel_check_true)
private theorem move51327 : moveTest 51327 = true := by kernel_check_true
private theorem target51327 : target (flat 51327) = 17573 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 256 0 = 51274 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 256 = 51328 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 256 id < 116067)
    (h : address 256 id < RankThreeLowData.upper 256) :
    moveTest (address 256 id) = true ∧
    let t := target (flat (address 256 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 256 id = address 256 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 ∨ id = 48 ∨ id = 49 ∨ id = 50 ∨ id = 51 ∨ id = 52 ∨ id = 53 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 51274 = true ∧ _
    rw [target51274]
    exact ⟨move51274, price17574, caps17574⟩
  · change moveTest 51275 = true ∧ _
    rw [target51275]
    exact ⟨move51275, price17574, caps17574⟩
  · change moveTest 51276 = true ∧ _
    rw [target51276]
    exact ⟨move51276, price17568, caps17568⟩
  · change moveTest 51277 = true ∧ _
    rw [target51277]
    exact ⟨move51277, price17575, caps17575⟩
  · change moveTest 51278 = true ∧ _
    rw [target51278]
    exact ⟨move51278, price17574, caps17574⟩
  · change moveTest 51279 = true ∧ _
    rw [target51279]
    exact ⟨move51279, price17568, caps17568⟩
  · change moveTest 51280 = true ∧ _
    rw [target51280]
    exact ⟨move51280, price17569, caps17569⟩
  · change moveTest 51281 = true ∧ _
    rw [target51281]
    exact ⟨move51281, price17576, caps17576⟩
  · change moveTest 51282 = true ∧ _
    rw [target51282]
    exact ⟨move51282, price17570, caps17570⟩
  · change moveTest 51283 = true ∧ _
    rw [target51283]
    exact ⟨move51283, price17564, caps17564⟩
  · change moveTest 51284 = true ∧ _
    rw [target51284]
    exact ⟨move51284, price17566, caps17566⟩
  · change moveTest 51285 = true ∧ _
    rw [target51285]
    exact ⟨move51285, price17578, caps17578⟩
  · change moveTest 51286 = true ∧ _
    rw [target51286]
    exact ⟨move51286, price17568, caps17568⟩
  · change moveTest 51287 = true ∧ _
    rw [target51287]
    exact ⟨move51287, price17575, caps17575⟩
  · change moveTest 51288 = true ∧ _
    rw [target51288]
    exact ⟨move51288, price17574, caps17574⟩
  · change moveTest 51289 = true ∧ _
    rw [target51289]
    exact ⟨move51289, price17569, caps17569⟩
  · change moveTest 51290 = true ∧ _
    rw [target51290]
    exact ⟨move51290, price17568, caps17568⟩
  · change moveTest 51291 = true ∧ _
    rw [target51291]
    exact ⟨move51291, price17576, caps17576⟩
  · change moveTest 51292 = true ∧ _
    rw [target51292]
    exact ⟨move51292, price17578, caps17578⟩
  · change moveTest 51293 = true ∧ _
    rw [target51293]
    exact ⟨move51293, price17564, caps17564⟩
  · change moveTest 51294 = true ∧ _
    rw [target51294]
    exact ⟨move51294, price17566, caps17566⟩
  · change moveTest 51295 = true ∧ _
    rw [target51295]
    exact ⟨move51295, price17570, caps17570⟩
  · change moveTest 51296 = true ∧ _
    rw [target51296]
    exact ⟨move51296, price17576, caps17576⟩
  · change moveTest 51297 = true ∧ _
    rw [target51297]
    exact ⟨move51297, price17575, caps17575⟩
  · change moveTest 51298 = true ∧ _
    rw [target51298]
    exact ⟨move51298, price17576, caps17576⟩
  · change moveTest 51299 = true ∧ _
    rw [target51299]
    exact ⟨move51299, price17575, caps17575⟩
  · change moveTest 51300 = true ∧ _
    rw [target51300]
    exact ⟨move51300, price17577, caps17577⟩
  · change moveTest 51301 = true ∧ _
    rw [target51301]
    exact ⟨move51301, price17577, caps17577⟩
  · change moveTest 51302 = true ∧ _
    rw [target51302]
    exact ⟨move51302, price17572, caps17572⟩
  · change moveTest 51303 = true ∧ _
    rw [target51303]
    exact ⟨move51303, price17572, caps17572⟩
  · change moveTest 51304 = true ∧ _
    rw [target51304]
    exact ⟨move51304, price17570, caps17570⟩
  · change moveTest 51305 = true ∧ _
    rw [target51305]
    exact ⟨move51305, price17578, caps17578⟩
  · change moveTest 51306 = true ∧ _
    rw [target51306]
    exact ⟨move51306, price17571, caps17571⟩
  · change moveTest 51307 = true ∧ _
    rw [target51307]
    exact ⟨move51307, price17573, caps17573⟩
  · change moveTest 51308 = true ∧ _
    rw [target51308]
    exact ⟨move51308, price17564, caps17564⟩
  · change moveTest 51309 = true ∧ _
    rw [target51309]
    exact ⟨move51309, price17577, caps17577⟩
  · change moveTest 51310 = true ∧ _
    rw [target51310]
    exact ⟨move51310, price17565, caps17565⟩
  · change moveTest 51311 = true ∧ _
    rw [target51311]
    exact ⟨move51311, price17571, caps17571⟩
  · change moveTest 51312 = true ∧ _
    rw [target51312]
    exact ⟨move51312, price17564, caps17564⟩
  · change moveTest 51313 = true ∧ _
    rw [target51313]
    exact ⟨move51313, price17577, caps17577⟩
  · change moveTest 51314 = true ∧ _
    rw [target51314]
    exact ⟨move51314, price17571, caps17571⟩
  · change moveTest 51315 = true ∧ _
    rw [target51315]
    exact ⟨move51315, price17565, caps17565⟩
  · change moveTest 51316 = true ∧ _
    rw [target51316]
    exact ⟨move51316, price17566, caps17566⟩
  · change moveTest 51317 = true ∧ _
    rw [target51317]
    exact ⟨move51317, price17572, caps17572⟩
  · change moveTest 51318 = true ∧ _
    rw [target51318]
    exact ⟨move51318, price17567, caps17567⟩
  · change moveTest 51319 = true ∧ _
    rw [target51319]
    exact ⟨move51319, price17573, caps17573⟩
  · change moveTest 51320 = true ∧ _
    rw [target51320]
    exact ⟨move51320, price17566, caps17566⟩
  · change moveTest 51321 = true ∧ _
    rw [target51321]
    exact ⟨move51321, price17572, caps17572⟩
  · change moveTest 51322 = true ∧ _
    rw [target51322]
    exact ⟨move51322, price17573, caps17573⟩
  · change moveTest 51323 = true ∧ _
    rw [target51323]
    exact ⟨move51323, price17567, caps17567⟩
  · change moveTest 51324 = true ∧ _
    rw [target51324]
    exact ⟨move51324, price17578, caps17578⟩
  · change moveTest 51325 = true ∧ _
    rw [target51325]
    exact ⟨move51325, price17570, caps17570⟩
  · change moveTest 51326 = true ∧ _
    rw [target51326]
    exact ⟨move51326, price17571, caps17571⟩
  · change moveTest 51327 = true ∧ _
    rw [target51327]
    exact ⟨move51327, price17573, caps17573⟩

theorem checked256Local : Checked (Archive.basis 3 256) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row256.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 256 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal256
    (row256.sound (by decide) tags256 terminal256 replay256) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index256.hits (RankThreeLowData.stars 256) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index256.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 256 localChecks id ordered f high


#print axioms checked256Local

end Levine.RankThreeLowCharts.Chart256
