import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0403

namespace Levine.RankThreeLowCharts.Chart403
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price23719 : RankThreeLowModel.test 23719 = true := by kernel_check_true

private theorem capChecks23719 :
    let q := RankThreeLowModel.row 23719
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23719 :
    let q := RankThreeLowModel.row 23719
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23719 x (List.mem_finRange x)

private theorem price23720 : RankThreeLowModel.test 23720 = true := by kernel_check_true

private theorem capChecks23720 :
    let q := RankThreeLowModel.row 23720
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23720 :
    let q := RankThreeLowModel.row 23720
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23720 x (List.mem_finRange x)

private theorem price23721 : RankThreeLowModel.test 23721 = true := by kernel_check_true

private theorem capChecks23721 :
    let q := RankThreeLowModel.row 23721
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23721 :
    let q := RankThreeLowModel.row 23721
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23721 x (List.mem_finRange x)

private theorem price23722 : RankThreeLowModel.test 23722 = true := by kernel_check_true

private theorem capChecks23722 :
    let q := RankThreeLowModel.row 23722
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23722 :
    let q := RankThreeLowModel.row 23722
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23722 x (List.mem_finRange x)

private theorem price23723 : RankThreeLowModel.test 23723 = true := by kernel_check_true

private theorem capChecks23723 :
    let q := RankThreeLowModel.row 23723
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23723 :
    let q := RankThreeLowModel.row 23723
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23723 x (List.mem_finRange x)

private theorem price23724 : RankThreeLowModel.test 23724 = true := by kernel_check_true

private theorem capChecks23724 :
    let q := RankThreeLowModel.row 23724
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23724 :
    let q := RankThreeLowModel.row 23724
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23724 x (List.mem_finRange x)

private theorem price23725 : RankThreeLowModel.test 23725 = true := by kernel_check_true

private theorem capChecks23725 :
    let q := RankThreeLowModel.row 23725
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23725 :
    let q := RankThreeLowModel.row 23725
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23725 x (List.mem_finRange x)

private theorem price23726 : RankThreeLowModel.test 23726 = true := by kernel_check_true

private theorem capChecks23726 :
    let q := RankThreeLowModel.row 23726
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23726 :
    let q := RankThreeLowModel.row 23726
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23726 x (List.mem_finRange x)

private theorem price23727 : RankThreeLowModel.test 23727 = true := by kernel_check_true

private theorem capChecks23727 :
    let q := RankThreeLowModel.row 23727
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23727 :
    let q := RankThreeLowModel.row 23727
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23727 x (List.mem_finRange x)

private theorem price23728 : RankThreeLowModel.test 23728 = true := by kernel_check_true

private theorem capChecks23728 :
    let q := RankThreeLowModel.row 23728
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23728 :
    let q := RankThreeLowModel.row 23728
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23728 x (List.mem_finRange x)

private theorem price23729 : RankThreeLowModel.test 23729 = true := by kernel_check_true

private theorem capChecks23729 :
    let q := RankThreeLowModel.row 23729
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23729 :
    let q := RankThreeLowModel.row 23729
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23729 x (List.mem_finRange x)

private theorem price23730 : RankThreeLowModel.test 23730 = true := by kernel_check_true

private theorem capChecks23730 :
    let q := RankThreeLowModel.row 23730
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23730 :
    let q := RankThreeLowModel.row 23730
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23730 x (List.mem_finRange x)

private theorem price23731 : RankThreeLowModel.test 23731 = true := by kernel_check_true

private theorem capChecks23731 :
    let q := RankThreeLowModel.row 23731
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23731 :
    let q := RankThreeLowModel.row 23731
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23731 x (List.mem_finRange x)

private theorem price23732 : RankThreeLowModel.test 23732 = true := by kernel_check_true

private theorem capChecks23732 :
    let q := RankThreeLowModel.row 23732
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23732 :
    let q := RankThreeLowModel.row 23732
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23732 x (List.mem_finRange x)

private theorem price23733 : RankThreeLowModel.test 23733 = true := by kernel_check_true

private theorem capChecks23733 :
    let q := RankThreeLowModel.row 23733
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23733 :
    let q := RankThreeLowModel.row 23733
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23733 x (List.mem_finRange x)

private theorem price23734 : RankThreeLowModel.test 23734 = true := by kernel_check_true

private theorem capChecks23734 :
    let q := RankThreeLowModel.row 23734
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23734 :
    let q := RankThreeLowModel.row 23734
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23734 x (List.mem_finRange x)

private theorem price23735 : RankThreeLowModel.test 23735 = true := by kernel_check_true

private theorem capChecks23735 :
    let q := RankThreeLowModel.row 23735
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23735 :
    let q := RankThreeLowModel.row 23735
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23735 x (List.mem_finRange x)
private theorem move67144 : moveTest 67144 = true := by kernel_check_true
private theorem target67144 : target (flat 67144) = 23724 := of_decide_eq_true (by kernel_check_true)
private theorem move67145 : moveTest 67145 = true := by kernel_check_true
private theorem target67145 : target (flat 67145) = 23728 := of_decide_eq_true (by kernel_check_true)
private theorem move67146 : moveTest 67146 = true := by kernel_check_true
private theorem target67146 : target (flat 67146) = 23721 := of_decide_eq_true (by kernel_check_true)
private theorem move67147 : moveTest 67147 = true := by kernel_check_true
private theorem target67147 : target (flat 67147) = 23727 := of_decide_eq_true (by kernel_check_true)
private theorem move67148 : moveTest 67148 = true := by kernel_check_true
private theorem target67148 : target (flat 67148) = 23732 := of_decide_eq_true (by kernel_check_true)
private theorem move67149 : moveTest 67149 = true := by kernel_check_true
private theorem target67149 : target (flat 67149) = 23719 := of_decide_eq_true (by kernel_check_true)
private theorem move67150 : moveTest 67150 = true := by kernel_check_true
private theorem target67150 : target (flat 67150) = 23731 := of_decide_eq_true (by kernel_check_true)
private theorem move67151 : moveTest 67151 = true := by kernel_check_true
private theorem target67151 : target (flat 67151) = 23723 := of_decide_eq_true (by kernel_check_true)
private theorem move67152 : moveTest 67152 = true := by kernel_check_true
private theorem target67152 : target (flat 67152) = 23734 := of_decide_eq_true (by kernel_check_true)
private theorem move67153 : moveTest 67153 = true := by kernel_check_true
private theorem target67153 : target (flat 67153) = 23719 := of_decide_eq_true (by kernel_check_true)
private theorem move67154 : moveTest 67154 = true := by kernel_check_true
private theorem target67154 : target (flat 67154) = 23723 := of_decide_eq_true (by kernel_check_true)
private theorem move67155 : moveTest 67155 = true := by kernel_check_true
private theorem target67155 : target (flat 67155) = 23734 := of_decide_eq_true (by kernel_check_true)
private theorem move67156 : moveTest 67156 = true := by kernel_check_true
private theorem target67156 : target (flat 67156) = 23731 := of_decide_eq_true (by kernel_check_true)
private theorem move67157 : moveTest 67157 = true := by kernel_check_true
private theorem target67157 : target (flat 67157) = 23721 := of_decide_eq_true (by kernel_check_true)
private theorem move67158 : moveTest 67158 = true := by kernel_check_true
private theorem target67158 : target (flat 67158) = 23727 := of_decide_eq_true (by kernel_check_true)
private theorem move67159 : moveTest 67159 = true := by kernel_check_true
private theorem target67159 : target (flat 67159) = 23732 := of_decide_eq_true (by kernel_check_true)
private theorem move67160 : moveTest 67160 = true := by kernel_check_true
private theorem target67160 : target (flat 67160) = 23728 := of_decide_eq_true (by kernel_check_true)
private theorem move67161 : moveTest 67161 = true := by kernel_check_true
private theorem target67161 : target (flat 67161) = 23724 := of_decide_eq_true (by kernel_check_true)
private theorem move67162 : moveTest 67162 = true := by kernel_check_true
private theorem target67162 : target (flat 67162) = 23726 := of_decide_eq_true (by kernel_check_true)
private theorem move67163 : moveTest 67163 = true := by kernel_check_true
private theorem target67163 : target (flat 67163) = 23720 := of_decide_eq_true (by kernel_check_true)
private theorem move67164 : moveTest 67164 = true := by kernel_check_true
private theorem target67164 : target (flat 67164) = 23725 := of_decide_eq_true (by kernel_check_true)
private theorem move67165 : moveTest 67165 = true := by kernel_check_true
private theorem target67165 : target (flat 67165) = 23735 := of_decide_eq_true (by kernel_check_true)
private theorem move67166 : moveTest 67166 = true := by kernel_check_true
private theorem target67166 : target (flat 67166) = 23726 := of_decide_eq_true (by kernel_check_true)
private theorem move67167 : moveTest 67167 = true := by kernel_check_true
private theorem target67167 : target (flat 67167) = 23720 := of_decide_eq_true (by kernel_check_true)
private theorem move67168 : moveTest 67168 = true := by kernel_check_true
private theorem target67168 : target (flat 67168) = 23725 := of_decide_eq_true (by kernel_check_true)
private theorem move67169 : moveTest 67169 = true := by kernel_check_true
private theorem target67169 : target (flat 67169) = 23735 := of_decide_eq_true (by kernel_check_true)
private theorem move67170 : moveTest 67170 = true := by kernel_check_true
private theorem target67170 : target (flat 67170) = 23730 := of_decide_eq_true (by kernel_check_true)
private theorem move67171 : moveTest 67171 = true := by kernel_check_true
private theorem target67171 : target (flat 67171) = 23722 := of_decide_eq_true (by kernel_check_true)
private theorem move67172 : moveTest 67172 = true := by kernel_check_true
private theorem target67172 : target (flat 67172) = 23729 := of_decide_eq_true (by kernel_check_true)
private theorem move67173 : moveTest 67173 = true := by kernel_check_true
private theorem target67173 : target (flat 67173) = 23733 := of_decide_eq_true (by kernel_check_true)
private theorem move67174 : moveTest 67174 = true := by kernel_check_true
private theorem target67174 : target (flat 67174) = 23730 := of_decide_eq_true (by kernel_check_true)
private theorem move67175 : moveTest 67175 = true := by kernel_check_true
private theorem target67175 : target (flat 67175) = 23722 := of_decide_eq_true (by kernel_check_true)
private theorem move67176 : moveTest 67176 = true := by kernel_check_true
private theorem target67176 : target (flat 67176) = 23729 := of_decide_eq_true (by kernel_check_true)
private theorem move67177 : moveTest 67177 = true := by kernel_check_true
private theorem target67177 : target (flat 67177) = 23733 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 403 0 = 67144 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 403 = 67178 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 403 id < 116067)
    (h : address 403 id < RankThreeLowData.upper 403) :
    moveTest (address 403 id) = true ∧
    let t := target (flat (address 403 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 403 id = address 403 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 ∨ id = 26 ∨ id = 27 ∨ id = 28 ∨ id = 29 ∨ id = 30 ∨ id = 31 ∨ id = 32 ∨ id = 33 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 67144 = true ∧ _
    rw [target67144]
    exact ⟨move67144, price23724, caps23724⟩
  · change moveTest 67145 = true ∧ _
    rw [target67145]
    exact ⟨move67145, price23728, caps23728⟩
  · change moveTest 67146 = true ∧ _
    rw [target67146]
    exact ⟨move67146, price23721, caps23721⟩
  · change moveTest 67147 = true ∧ _
    rw [target67147]
    exact ⟨move67147, price23727, caps23727⟩
  · change moveTest 67148 = true ∧ _
    rw [target67148]
    exact ⟨move67148, price23732, caps23732⟩
  · change moveTest 67149 = true ∧ _
    rw [target67149]
    exact ⟨move67149, price23719, caps23719⟩
  · change moveTest 67150 = true ∧ _
    rw [target67150]
    exact ⟨move67150, price23731, caps23731⟩
  · change moveTest 67151 = true ∧ _
    rw [target67151]
    exact ⟨move67151, price23723, caps23723⟩
  · change moveTest 67152 = true ∧ _
    rw [target67152]
    exact ⟨move67152, price23734, caps23734⟩
  · change moveTest 67153 = true ∧ _
    rw [target67153]
    exact ⟨move67153, price23719, caps23719⟩
  · change moveTest 67154 = true ∧ _
    rw [target67154]
    exact ⟨move67154, price23723, caps23723⟩
  · change moveTest 67155 = true ∧ _
    rw [target67155]
    exact ⟨move67155, price23734, caps23734⟩
  · change moveTest 67156 = true ∧ _
    rw [target67156]
    exact ⟨move67156, price23731, caps23731⟩
  · change moveTest 67157 = true ∧ _
    rw [target67157]
    exact ⟨move67157, price23721, caps23721⟩
  · change moveTest 67158 = true ∧ _
    rw [target67158]
    exact ⟨move67158, price23727, caps23727⟩
  · change moveTest 67159 = true ∧ _
    rw [target67159]
    exact ⟨move67159, price23732, caps23732⟩
  · change moveTest 67160 = true ∧ _
    rw [target67160]
    exact ⟨move67160, price23728, caps23728⟩
  · change moveTest 67161 = true ∧ _
    rw [target67161]
    exact ⟨move67161, price23724, caps23724⟩
  · change moveTest 67162 = true ∧ _
    rw [target67162]
    exact ⟨move67162, price23726, caps23726⟩
  · change moveTest 67163 = true ∧ _
    rw [target67163]
    exact ⟨move67163, price23720, caps23720⟩
  · change moveTest 67164 = true ∧ _
    rw [target67164]
    exact ⟨move67164, price23725, caps23725⟩
  · change moveTest 67165 = true ∧ _
    rw [target67165]
    exact ⟨move67165, price23735, caps23735⟩
  · change moveTest 67166 = true ∧ _
    rw [target67166]
    exact ⟨move67166, price23726, caps23726⟩
  · change moveTest 67167 = true ∧ _
    rw [target67167]
    exact ⟨move67167, price23720, caps23720⟩
  · change moveTest 67168 = true ∧ _
    rw [target67168]
    exact ⟨move67168, price23725, caps23725⟩
  · change moveTest 67169 = true ∧ _
    rw [target67169]
    exact ⟨move67169, price23735, caps23735⟩
  · change moveTest 67170 = true ∧ _
    rw [target67170]
    exact ⟨move67170, price23730, caps23730⟩
  · change moveTest 67171 = true ∧ _
    rw [target67171]
    exact ⟨move67171, price23722, caps23722⟩
  · change moveTest 67172 = true ∧ _
    rw [target67172]
    exact ⟨move67172, price23729, caps23729⟩
  · change moveTest 67173 = true ∧ _
    rw [target67173]
    exact ⟨move67173, price23733, caps23733⟩
  · change moveTest 67174 = true ∧ _
    rw [target67174]
    exact ⟨move67174, price23730, caps23730⟩
  · change moveTest 67175 = true ∧ _
    rw [target67175]
    exact ⟨move67175, price23722, caps23722⟩
  · change moveTest 67176 = true ∧ _
    rw [target67176]
    exact ⟨move67176, price23729, caps23729⟩
  · change moveTest 67177 = true ∧ _
    rw [target67177]
    exact ⟨move67177, price23733, caps23733⟩

theorem checked403Local : Checked (Archive.basis 3 403) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row403.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 403 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal403
    (row403.sound (by decide) tags403 terminal403 replay403) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index403.hits (RankThreeLowData.stars 403) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index403.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 403 localChecks id ordered f high


#print axioms checked403Local

end Levine.RankThreeLowCharts.Chart403
