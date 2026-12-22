import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0546

namespace Levine.RankThreeLowCharts.Chart546
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price32467 : RankThreeLowModel.test 32467 = true := by kernel_check_true

private theorem capChecks32467 :
    let q := RankThreeLowModel.row 32467
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32467 :
    let q := RankThreeLowModel.row 32467
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32467 x (List.mem_finRange x)

private theorem price32468 : RankThreeLowModel.test 32468 = true := by kernel_check_true

private theorem capChecks32468 :
    let q := RankThreeLowModel.row 32468
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32468 :
    let q := RankThreeLowModel.row 32468
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32468 x (List.mem_finRange x)

private theorem price32469 : RankThreeLowModel.test 32469 = true := by kernel_check_true

private theorem capChecks32469 :
    let q := RankThreeLowModel.row 32469
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32469 :
    let q := RankThreeLowModel.row 32469
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32469 x (List.mem_finRange x)

private theorem price32470 : RankThreeLowModel.test 32470 = true := by kernel_check_true

private theorem capChecks32470 :
    let q := RankThreeLowModel.row 32470
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps32470 :
    let q := RankThreeLowModel.row 32470
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks32470 x (List.mem_finRange x)
private theorem move83346 : moveTest 83346 = true := by kernel_check_true
private theorem target83346 : target (flat 83346) = 32469 := of_decide_eq_true (by kernel_check_true)
private theorem move83347 : moveTest 83347 = true := by kernel_check_true
private theorem target83347 : target (flat 83347) = 32468 := of_decide_eq_true (by kernel_check_true)
private theorem move83348 : moveTest 83348 = true := by kernel_check_true
private theorem target83348 : target (flat 83348) = 32468 := of_decide_eq_true (by kernel_check_true)
private theorem move83349 : moveTest 83349 = true := by kernel_check_true
private theorem target83349 : target (flat 83349) = 32469 := of_decide_eq_true (by kernel_check_true)
private theorem move83350 : moveTest 83350 = true := by kernel_check_true
private theorem target83350 : target (flat 83350) = 32469 := of_decide_eq_true (by kernel_check_true)
private theorem move83351 : moveTest 83351 = true := by kernel_check_true
private theorem target83351 : target (flat 83351) = 32467 := of_decide_eq_true (by kernel_check_true)
private theorem move83352 : moveTest 83352 = true := by kernel_check_true
private theorem target83352 : target (flat 83352) = 32468 := of_decide_eq_true (by kernel_check_true)
private theorem move83353 : moveTest 83353 = true := by kernel_check_true
private theorem target83353 : target (flat 83353) = 32470 := of_decide_eq_true (by kernel_check_true)
private theorem move83354 : moveTest 83354 = true := by kernel_check_true
private theorem target83354 : target (flat 83354) = 32470 := of_decide_eq_true (by kernel_check_true)
private theorem move83355 : moveTest 83355 = true := by kernel_check_true
private theorem target83355 : target (flat 83355) = 32468 := of_decide_eq_true (by kernel_check_true)
private theorem move83356 : moveTest 83356 = true := by kernel_check_true
private theorem target83356 : target (flat 83356) = 32467 := of_decide_eq_true (by kernel_check_true)
private theorem move83357 : moveTest 83357 = true := by kernel_check_true
private theorem target83357 : target (flat 83357) = 32469 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 546 0 = 83346 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 546 = 83358 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 546 id < 116067)
    (h : address 546 id < RankThreeLowData.upper 546) :
    moveTest (address 546 id) = true ∧
    let t := target (flat (address 546 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 546 id = address 546 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 ∨ id = 8 ∨ id = 9 ∨ id = 10 ∨ id = 11 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 83346 = true ∧ _
    rw [target83346]
    exact ⟨move83346, price32469, caps32469⟩
  · change moveTest 83347 = true ∧ _
    rw [target83347]
    exact ⟨move83347, price32468, caps32468⟩
  · change moveTest 83348 = true ∧ _
    rw [target83348]
    exact ⟨move83348, price32468, caps32468⟩
  · change moveTest 83349 = true ∧ _
    rw [target83349]
    exact ⟨move83349, price32469, caps32469⟩
  · change moveTest 83350 = true ∧ _
    rw [target83350]
    exact ⟨move83350, price32469, caps32469⟩
  · change moveTest 83351 = true ∧ _
    rw [target83351]
    exact ⟨move83351, price32467, caps32467⟩
  · change moveTest 83352 = true ∧ _
    rw [target83352]
    exact ⟨move83352, price32468, caps32468⟩
  · change moveTest 83353 = true ∧ _
    rw [target83353]
    exact ⟨move83353, price32470, caps32470⟩
  · change moveTest 83354 = true ∧ _
    rw [target83354]
    exact ⟨move83354, price32470, caps32470⟩
  · change moveTest 83355 = true ∧ _
    rw [target83355]
    exact ⟨move83355, price32468, caps32468⟩
  · change moveTest 83356 = true ∧ _
    rw [target83356]
    exact ⟨move83356, price32467, caps32467⟩
  · change moveTest 83357 = true ∧ _
    rw [target83357]
    exact ⟨move83357, price32469, caps32469⟩

theorem checked546Local : Checked (Archive.basis 3 546) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row546.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 546 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal546
    (row546.sound (by decide) tags546 terminal546 replay546) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index546.hits (RankThreeLowData.stars 546) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index546.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 546 localChecks id ordered f high


#print axioms checked546Local

end Levine.RankThreeLowCharts.Chart546
