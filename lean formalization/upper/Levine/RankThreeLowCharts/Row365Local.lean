import Levine.RankThreeLowCharts.LocalListed
import Levine.RankThreeLowCharts.Replay0365

namespace Levine.RankThreeLowCharts.Chart365
open SpaceCensus GraphCutSpan PhysicalChartRanks RankThreeLowData

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem price21252 : RankThreeLowModel.test 21252 = true := by kernel_check_true

private theorem capChecks21252 :
    let q := RankThreeLowModel.row 21252
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21252 :
    let q := RankThreeLowModel.row 21252
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21252 x (List.mem_finRange x)

private theorem price21253 : RankThreeLowModel.test 21253 = true := by kernel_check_true

private theorem capChecks21253 :
    let q := RankThreeLowModel.row 21253
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21253 :
    let q := RankThreeLowModel.row 21253
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21253 x (List.mem_finRange x)

private theorem price21254 : RankThreeLowModel.test 21254 = true := by kernel_check_true

private theorem capChecks21254 :
    let q := RankThreeLowModel.row 21254
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21254 :
    let q := RankThreeLowModel.row 21254
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21254 x (List.mem_finRange x)

private theorem price21255 : RankThreeLowModel.test 21255 = true := by kernel_check_true

private theorem capChecks21255 :
    let q := RankThreeLowModel.row 21255
    (List.finRange (2^q.layout.count)).all
      (fun x => RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]!) = true := by
  dsimp only
  kernel_check_true

private theorem caps21255 :
    let q := RankThreeLowModel.row 21255
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  intro q x
  exact List.all_eq_true.mp capChecks21255 x (List.mem_finRange x)
private theorem move62773 : moveTest 62773 = true := by kernel_check_true
private theorem target62773 : target (flat 62773) = 21252 := of_decide_eq_true (by kernel_check_true)
private theorem move62774 : moveTest 62774 = true := by kernel_check_true
private theorem target62774 : target (flat 62774) = 21254 := of_decide_eq_true (by kernel_check_true)
private theorem move62775 : moveTest 62775 = true := by kernel_check_true
private theorem target62775 : target (flat 62775) = 21253 := of_decide_eq_true (by kernel_check_true)
private theorem move62776 : moveTest 62776 = true := by kernel_check_true
private theorem target62776 : target (flat 62776) = 21255 := of_decide_eq_true (by kernel_check_true)
private theorem move62777 : moveTest 62777 = true := by kernel_check_true
private theorem target62777 : target (flat 62777) = 21252 := of_decide_eq_true (by kernel_check_true)
private theorem move62778 : moveTest 62778 = true := by kernel_check_true
private theorem target62778 : target (flat 62778) = 21254 := of_decide_eq_true (by kernel_check_true)
private theorem move62779 : moveTest 62779 = true := by kernel_check_true
private theorem target62779 : target (flat 62779) = 21253 := of_decide_eq_true (by kernel_check_true)
private theorem move62780 : moveTest 62780 = true := by kernel_check_true
private theorem target62780 : target (flat 62780) = 21255 := of_decide_eq_true (by kernel_check_true)

private theorem start : address 365 0 = 62773 := of_decide_eq_true (by kernel_check_true)
private theorem stop : RankThreeLowData.upper 365 = 62781 := of_decide_eq_true (by kernel_check_true)

private theorem localChecks (id : ℕ) (_ : address 365 id < 116067)
    (h : address 365 id < RankThreeLowData.upper 365) :
    moveTest (address 365 id) = true ∧
    let t := target (flat (address 365 id))
    RankThreeLowModel.testWith RankThreeLowProfiles.profile t = true ∧
    let q := RankThreeLowModel.row t
    ∀ x : Fin (2^q.layout.count),
      RankThreeSparse.capTest RankThreeLowProfiles.profile q.tags[x.val]! = true := by
  have eq : address 365 id = address 365 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start, stop] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 ∨ id = 4 ∨ id = 5 ∨ id = 6 ∨ id = 7 := by omega
  rw [eq, start]
  rcases choice with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · change moveTest 62773 = true ∧ _
    rw [target62773]
    exact ⟨move62773, price21252, caps21252⟩
  · change moveTest 62774 = true ∧ _
    rw [target62774]
    exact ⟨move62774, price21254, caps21254⟩
  · change moveTest 62775 = true ∧ _
    rw [target62775]
    exact ⟨move62775, price21253, caps21253⟩
  · change moveTest 62776 = true ∧ _
    rw [target62776]
    exact ⟨move62776, price21255, caps21255⟩
  · change moveTest 62777 = true ∧ _
    rw [target62777]
    exact ⟨move62777, price21252, caps21252⟩
  · change moveTest 62778 = true ∧ _
    rw [target62778]
    exact ⟨move62778, price21254, caps21254⟩
  · change moveTest 62779 = true ∧ _
    rw [target62779]
    exact ⟨move62779, price21253, caps21253⟩
  · change moveTest 62780 = true ∧ _
    rw [target62780]
    exact ⟨move62780, price21255, caps21255⟩

theorem checked365Local : Checked (Archive.basis 3 365) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row365.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 365 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal365
    (row365.sound (by decide) tags365 terminal365 replay365) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index365.hits (RankThreeLowData.stars 365) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index365.found hit pattern
  exact RankThreeLocal.listed_of_local_checks RankThreeLowProfiles.profile 365 localChecks id ordered f high


#print axioms checked365Local

end Levine.RankThreeLowCharts.Chart365
