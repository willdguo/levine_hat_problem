import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0399

namespace Levine.RankThreeLowCharts.Chart399
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price23506 : RankThreeLowModel.test 23506 = true := by kernel_check_true

private theorem capChecks23506 :
    let q := RankThreeLowModel.row 23506
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23506 :
    let q := RankThreeLowModel.row 23506
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23506 x (List.mem_finRange x)

private theorem price23507 : RankThreeLowModel.test 23507 = true := by kernel_check_true

private theorem capChecks23507 :
    let q := RankThreeLowModel.row 23507
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23507 :
    let q := RankThreeLowModel.row 23507
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23507 x (List.mem_finRange x)

private theorem price23508 : RankThreeLowModel.test 23508 = true := by kernel_check_true

private theorem capChecks23508 :
    let q := RankThreeLowModel.row 23508
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23508 :
    let q := RankThreeLowModel.row 23508
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23508 x (List.mem_finRange x)

private theorem price23509 : RankThreeLowModel.test 23509 = true := by kernel_check_true

private theorem capChecks23509 :
    let q := RankThreeLowModel.row 23509
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps23509 :
    let q := RankThreeLowModel.row 23509
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks23509 x (List.mem_finRange x)
private theorem move66722 : moveTest 66722 = true := by kernel_check_true
private theorem target66722 : target (flat 66722) = 23508 := of_decide_eq_true (by kernel_check_true)
private theorem move66723 : moveTest 66723 = true := by kernel_check_true
private theorem target66723 : target (flat 66723) = 23506 := of_decide_eq_true (by kernel_check_true)
private theorem move66724 : moveTest 66724 = true := by kernel_check_true
private theorem target66724 : target (flat 66724) = 23509 := of_decide_eq_true (by kernel_check_true)
private theorem move66725 : moveTest 66725 = true := by kernel_check_true
private theorem target66725 : target (flat 66725) = 23507 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 399 0 = 66722 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 399 = 66726 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 399 id < 116067)
    (h : address 399 id < RankThreeLowData.upper 399) :
    moveTest (address 399 id) = true ∧
    let t := target (flat (address 399 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 399 id = address 399 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl
  · change moveTest 66722 = true ∧ _
    rw [target66722]
    exact ⟨move66722, price23508, caps23508⟩
  · change moveTest 66723 = true ∧ _
    rw [target66723]
    exact ⟨move66723, price23506, caps23506⟩
  · change moveTest 66724 = true ∧ _
    rw [target66724]
    exact ⟨move66724, price23509, caps23509⟩
  · change moveTest 66725 = true ∧ _
    rw [target66725]
    exact ⟨move66725, price23507, caps23507⟩

theorem checked399Local : Checked (Archive.basis 3 399) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row399.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 399 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal399
    (row399.sound (by decide) tags399 terminal399 replay399) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index399.hits (RankThreeLowData.stars 399) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index399.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 399 localChecks id ordered f high


#print axioms checked399Local

end Levine.RankThreeLowCharts.Chart399
