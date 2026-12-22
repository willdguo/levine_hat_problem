import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay1513

namespace Levine.RankThreeLowCharts.Chart1513
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price50440 : RankThreeLowModel.test 50440 = true := by kernel_check_true

private theorem capChecks50440 :
    let q := RankThreeLowModel.row 50440
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50440 :
    let q := RankThreeLowModel.row 50440
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50440 x (List.mem_finRange x)

private theorem price50441 : RankThreeLowModel.test 50441 = true := by kernel_check_true

private theorem capChecks50441 :
    let q := RankThreeLowModel.row 50441
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50441 :
    let q := RankThreeLowModel.row 50441
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50441 x (List.mem_finRange x)

private theorem price50442 : RankThreeLowModel.test 50442 = true := by kernel_check_true

private theorem capChecks50442 :
    let q := RankThreeLowModel.row 50442
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps50442 :
    let q := RankThreeLowModel.row 50442
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks50442 x (List.mem_finRange x)
private theorem move115575 : moveTest 115575 = true := by kernel_check_true
private theorem target115575 : target (flat 115575) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115576 : moveTest 115576 = true := by kernel_check_true
private theorem target115576 : target (flat 115576) = 50440 := of_decide_eq_true (by kernel_check_true)
private theorem move115577 : moveTest 115577 = true := by kernel_check_true
private theorem target115577 : target (flat 115577) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115578 : moveTest 115578 = true := by kernel_check_true
private theorem target115578 : target (flat 115578) = 50441 := of_decide_eq_true (by kernel_check_true)
private theorem move115579 : moveTest 115579 = true := by kernel_check_true
private theorem target115579 : target (flat 115579) = 50440 := of_decide_eq_true (by kernel_check_true)
private theorem move115580 : moveTest 115580 = true := by kernel_check_true
private theorem target115580 : target (flat 115580) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115581 : moveTest 115581 = true := by kernel_check_true
private theorem target115581 : target (flat 115581) = 50440 := of_decide_eq_true (by kernel_check_true)
private theorem move115582 : moveTest 115582 = true := by kernel_check_true
private theorem target115582 : target (flat 115582) = 50441 := of_decide_eq_true (by kernel_check_true)
private theorem move115583 : moveTest 115583 = true := by kernel_check_true
private theorem target115583 : target (flat 115583) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115584 : moveTest 115584 = true := by kernel_check_true
private theorem target115584 : target (flat 115584) = 50440 := of_decide_eq_true (by kernel_check_true)
private theorem move115585 : moveTest 115585 = true := by kernel_check_true
private theorem target115585 : target (flat 115585) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115586 : moveTest 115586 = true := by kernel_check_true
private theorem target115586 : target (flat 115586) = 50441 := of_decide_eq_true (by kernel_check_true)
private theorem move115587 : moveTest 115587 = true := by kernel_check_true
private theorem target115587 : target (flat 115587) = 50440 := of_decide_eq_true (by kernel_check_true)
private theorem move115588 : moveTest 115588 = true := by kernel_check_true
private theorem target115588 : target (flat 115588) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115589 : moveTest 115589 = true := by kernel_check_true
private theorem target115589 : target (flat 115589) = 50440 := of_decide_eq_true (by kernel_check_true)
private theorem move115590 : moveTest 115590 = true := by kernel_check_true
private theorem target115590 : target (flat 115590) = 50441 := of_decide_eq_true (by kernel_check_true)
private theorem move115591 : moveTest 115591 = true := by kernel_check_true
private theorem target115591 : target (flat 115591) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115592 : moveTest 115592 = true := by kernel_check_true
private theorem target115592 : target (flat 115592) = 50440 := of_decide_eq_true (by kernel_check_true)
private theorem move115593 : moveTest 115593 = true := by kernel_check_true
private theorem target115593 : target (flat 115593) = 50442 := of_decide_eq_true (by kernel_check_true)
private theorem move115594 : moveTest 115594 = true := by kernel_check_true
private theorem target115594 : target (flat 115594) = 50440 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 1513 0 = 115575 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 1513 = 115595 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 1513 id < 116067)
    (h : address 1513 id < RankThreeLowData.upper 1513) :
    moveTest (address 1513 id) = true ∧
    let t := target (flat (address 1513 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 1513 id = address 1513 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 ∨ id = 12 ∨ id = 13 ∨ id = 14 ∨ id = 15 ∨ id = 16 ∨ id = 17 ∨ id = 18 ∨ id = 19 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 115575 = true ∧ _
    rw [target115575]
    exact ⟨move115575, price50442, caps50442⟩
  · change moveTest 115576 = true ∧ _
    rw [target115576]
    exact ⟨move115576, price50440, caps50440⟩
  · change moveTest 115577 = true ∧ _
    rw [target115577]
    exact ⟨move115577, price50442, caps50442⟩
  · change moveTest 115578 = true ∧ _
    rw [target115578]
    exact ⟨move115578, price50441, caps50441⟩
  · change moveTest 115579 = true ∧ _
    rw [target115579]
    exact ⟨move115579, price50440, caps50440⟩
  · change moveTest 115580 = true ∧ _
    rw [target115580]
    exact ⟨move115580, price50442, caps50442⟩
  · change moveTest 115581 = true ∧ _
    rw [target115581]
    exact ⟨move115581, price50440, caps50440⟩
  · change moveTest 115582 = true ∧ _
    rw [target115582]
    exact ⟨move115582, price50441, caps50441⟩
  · change moveTest 115583 = true ∧ _
    rw [target115583]
    exact ⟨move115583, price50442, caps50442⟩
  · change moveTest 115584 = true ∧ _
    rw [target115584]
    exact ⟨move115584, price50440, caps50440⟩
  · change moveTest 115585 = true ∧ _
    rw [target115585]
    exact ⟨move115585, price50442, caps50442⟩
  · change moveTest 115586 = true ∧ _
    rw [target115586]
    exact ⟨move115586, price50441, caps50441⟩
  · change moveTest 115587 = true ∧ _
    rw [target115587]
    exact ⟨move115587, price50440, caps50440⟩
  · change moveTest 115588 = true ∧ _
    rw [target115588]
    exact ⟨move115588, price50442, caps50442⟩
  · change moveTest 115589 = true ∧ _
    rw [target115589]
    exact ⟨move115589, price50440, caps50440⟩
  · change moveTest 115590 = true ∧ _
    rw [target115590]
    exact ⟨move115590, price50441, caps50441⟩
  · change moveTest 115591 = true ∧ _
    rw [target115591]
    exact ⟨move115591, price50442, caps50442⟩
  · change moveTest 115592 = true ∧ _
    rw [target115592]
    exact ⟨move115592, price50440, caps50440⟩
  · change moveTest 115593 = true ∧ _
    rw [target115593]
    exact ⟨move115593, price50442, caps50442⟩
  · change moveTest 115594 = true ∧ _
    rw [target115594]
    exact ⟨move115594, price50440, caps50440⟩

theorem checked1513Local : Checked (Archive.basis 3 1513) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1513.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1513 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1513
    (row1513.sound (by decide) tags1513 terminal1513 replay1513) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1513.hits (RankThreeLowData.stars 1513) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1513.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 1513 localChecks id ordered f high


#print axioms checked1513Local

end Levine.RankThreeLowCharts.Chart1513
