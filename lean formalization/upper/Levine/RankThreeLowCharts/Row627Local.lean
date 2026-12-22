import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0627

namespace Levine.RankThreeLowCharts.Chart627
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price35557 : RankThreeLowModel.test 35557 = true := by kernel_check_true

private theorem capChecks35557 :
    let q := RankThreeLowModel.row 35557
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35557 :
    let q := RankThreeLowModel.row 35557
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35557 x (List.mem_finRange x)

private theorem price35558 : RankThreeLowModel.test 35558 = true := by kernel_check_true

private theorem capChecks35558 :
    let q := RankThreeLowModel.row 35558
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35558 :
    let q := RankThreeLowModel.row 35558
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35558 x (List.mem_finRange x)

private theorem price35559 : RankThreeLowModel.test 35559 = true := by kernel_check_true

private theorem capChecks35559 :
    let q := RankThreeLowModel.row 35559
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35559 :
    let q := RankThreeLowModel.row 35559
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35559 x (List.mem_finRange x)

private theorem price35560 : RankThreeLowModel.test 35560 = true := by kernel_check_true

private theorem capChecks35560 :
    let q := RankThreeLowModel.row 35560
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35560 :
    let q := RankThreeLowModel.row 35560
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35560 x (List.mem_finRange x)

private theorem price35561 : RankThreeLowModel.test 35561 = true := by kernel_check_true

private theorem capChecks35561 :
    let q := RankThreeLowModel.row 35561
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35561 :
    let q := RankThreeLowModel.row 35561
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35561 x (List.mem_finRange x)

private theorem price35562 : RankThreeLowModel.test 35562 = true := by kernel_check_true

private theorem capChecks35562 :
    let q := RankThreeLowModel.row 35562
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35562 :
    let q := RankThreeLowModel.row 35562
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35562 x (List.mem_finRange x)

private theorem price35563 : RankThreeLowModel.test 35563 = true := by kernel_check_true

private theorem capChecks35563 :
    let q := RankThreeLowModel.row 35563
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35563 :
    let q := RankThreeLowModel.row 35563
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35563 x (List.mem_finRange x)

private theorem price35564 : RankThreeLowModel.test 35564 = true := by kernel_check_true

private theorem capChecks35564 :
    let q := RankThreeLowModel.row 35564
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35564 :
    let q := RankThreeLowModel.row 35564
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35564 x (List.mem_finRange x)

private theorem price35565 : RankThreeLowModel.test 35565 = true := by kernel_check_true

private theorem capChecks35565 :
    let q := RankThreeLowModel.row 35565
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35565 :
    let q := RankThreeLowModel.row 35565
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35565 x (List.mem_finRange x)

private theorem price35566 : RankThreeLowModel.test 35566 = true := by kernel_check_true

private theorem capChecks35566 :
    let q := RankThreeLowModel.row 35566
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35566 :
    let q := RankThreeLowModel.row 35566
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35566 x (List.mem_finRange x)

private theorem price35567 : RankThreeLowModel.test 35567 = true := by kernel_check_true

private theorem capChecks35567 :
    let q := RankThreeLowModel.row 35567
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35567 :
    let q := RankThreeLowModel.row 35567
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35567 x (List.mem_finRange x)

private theorem price35568 : RankThreeLowModel.test 35568 = true := by kernel_check_true

private theorem capChecks35568 :
    let q := RankThreeLowModel.row 35568
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps35568 :
    let q := RankThreeLowModel.row 35568
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks35568 x (List.mem_finRange x)
private theorem move87595 : moveTest 87595 = true := by kernel_check_true
private theorem target87595 : target (flat 87595) = 35559 := of_decide_eq_true (by kernel_check_true)
private theorem move87596 : moveTest 87596 = true := by kernel_check_true
private theorem target87596 : target (flat 87596) = 35559 := of_decide_eq_true (by kernel_check_true)
private theorem move87597 : moveTest 87597 = true := by kernel_check_true
private theorem target87597 : target (flat 87597) = 35566 := of_decide_eq_true (by kernel_check_true)
private theorem move87598 : moveTest 87598 = true := by kernel_check_true
private theorem target87598 : target (flat 87598) = 35558 := of_decide_eq_true (by kernel_check_true)
private theorem move87599 : moveTest 87599 = true := by kernel_check_true
private theorem target87599 : target (flat 87599) = 35565 := of_decide_eq_true (by kernel_check_true)
private theorem move87600 : moveTest 87600 = true := by kernel_check_true
private theorem target87600 : target (flat 87600) = 35561 := of_decide_eq_true (by kernel_check_true)
private theorem move87601 : moveTest 87601 = true := by kernel_check_true
private theorem target87601 : target (flat 87601) = 35557 := of_decide_eq_true (by kernel_check_true)
private theorem move87602 : moveTest 87602 = true := by kernel_check_true
private theorem target87602 : target (flat 87602) = 35560 := of_decide_eq_true (by kernel_check_true)
private theorem move87603 : moveTest 87603 = true := by kernel_check_true
private theorem target87603 : target (flat 87603) = 35561 := of_decide_eq_true (by kernel_check_true)
private theorem move87604 : moveTest 87604 = true := by kernel_check_true
private theorem target87604 : target (flat 87604) = 35557 := of_decide_eq_true (by kernel_check_true)
private theorem move87605 : moveTest 87605 = true := by kernel_check_true
private theorem target87605 : target (flat 87605) = 35560 := of_decide_eq_true (by kernel_check_true)
private theorem move87606 : moveTest 87606 = true := by kernel_check_true
private theorem target87606 : target (flat 87606) = 35566 := of_decide_eq_true (by kernel_check_true)
private theorem move87607 : moveTest 87607 = true := by kernel_check_true
private theorem target87607 : target (flat 87607) = 35558 := of_decide_eq_true (by kernel_check_true)
private theorem move87608 : moveTest 87608 = true := by kernel_check_true
private theorem target87608 : target (flat 87608) = 35565 := of_decide_eq_true (by kernel_check_true)
private theorem move87609 : moveTest 87609 = true := by kernel_check_true
private theorem target87609 : target (flat 87609) = 35562 := of_decide_eq_true (by kernel_check_true)
private theorem move87610 : moveTest 87610 = true := by kernel_check_true
private theorem target87610 : target (flat 87610) = 35567 := of_decide_eq_true (by kernel_check_true)
private theorem move87611 : moveTest 87611 = true := by kernel_check_true
private theorem target87611 : target (flat 87611) = 35564 := of_decide_eq_true (by kernel_check_true)
private theorem move87612 : moveTest 87612 = true := by kernel_check_true
private theorem target87612 : target (flat 87612) = 35563 := of_decide_eq_true (by kernel_check_true)
private theorem move87613 : moveTest 87613 = true := by kernel_check_true
private theorem target87613 : target (flat 87613) = 35568 := of_decide_eq_true (by kernel_check_true)
private theorem move87614 : moveTest 87614 = true := by kernel_check_true
private theorem target87614 : target (flat 87614) = 35568 := of_decide_eq_true (by kernel_check_true)
private theorem move87615 : moveTest 87615 = true := by kernel_check_true
private theorem target87615 : target (flat 87615) = 35563 := of_decide_eq_true (by kernel_check_true)
private theorem move87616 : moveTest 87616 = true := by kernel_check_true
private theorem target87616 : target (flat 87616) = 35564 := of_decide_eq_true (by kernel_check_true)
private theorem move87617 : moveTest 87617 = true := by kernel_check_true
private theorem target87617 : target (flat 87617) = 35567 := of_decide_eq_true (by kernel_check_true)
private theorem move87618 : moveTest 87618 = true := by kernel_check_true
private theorem target87618 : target (flat 87618) = 35562 := of_decide_eq_true (by kernel_check_true)
private theorem move87619 : moveTest 87619 = true := by kernel_check_true
private theorem target87619 : target (flat 87619) = 35568 := of_decide_eq_true (by kernel_check_true)
private theorem move87620 : moveTest 87620 = true := by kernel_check_true
private theorem target87620 : target (flat 87620) = 35564 := of_decide_eq_true (by kernel_check_true)
private theorem move87621 : moveTest 87621 = true := by kernel_check_true
private theorem target87621 : target (flat 87621) = 35567 := of_decide_eq_true (by kernel_check_true)
private theorem move87622 : moveTest 87622 = true := by kernel_check_true
private theorem target87622 : target (flat 87622) = 35562 := of_decide_eq_true (by kernel_check_true)
private theorem move87623 : moveTest 87623 = true := by kernel_check_true
private theorem target87623 : target (flat 87623) = 35563 := of_decide_eq_true (by kernel_check_true)
private theorem move87624 : moveTest 87624 = true := by kernel_check_true
private theorem target87624 : target (flat 87624) = 35563 := of_decide_eq_true (by kernel_check_true)
private theorem move87625 : moveTest 87625 = true := by kernel_check_true
private theorem target87625 : target (flat 87625) = 35562 := of_decide_eq_true (by kernel_check_true)
private theorem move87626 : moveTest 87626 = true := by kernel_check_true
private theorem target87626 : target (flat 87626) = 35567 := of_decide_eq_true (by kernel_check_true)
private theorem move87627 : moveTest 87627 = true := by kernel_check_true
private theorem target87627 : target (flat 87627) = 35564 := of_decide_eq_true (by kernel_check_true)
private theorem move87628 : moveTest 87628 = true := by kernel_check_true
private theorem target87628 : target (flat 87628) = 35568 := of_decide_eq_true (by kernel_check_true)
private theorem move87629 : moveTest 87629 = true := by kernel_check_true
private theorem target87629 : target (flat 87629) = 35566 := of_decide_eq_true (by kernel_check_true)
private theorem move87630 : moveTest 87630 = true := by kernel_check_true
private theorem target87630 : target (flat 87630) = 35561 := of_decide_eq_true (by kernel_check_true)
private theorem move87631 : moveTest 87631 = true := by kernel_check_true
private theorem target87631 : target (flat 87631) = 35561 := of_decide_eq_true (by kernel_check_true)
private theorem move87632 : moveTest 87632 = true := by kernel_check_true
private theorem target87632 : target (flat 87632) = 35566 := of_decide_eq_true (by kernel_check_true)
private theorem move87633 : moveTest 87633 = true := by kernel_check_true
private theorem target87633 : target (flat 87633) = 35558 := of_decide_eq_true (by kernel_check_true)
private theorem move87634 : moveTest 87634 = true := by kernel_check_true
private theorem target87634 : target (flat 87634) = 35565 := of_decide_eq_true (by kernel_check_true)
private theorem move87635 : moveTest 87635 = true := by kernel_check_true
private theorem target87635 : target (flat 87635) = 35559 := of_decide_eq_true (by kernel_check_true)
private theorem move87636 : moveTest 87636 = true := by kernel_check_true
private theorem target87636 : target (flat 87636) = 35557 := of_decide_eq_true (by kernel_check_true)
private theorem move87637 : moveTest 87637 = true := by kernel_check_true
private theorem target87637 : target (flat 87637) = 35560 := of_decide_eq_true (by kernel_check_true)
private theorem move87638 : moveTest 87638 = true := by kernel_check_true
private theorem target87638 : target (flat 87638) = 35559 := of_decide_eq_true (by kernel_check_true)
private theorem move87639 : moveTest 87639 = true := by kernel_check_true
private theorem target87639 : target (flat 87639) = 35557 := of_decide_eq_true (by kernel_check_true)
private theorem move87640 : moveTest 87640 = true := by kernel_check_true
private theorem target87640 : target (flat 87640) = 35560 := of_decide_eq_true (by kernel_check_true)
private theorem move87641 : moveTest 87641 = true := by kernel_check_true
private theorem target87641 : target (flat 87641) = 35558 := of_decide_eq_true (by kernel_check_true)
private theorem move87642 : moveTest 87642 = true := by kernel_check_true
private theorem target87642 : target (flat 87642) = 35565 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 627 0 = 87595 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 627 = 87643 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 627 id < 116067)
    (h : address 627 id < RankThreeLowData.upper 627) :
    moveTest (address 627 id) = true ∧
    let t := target (flat (address 627 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 627 id = address 627 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 ∨ id = 34 ∨ id = 35 ∨ id = 36 ∨ id = 37 ∨ id = 38 ∨ id = 39 ∨ id = 40 ∨ id = 41 ∨ id = 42 ∨ id = 43 ∨ id = 44 ∨ id = 45 ∨ id = 46 ∨ id = 47 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 87595 = true ∧ _
    rw [target87595]
    exact ⟨move87595, price35559, caps35559⟩
  · change moveTest 87596 = true ∧ _
    rw [target87596]
    exact ⟨move87596, price35559, caps35559⟩
  · change moveTest 87597 = true ∧ _
    rw [target87597]
    exact ⟨move87597, price35566, caps35566⟩
  · change moveTest 87598 = true ∧ _
    rw [target87598]
    exact ⟨move87598, price35558, caps35558⟩
  · change moveTest 87599 = true ∧ _
    rw [target87599]
    exact ⟨move87599, price35565, caps35565⟩
  · change moveTest 87600 = true ∧ _
    rw [target87600]
    exact ⟨move87600, price35561, caps35561⟩
  · change moveTest 87601 = true ∧ _
    rw [target87601]
    exact ⟨move87601, price35557, caps35557⟩
  · change moveTest 87602 = true ∧ _
    rw [target87602]
    exact ⟨move87602, price35560, caps35560⟩
  · change moveTest 87603 = true ∧ _
    rw [target87603]
    exact ⟨move87603, price35561, caps35561⟩
  · change moveTest 87604 = true ∧ _
    rw [target87604]
    exact ⟨move87604, price35557, caps35557⟩
  · change moveTest 87605 = true ∧ _
    rw [target87605]
    exact ⟨move87605, price35560, caps35560⟩
  · change moveTest 87606 = true ∧ _
    rw [target87606]
    exact ⟨move87606, price35566, caps35566⟩
  · change moveTest 87607 = true ∧ _
    rw [target87607]
    exact ⟨move87607, price35558, caps35558⟩
  · change moveTest 87608 = true ∧ _
    rw [target87608]
    exact ⟨move87608, price35565, caps35565⟩
  · change moveTest 87609 = true ∧ _
    rw [target87609]
    exact ⟨move87609, price35562, caps35562⟩
  · change moveTest 87610 = true ∧ _
    rw [target87610]
    exact ⟨move87610, price35567, caps35567⟩
  · change moveTest 87611 = true ∧ _
    rw [target87611]
    exact ⟨move87611, price35564, caps35564⟩
  · change moveTest 87612 = true ∧ _
    rw [target87612]
    exact ⟨move87612, price35563, caps35563⟩
  · change moveTest 87613 = true ∧ _
    rw [target87613]
    exact ⟨move87613, price35568, caps35568⟩
  · change moveTest 87614 = true ∧ _
    rw [target87614]
    exact ⟨move87614, price35568, caps35568⟩
  · change moveTest 87615 = true ∧ _
    rw [target87615]
    exact ⟨move87615, price35563, caps35563⟩
  · change moveTest 87616 = true ∧ _
    rw [target87616]
    exact ⟨move87616, price35564, caps35564⟩
  · change moveTest 87617 = true ∧ _
    rw [target87617]
    exact ⟨move87617, price35567, caps35567⟩
  · change moveTest 87618 = true ∧ _
    rw [target87618]
    exact ⟨move87618, price35562, caps35562⟩
  · change moveTest 87619 = true ∧ _
    rw [target87619]
    exact ⟨move87619, price35568, caps35568⟩
  · change moveTest 87620 = true ∧ _
    rw [target87620]
    exact ⟨move87620, price35564, caps35564⟩
  · change moveTest 87621 = true ∧ _
    rw [target87621]
    exact ⟨move87621, price35567, caps35567⟩
  · change moveTest 87622 = true ∧ _
    rw [target87622]
    exact ⟨move87622, price35562, caps35562⟩
  · change moveTest 87623 = true ∧ _
    rw [target87623]
    exact ⟨move87623, price35563, caps35563⟩
  · change moveTest 87624 = true ∧ _
    rw [target87624]
    exact ⟨move87624, price35563, caps35563⟩
  · change moveTest 87625 = true ∧ _
    rw [target87625]
    exact ⟨move87625, price35562, caps35562⟩
  · change moveTest 87626 = true ∧ _
    rw [target87626]
    exact ⟨move87626, price35567, caps35567⟩
  · change moveTest 87627 = true ∧ _
    rw [target87627]
    exact ⟨move87627, price35564, caps35564⟩
  · change moveTest 87628 = true ∧ _
    rw [target87628]
    exact ⟨move87628, price35568, caps35568⟩
  · change moveTest 87629 = true ∧ _
    rw [target87629]
    exact ⟨move87629, price35566, caps35566⟩
  · change moveTest 87630 = true ∧ _
    rw [target87630]
    exact ⟨move87630, price35561, caps35561⟩
  · change moveTest 87631 = true ∧ _
    rw [target87631]
    exact ⟨move87631, price35561, caps35561⟩
  · change moveTest 87632 = true ∧ _
    rw [target87632]
    exact ⟨move87632, price35566, caps35566⟩
  · change moveTest 87633 = true ∧ _
    rw [target87633]
    exact ⟨move87633, price35558, caps35558⟩
  · change moveTest 87634 = true ∧ _
    rw [target87634]
    exact ⟨move87634, price35565, caps35565⟩
  · change moveTest 87635 = true ∧ _
    rw [target87635]
    exact ⟨move87635, price35559, caps35559⟩
  · change moveTest 87636 = true ∧ _
    rw [target87636]
    exact ⟨move87636, price35557, caps35557⟩
  · change moveTest 87637 = true ∧ _
    rw [target87637]
    exact ⟨move87637, price35560, caps35560⟩
  · change moveTest 87638 = true ∧ _
    rw [target87638]
    exact ⟨move87638, price35559, caps35559⟩
  · change moveTest 87639 = true ∧ _
    rw [target87639]
    exact ⟨move87639, price35557, caps35557⟩
  · change moveTest 87640 = true ∧ _
    rw [target87640]
    exact ⟨move87640, price35560, caps35560⟩
  · change moveTest 87641 = true ∧ _
    rw [target87641]
    exact ⟨move87641, price35558, caps35558⟩
  · change moveTest 87642 = true ∧ _
    rw [target87642]
    exact ⟨move87642, price35565, caps35565⟩

theorem checked627Local : Checked (Archive.basis 3 627) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row627.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 627 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal627
    (row627.sound (by decide) tags627 terminal627 replay627) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index627.hits (RankThreeLowData.stars 627) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index627.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 627 localChecks id ordered f high


#print axioms checked627Local

end Levine.RankThreeLowCharts.Chart627
