import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0275

namespace Levine.RankThreeLowCharts.Chart275
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price18701 : RankThreeLowModel.test 18701 = true := by kernel_check_true

private theorem capChecks18701 :
    let q := RankThreeLowModel.row 18701
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18701 :
    let q := RankThreeLowModel.row 18701
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18701 x (List.mem_finRange x)

private theorem price18702 : RankThreeLowModel.test 18702 = true := by kernel_check_true

private theorem capChecks18702 :
    let q := RankThreeLowModel.row 18702
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18702 :
    let q := RankThreeLowModel.row 18702
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18702 x (List.mem_finRange x)

private theorem price18703 : RankThreeLowModel.test 18703 = true := by kernel_check_true

private theorem capChecks18703 :
    let q := RankThreeLowModel.row 18703
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18703 :
    let q := RankThreeLowModel.row 18703
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18703 x (List.mem_finRange x)

private theorem price18704 : RankThreeLowModel.test 18704 = true := by kernel_check_true

private theorem capChecks18704 :
    let q := RankThreeLowModel.row 18704
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18704 :
    let q := RankThreeLowModel.row 18704
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18704 x (List.mem_finRange x)

private theorem price18705 : RankThreeLowModel.test 18705 = true := by kernel_check_true

private theorem capChecks18705 :
    let q := RankThreeLowModel.row 18705
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18705 :
    let q := RankThreeLowModel.row 18705
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18705 x (List.mem_finRange x)

private theorem price18706 : RankThreeLowModel.test 18706 = true := by kernel_check_true

private theorem capChecks18706 :
    let q := RankThreeLowModel.row 18706
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18706 :
    let q := RankThreeLowModel.row 18706
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18706 x (List.mem_finRange x)

private theorem price18707 : RankThreeLowModel.test 18707 = true := by kernel_check_true

private theorem capChecks18707 :
    let q := RankThreeLowModel.row 18707
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18707 :
    let q := RankThreeLowModel.row 18707
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18707 x (List.mem_finRange x)

private theorem price18708 : RankThreeLowModel.test 18708 = true := by kernel_check_true

private theorem capChecks18708 :
    let q := RankThreeLowModel.row 18708
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps18708 :
    let q := RankThreeLowModel.row 18708
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks18708 x (List.mem_finRange x)
private theorem move56513 : moveTest 56513 = true := by kernel_check_true
private theorem target56513 : target (flat 56513) = 18702 := of_decide_eq_true (by kernel_check_true)
private theorem move56514 : moveTest 56514 = true := by kernel_check_true
private theorem target56514 : target (flat 56514) = 18704 := of_decide_eq_true (by kernel_check_true)
private theorem move56515 : moveTest 56515 = true := by kernel_check_true
private theorem target56515 : target (flat 56515) = 18705 := of_decide_eq_true (by kernel_check_true)
private theorem move56516 : moveTest 56516 = true := by kernel_check_true
private theorem target56516 : target (flat 56516) = 18705 := of_decide_eq_true (by kernel_check_true)
private theorem move56517 : moveTest 56517 = true := by kernel_check_true
private theorem target56517 : target (flat 56517) = 18704 := of_decide_eq_true (by kernel_check_true)
private theorem move56518 : moveTest 56518 = true := by kernel_check_true
private theorem target56518 : target (flat 56518) = 18702 := of_decide_eq_true (by kernel_check_true)
private theorem move56519 : moveTest 56519 = true := by kernel_check_true
private theorem target56519 : target (flat 56519) = 18702 := of_decide_eq_true (by kernel_check_true)
private theorem move56520 : moveTest 56520 = true := by kernel_check_true
private theorem target56520 : target (flat 56520) = 18704 := of_decide_eq_true (by kernel_check_true)
private theorem move56521 : moveTest 56521 = true := by kernel_check_true
private theorem target56521 : target (flat 56521) = 18705 := of_decide_eq_true (by kernel_check_true)
private theorem move56522 : moveTest 56522 = true := by kernel_check_true
private theorem target56522 : target (flat 56522) = 18707 := of_decide_eq_true (by kernel_check_true)
private theorem move56523 : moveTest 56523 = true := by kernel_check_true
private theorem target56523 : target (flat 56523) = 18703 := of_decide_eq_true (by kernel_check_true)
private theorem move56524 : moveTest 56524 = true := by kernel_check_true
private theorem target56524 : target (flat 56524) = 18708 := of_decide_eq_true (by kernel_check_true)
private theorem move56525 : moveTest 56525 = true := by kernel_check_true
private theorem target56525 : target (flat 56525) = 18708 := of_decide_eq_true (by kernel_check_true)
private theorem move56526 : moveTest 56526 = true := by kernel_check_true
private theorem target56526 : target (flat 56526) = 18701 := of_decide_eq_true (by kernel_check_true)
private theorem move56527 : moveTest 56527 = true := by kernel_check_true
private theorem target56527 : target (flat 56527) = 18706 := of_decide_eq_true (by kernel_check_true)
private theorem move56528 : moveTest 56528 = true := by kernel_check_true
private theorem target56528 : target (flat 56528) = 18706 := of_decide_eq_true (by kernel_check_true)
private theorem move56529 : moveTest 56529 = true := by kernel_check_true
private theorem target56529 : target (flat 56529) = 18705 := of_decide_eq_true (by kernel_check_true)
private theorem move56530 : moveTest 56530 = true := by kernel_check_true
private theorem target56530 : target (flat 56530) = 18704 := of_decide_eq_true (by kernel_check_true)
private theorem move56531 : moveTest 56531 = true := by kernel_check_true
private theorem target56531 : target (flat 56531) = 18702 := of_decide_eq_true (by kernel_check_true)
private theorem move56532 : moveTest 56532 = true := by kernel_check_true
private theorem target56532 : target (flat 56532) = 18708 := of_decide_eq_true (by kernel_check_true)
private theorem move56533 : moveTest 56533 = true := by kernel_check_true
private theorem target56533 : target (flat 56533) = 18708 := of_decide_eq_true (by kernel_check_true)
private theorem move56534 : moveTest 56534 = true := by kernel_check_true
private theorem target56534 : target (flat 56534) = 18701 := of_decide_eq_true (by kernel_check_true)
private theorem move56535 : moveTest 56535 = true := by kernel_check_true
private theorem target56535 : target (flat 56535) = 18706 := of_decide_eq_true (by kernel_check_true)
private theorem move56536 : moveTest 56536 = true := by kernel_check_true
private theorem target56536 : target (flat 56536) = 18706 := of_decide_eq_true (by kernel_check_true)
private theorem move56537 : moveTest 56537 = true := by kernel_check_true
private theorem target56537 : target (flat 56537) = 18707 := of_decide_eq_true (by kernel_check_true)
private theorem move56538 : moveTest 56538 = true := by kernel_check_true
private theorem target56538 : target (flat 56538) = 18703 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 275 0 = 56513 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 275 = 56539 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 275 id < 116067)
    (h : address 275 id < RankThreeLowData.upper 275) :
    moveTest (address 275 id) = true ∧
    let t := target (flat (address 275 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 275 id = address 275 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 ∨ id = 20 ∨ id = 21 ∨ id = 22 ∨ id = 23 ∨ id = 24 ∨ id = 25 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 56513 = true ∧ _
    rw [target56513]
    exact ⟨move56513, price18702, caps18702⟩
  · change moveTest 56514 = true ∧ _
    rw [target56514]
    exact ⟨move56514, price18704, caps18704⟩
  · change moveTest 56515 = true ∧ _
    rw [target56515]
    exact ⟨move56515, price18705, caps18705⟩
  · change moveTest 56516 = true ∧ _
    rw [target56516]
    exact ⟨move56516, price18705, caps18705⟩
  · change moveTest 56517 = true ∧ _
    rw [target56517]
    exact ⟨move56517, price18704, caps18704⟩
  · change moveTest 56518 = true ∧ _
    rw [target56518]
    exact ⟨move56518, price18702, caps18702⟩
  · change moveTest 56519 = true ∧ _
    rw [target56519]
    exact ⟨move56519, price18702, caps18702⟩
  · change moveTest 56520 = true ∧ _
    rw [target56520]
    exact ⟨move56520, price18704, caps18704⟩
  · change moveTest 56521 = true ∧ _
    rw [target56521]
    exact ⟨move56521, price18705, caps18705⟩
  · change moveTest 56522 = true ∧ _
    rw [target56522]
    exact ⟨move56522, price18707, caps18707⟩
  · change moveTest 56523 = true ∧ _
    rw [target56523]
    exact ⟨move56523, price18703, caps18703⟩
  · change moveTest 56524 = true ∧ _
    rw [target56524]
    exact ⟨move56524, price18708, caps18708⟩
  · change moveTest 56525 = true ∧ _
    rw [target56525]
    exact ⟨move56525, price18708, caps18708⟩
  · change moveTest 56526 = true ∧ _
    rw [target56526]
    exact ⟨move56526, price18701, caps18701⟩
  · change moveTest 56527 = true ∧ _
    rw [target56527]
    exact ⟨move56527, price18706, caps18706⟩
  · change moveTest 56528 = true ∧ _
    rw [target56528]
    exact ⟨move56528, price18706, caps18706⟩
  · change moveTest 56529 = true ∧ _
    rw [target56529]
    exact ⟨move56529, price18705, caps18705⟩
  · change moveTest 56530 = true ∧ _
    rw [target56530]
    exact ⟨move56530, price18704, caps18704⟩
  · change moveTest 56531 = true ∧ _
    rw [target56531]
    exact ⟨move56531, price18702, caps18702⟩
  · change moveTest 56532 = true ∧ _
    rw [target56532]
    exact ⟨move56532, price18708, caps18708⟩
  · change moveTest 56533 = true ∧ _
    rw [target56533]
    exact ⟨move56533, price18708, caps18708⟩
  · change moveTest 56534 = true ∧ _
    rw [target56534]
    exact ⟨move56534, price18701, caps18701⟩
  · change moveTest 56535 = true ∧ _
    rw [target56535]
    exact ⟨move56535, price18706, caps18706⟩
  · change moveTest 56536 = true ∧ _
    rw [target56536]
    exact ⟨move56536, price18706, caps18706⟩
  · change moveTest 56537 = true ∧ _
    rw [target56537]
    exact ⟨move56537, price18707, caps18707⟩
  · change moveTest 56538 = true ∧ _
    rw [target56538]
    exact ⟨move56538, price18703, caps18703⟩

theorem checked275Local : Checked (Archive.basis 3 275) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row275.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 275 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal275
    (row275.sound (by decide) tags275 terminal275 replay275) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index275.hits (RankThreeLowData.stars 275) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index275.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 275 localChecks id ordered f high


#print axioms checked275Local

end Levine.RankThreeLowCharts.Chart275
